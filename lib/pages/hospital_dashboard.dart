import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HospitalDashboard extends StatefulWidget {
  const HospitalDashboard({super.key});

  @override
  State<HospitalDashboard> createState() => _HospitalDashboardState();
}

class _HospitalDashboardState extends State<HospitalDashboard> {
  List<dynamic> _inventoryItems = [];
  bool _isLoading = true;
  String? _hospitalId;
  
  final TextEditingController _itemController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadInventory();
  }

  Future<void> _loadInventory() async {
    setState(() => _isLoading = true);
    try {
      final prefs = await SharedPreferences.getInstance();
      _hospitalId = prefs.getString('hospital_id');
      
      if (_hospitalId != null) {
        _inventoryItems = await ApiService.getInventory(_hospitalId!);
      }
    } catch (e) {
       if (mounted) {
         ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error loading inventory: $e')),
         );
       }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _addItem() async {
    final itemName = _itemController.text.trim();
    if (itemName.isEmpty) return;

    try {
       await ApiService.updateInventory(
         hospitalId: _hospitalId!, 
         itemName: itemName, 
         inStock: true
       );

      _itemController.clear();
      
      // Refresh the UI locally
      await _loadInventory();

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
           const SnackBar(content: Text('Item added successfully')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
           SnackBar(content: Text('Error adding item: $e')),
        );
      }
    }
  }

  Future<void> _toggleStockStatus(String itemName, bool currentStatus) async {
    if (_hospitalId == null) return;

    try {
      await ApiService.updateInventory(
        hospitalId: _hospitalId!, 
        itemName: itemName, 
        inStock: !currentStatus
      );

      // Refresh data to show changes
      await _loadInventory();
      
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
           SnackBar(content: Text('Error updating status: $e')),
        );
      }
    }
  }

  Future<void> _removeItem(String itemName) async {
      if (_hospitalId == null) return;

      try {
         await ApiService.deleteInventoryItem(_hospitalId!, itemName);
         await _loadInventory();
      } catch(e) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
               SnackBar(content: Text('Error deleting item: $e')),
            );
          }
      }
  }


  @override
  void dispose() {
    _itemController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hospital Dashboard'),
        backgroundColor: Colors.red[800],
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              final prefs = await SharedPreferences.getInstance();
              await prefs.remove('hospital_id');
              if (mounted) Navigator.pop(context);
            },
          )
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _itemController,
                    decoration: const InputDecoration(
                      hintText: 'Add Vaccine/Injection (e.g., Rabies)',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _addItem(),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: Icon(Icons.add_circle, color: Colors.red[800], size: 40),
                  onPressed: _addItem,
                ),
              ],
            ),
          ),
          Expanded(
            child: _isLoading 
              ? const Center(child: CircularProgressIndicator())
              : _inventoryItems.isEmpty
                ? const Center(child: Text('No inventory items added yet.'))
                : ListView.builder(
                    itemCount: _inventoryItems.length,
                    itemBuilder: (context, index) {
                      final item = _inventoryItems[index];
                      final itemName = item['item_name'] as String;
                      final inStock = item['in_stock'] as bool? ?? false;

                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        child: ListTile(
                          title: Text(
                            itemName,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Text(
                            inStock ? 'In Stock' : 'Out of Stock',
                            style: TextStyle(
                              color: inStock ? Colors.green : Colors.red,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Switch(
                                value: inStock,
                                onChanged: (value) => _toggleStockStatus(itemName, inStock),
                                activeColor: Colors.green,
                              ),
                               IconButton(
                                  icon: const Icon(Icons.delete, color: Colors.grey),
                                  onPressed: () => _removeItem(itemName),
                               )
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          )
        ],
      ),
    );
  }
}
