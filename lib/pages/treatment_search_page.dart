import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'package:geolocator/geolocator.dart';

class TreatmentSearchPage extends StatefulWidget {
  const TreatmentSearchPage({super.key});

  @override
  State<TreatmentSearchPage> createState() => _TreatmentSearchPageState();
}

class _TreatmentSearchPageState extends State<TreatmentSearchPage> {
  final TextEditingController _searchController = TextEditingController();
  
  bool _isLoading = false;
  List<Map<String, dynamic>> _searchResults = [];
  Position? _currentPosition;

  @override
  void initState() {
    super.initState();
    _determinePosition();
  }

  Future<void> _determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Future.error('Location permissions are permanently denied, we cannot request permissions.');
    }

    final position = await Geolocator.getCurrentPosition();
    setState(() {
      _currentPosition = position;
    });
  }

  Future<void> _searchTreatment() async {
      final query = _searchController.text.trim();
      if(query.isEmpty) return;

      if (_currentPosition == null) {
        ScaffoldMessenger.of(context).showSnackBar(
           const SnackBar(content: Text('Waiting for location...')),
        );
        return;
      }

      setState(() => _isLoading = true);

      try {
        final queryStr = query.toLowerCase();

        final results = await ApiService.searchTreatments(
          queryStr,
          _currentPosition!.latitude,
          _currentPosition!.longitude,
        );

        setState(() {
            _searchResults = results.map((r) => r as Map<String, dynamic>).toList();
            _isLoading = false;
        });

      } catch (e) {
          setState(() => _isLoading = false);
          if (mounted) {
             ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Error searching: $e')),
             );
          }
      }
  }


  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Find Treatment/Vaccine'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'Search (e.g., Rabies Vaccine)',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12)
                      ),
                      prefixIcon: const Icon(Icons.search),
                    ),
                    onSubmitted: (_) => _searchTreatment(),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _isLoading ? null : _searchTreatment,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.all(16),
                    backgroundColor: Colors.teal,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                       borderRadius: BorderRadius.circular(12)
                    )
                  ),
                  child:  _isLoading 
                      ? const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                      : const Text('Search'),
                ),
              ],
            ),
          ),
          Expanded(
            child: _searchResults.isEmpty && !_isLoading
                ? const Center(child: Text('Search for a treatment to find nearby hospitals.'))
                : ListView.builder(
                    itemCount: _searchResults.length,
                    itemBuilder: (context, index) {
                      final hospital = _searchResults[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        child: ListTile(
                          leading: const CircleAvatar(
                            backgroundColor: Colors.teal,
                            child: Icon(Icons.local_hospital, color: Colors.white),
                          ),
                          title: Text(
                            hospital['hospital_name'] ?? 'Unknown Hospital',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(hospital['address'] ?? ''),
                              Text('📞 ${hospital['contact_number'] ?? 'N/A'}'),
                            ],
                          ),
                          trailing: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                               const Icon(Icons.location_on, color: Colors.red),
                               Text('${hospital['distance_km']} km', style: const TextStyle(fontWeight: FontWeight.bold)),
                            ],
                          ),
                          onTap: () {
                              // TODO: Connect to Maps or Call directly
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
