from sqlalchemy import create_engine, Column, Integer, String, Boolean, Float, ForeignKey
from sqlalchemy.orm import declarative_base, sessionmaker, relationship
import math

SQLALCHEMY_DATABASE_URL = "sqlite:///./hospital_inventory.db"

engine = create_engine(
    SQLALCHEMY_DATABASE_URL, connect_args={"check_same_thread": False}
)
SessionLocal = sessionmaker(autocommit=False, autoflush=False, bind=engine)

Base = declarative_base()

class Hospital(Base):
    __tablename__ = "hospitals"

    id = Column(Integer, primary_key=True, index=True)
    hospital_id = Column(String, unique=True, index=True)
    name = Column(String, index=True)
    address = Column(String)
    contact_number = Column(String)
    password_hash = Column(String)
    lat = Column(Float)
    lng = Column(Float)
    is_verified = Column(Boolean, default=False)
    
    inventory_items = relationship("InventoryItem", back_populates="hospital")

class InventoryItem(Base):
    __tablename__ = "inventory_items"

    id = Column(Integer, primary_key=True, index=True)
    item_name = Column(String, index=True)
    in_stock = Column(Boolean, default=True)
    hospital_id = Column(String, ForeignKey("hospitals.hospital_id"))
    
    hospital = relationship("Hospital", back_populates="inventory_items")

# Dependency
def get_db():
    db = SessionLocal()
    try:
        yield db
    finally:
        db.close()

# Haversine formula for calculating distance
def calculate_distance(lat1, lon1, lat2, lon2):
    R = 6371  # radius of Earth in km
    phi1 = math.radians(lat1)
    phi2 = math.radians(lat2)
    delta_phi = math.radians(lat2 - lat1)
    delta_lambda = math.radians(lon2 - lon1)
    a = math.sin(delta_phi/2.0)**2 + math.cos(phi1) * math.cos(phi2) * math.sin(delta_lambda/2.0)**2
    c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a))
    return R * c
