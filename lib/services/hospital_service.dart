import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';

class Hospital {
  final String id;
  final String name;
  final double lat;
  final double lon;

  Hospital({
    required this.id,
    required this.name,
    required this.lat,
    required this.lon,
  });

  factory Hospital.fromJson(Map<String, dynamic> json) {
    double lat =
        json['lat'] ?? (json['center'] != null ? json['center']['lat'] : 0.0);
    double lon =
        json['lon'] ?? (json['center'] != null ? json['center']['lon'] : 0.0);
    String name = json['tags']?['name'] ?? 'Hospital';
    return Hospital(
      id: json['id'].toString(),
      name: name,
      lat: lat,
      lon: lon,
    );
  }
}

class HospitalService {
  static const String overpassUrl = 'https://overpass-api.de/api/interpreter';
  static const String osrmUrl =
      'http://router.project-osrm.org/route/v1/driving';

  // Fetch nearest hospitals using OpenStreetMap Overpass API
  Future<List<Hospital>> getNearbyHospitals(double lat, double lon,
      {int radius = 5000}) async {
    final query = '''
      [out:json];
      (
        node["amenity"="hospital"](around:$radius,$lat,$lon);
        node["amenity"="clinic"](around:$radius,$lat,$lon);
      );
      out center;
    ''';

    try {
      final response = await http.post(
        Uri.parse(overpassUrl),
        body: {'data': query},
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List elements = data['elements'];
        return elements.map((e) => Hospital.fromJson(e)).toList();
      }
    } catch (e) {
      print('Error fetching hospitals: $e');
    }
    return [];
  }

  // Get polyline points for route using OSRM
  Future<List<LatLng>> getRoutePolyline(LatLng start, LatLng end) async {
    final url =
        '\$osrmUrl/\${start.longitude},\${start.latitude};\${end.longitude},\${end.latitude}?overview=full&geometries=geojson';

    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['routes'] != null && data['routes'].isNotEmpty) {
          final List coordinates = data['routes'][0]['geometry']['coordinates'];
          return coordinates
              .map((coord) => LatLng(coord[1].toDouble(), coord[0].toDouble()))
              .toList();
        }
      }
    } catch (e) {
      print('Error fetching route: $e');
    }
    return [];
  }
}
