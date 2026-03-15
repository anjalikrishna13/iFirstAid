import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_fonts/google_fonts.dart';

import '../services/hospital_service.dart';
import '../utils/app_localizations.dart';

class FindHospitalPage extends StatefulWidget {
  const FindHospitalPage({super.key});

  @override
  State<FindHospitalPage> createState() => _FindHospitalPageState();
}

class _FindHospitalPageState extends State<FindHospitalPage> {
  final MapController _mapController = MapController();
  Position? _currentPosition;
  List<Marker> _markers = [];
  List<Polyline> _polylines = [];

  final HospitalService _hospitalService = HospitalService();
  bool _isLoading = true;
  Hospital? _selectedHospital;

  @override
  void initState() {
    super.initState();
    _checkPermissionsAndGetLocation();
  }

  Future<void> _checkPermissionsAndGetLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      _showError('Location services are disabled.');
      setState(() => _isLoading = false);
      return;
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        _showError('Location permissions are denied.');
        setState(() => _isLoading = false);
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      _showError('Location permissions are permanently denied.');
      setState(() => _isLoading = false);
      return;
    }

    try {
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      setState(() {
        _currentPosition = position;
        _addCurrentLocationMarker();
      });
      _fetchNearbyHospitals();
    } catch (e) {
      _showError('Could not get current location: $e');
      setState(() => _isLoading = false);
    }
  }

  void _showError(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  void _addCurrentLocationMarker() {
    if (_currentPosition == null) return;
    _markers.add(Marker(
      point: LatLng(_currentPosition!.latitude, _currentPosition!.longitude),
      width: 40,
      height: 40,
      child: const Icon(Icons.my_location, color: Colors.blue, size: 30),
    ));
  }

  Future<void> _fetchNearbyHospitals() async {
    if (_currentPosition == null) return;

    final hospitals = await _hospitalService.getNearbyHospitals(
      _currentPosition!.latitude,
      _currentPosition!.longitude,
      radius: 8000,
    );

    setState(() {
      for (var hospital in hospitals) {
        _markers.add(Marker(
            point: LatLng(hospital.lat, hospital.lon),
            width: 40,
            height: 40,
            child: GestureDetector(
              onTap: () => _onHospitalTapped(hospital),
              child:
                  const Icon(Icons.local_hospital, color: Colors.red, size: 30),
            )));
      }
      _isLoading = false;
    });

    _mapController.move(
      LatLng(_currentPosition!.latitude, _currentPosition!.longitude),
      13.0,
    );
  }

  Future<void> _onHospitalTapped(Hospital hospital) async {
    if (_currentPosition == null) return;

    setState(() {
      _selectedHospital = hospital;
      _isLoading = true;
    });

    final start =
        LatLng(_currentPosition!.latitude, _currentPosition!.longitude);
    final end = LatLng(hospital.lat, hospital.lon);

    final polylineCoords = await _hospitalService.getRoutePolyline(start, end);

    setState(() {
      _polylines.clear();
      _polylines.add(Polyline(
        color: Colors.blue,
        strokeWidth: 5,
        points: polylineCoords,
      ));
      _isLoading = false;
    });

    // Calculate rough distance
    double distanceInMeters = Geolocator.distanceBetween(
        start.latitude, start.longitude, end.latitude, end.longitude);

    _showHospitalInfo(hospital, distanceInMeters);
  }

  void _showHospitalInfo(Hospital hospital, double distanceInMeters) {
    String distStr = distanceInMeters > 1000
        ? '${(distanceInMeters / 1000).toStringAsFixed(1)} km'
        : '${distanceInMeters.toStringAsFixed(0)} m';

    showModalBottomSheet(
        context: context,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        builder: (context) {
          return Container(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  hospital.name,
                  style: GoogleFonts.poppins(
                      fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.directions_car, color: Colors.blue),
                    const SizedBox(width: 8),
                    Text(
                      'Approx. $distStr',
                      style: GoogleFonts.poppins(
                          fontSize: 16, color: Colors.grey[700]),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal[800],
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () => Navigator.pop(context),
                    child: Text(
                      'Close',
                      style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                )
              ],
            ),
          );
        });
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);
    String title = loc.translate('find_hospital').isEmpty
        ? 'Find Hospital'
        : loc.translate('find_hospital');

    return Scaffold(
      appBar: AppBar(
        title: Text(title,
            style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Stack(
        children: [
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: const LatLng(0, 0),
              initialZoom: 2,
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName:
                    'com.example.first_aid', // update with your package name
              ),
              PolylineLayer(
                polylines: _polylines,
              ),
              MarkerLayer(
                markers: _markers,
              ),
            ],
          ),
          if (_isLoading)
            const Center(
              child: Card(
                child: Padding(
                  padding: EdgeInsets.all(16.0),
                  child: CircularProgressIndicator(),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
