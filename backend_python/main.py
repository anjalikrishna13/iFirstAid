from fastapi import FastAPI, Depends, HTTPException, status
from sqlalchemy.orm import Session
from pydantic import BaseModel
import secrets
from passlib.context import CryptContext
from fastapi.middleware.cors import CORSMiddleware
from typing import List, Optional

import database
from database import Hospital, InventoryItem, engine

# Create the database tables
database.Base.metadata.create_all(bind=engine)

app = FastAPI(title="Hospital Inventory API")

# Allow Flutter app to connect
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"], # In production, restrict this
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

pwd_context = CryptContext(schemes=["bcrypt"], deprecated="auto")

# --- Pydantic Models ---
class HospitalCreate(BaseModel):
    name: str
    address: str
    contact_number: str
    email: str # Used as the hospital_id for simplicity here
    password: str
    lat: float
    lng: float

class HospitalLogin(BaseModel):
    email: str
    password: str

class InventoryUpdate(BaseModel):
    item_name: str
    in_stock: bool

class SearchResponse(BaseModel):
    hospital_name: str
    address: str
    contact_number: str
    distance_km: float

# --- Routes ---

@app.post("/api/register")
def register_hospital(hospital: HospitalCreate, db: Session = Depends(database.get_db)):
    db_hospital = db.query(Hospital).filter(Hospital.hospital_id == hospital.email).first()
    if db_hospital:
        raise HTTPException(status_code=400, detail="Email already registered")
    
    hashed_password = pwd_context.hash(hospital.password)
    
    new_hospital = Hospital(
        hospital_id=hospital.email,
        name=hospital.name,
        address=hospital.address,
        contact_number=hospital.contact_number,
        password_hash=hashed_password,
        lat=hospital.lat,
        lng=hospital.lng,
        is_verified=False
    )
    
    db.add(new_hospital)
    db.commit()
    db.refresh(new_hospital)
    
    # In a real app, you would return a JWT token here.
    return {"message": "Hospital registered successfully", "hospital_id": new_hospital.hospital_id}

@app.post("/api/login")
def login_hospital(credentials: HospitalLogin, db: Session = Depends(database.get_db)):
    hospital = db.query(Hospital).filter(Hospital.hospital_id == credentials.email).first()
    if not hospital or not pwd_context.verify(credentials.password, hospital.password_hash):
        raise HTTPException(
            status_code=status.HTTP_401_UNAUTHORIZED,
            detail="Incorrect email or password",
        )
    return {"message": "Login successful", "hospital_id": hospital.hospital_id}

@app.get("/api/inventory/{hospital_id}")
def get_inventory(hospital_id: str, db: Session = Depends(database.get_db)):
    items = db.query(InventoryItem).filter(InventoryItem.hospital_id == hospital_id).all()
    return [{"item_name": item.item_name, "in_stock": item.in_stock} for item in items]

@app.post("/api/inventory/{hospital_id}")
def update_inventory(hospital_id: str, item: InventoryUpdate, db: Session = Depends(database.get_db)):
    db_item = db.query(InventoryItem).filter(
        InventoryItem.hospital_id == hospital_id, 
        InventoryItem.item_name == item.item_name
    ).first()
    
    if db_item:
        db_item.in_stock = item.in_stock
    else:
        new_item = InventoryItem(
            item_name=item.item_name,
            in_stock=item.in_stock,
            hospital_id=hospital_id
        )
        db.add(new_item)
        
    db.commit()
    return {"message": "Inventory updated successfully"}

@app.delete("/api/inventory/{hospital_id}/{item_name}")
def delete_inventory_item(hospital_id: str, item_name: str, db: Session = Depends(database.get_db)):
    db_item = db.query(InventoryItem).filter(
        InventoryItem.hospital_id == hospital_id,
        InventoryItem.item_name == item_name
    ).first()
    
    if db_item:
        db.delete(db_item)
        db.commit()
        return {"message": "Item deleted"}
    raise HTTPException(status_code=404, detail="Item not found")

@app.get("/api/search", response_model=List[SearchResponse])
def search_treatments(query: str, user_lat: float, user_lng: float, db: Session = Depends(database.get_db)):
    # 1. Find all hospitals that have this item in stock
    # Note: SQLite doesn't have native advanced text search, so we use ilike for simple demo matching
    search_term = f"%{query}%"
    matching_inventory = db.query(InventoryItem).filter(
        InventoryItem.item_name.ilike(search_term),
        InventoryItem.in_stock == True
    ).all()
    
    hospital_ids = [item.hospital_id for item in matching_inventory]
    
    if not hospital_ids:
        return []
        
    # 2. Get the hospital details
    hospitals = db.query(Hospital).filter(Hospital.hospital_id.in_(hospital_ids)).all()
    
    # 3. Calculate distance and sort
    results = []
    for h in hospitals:
        dist = database.calculate_distance(user_lat, user_lng, h.lat, h.lng)
        results.append(SearchResponse(
            hospital_name=h.name,
            address=h.address,
            contact_number=h.contact_number,
            distance_km=round(dist, 2)
        ))
        
    # Sort by nearest
    results.sort(key=lambda x: x.distance_km)
    
    return results

# Basic health check
@app.get("/")
def read_root():
    return {"status": "Hospital API is running"}
