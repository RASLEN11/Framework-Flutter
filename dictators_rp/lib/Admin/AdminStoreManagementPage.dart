// lib/Admin/AdminStoreManagementPage.dart
import 'package:flutter/material.dart';
import '../Widgets/globals.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class AdminStoreManagementPage extends StatefulWidget {
  const AdminStoreManagementPage({super.key});

  @override
  State<AdminStoreManagementPage> createState() =>
      _AdminStoreManagementPageState();
}

class _AdminStoreManagementPageState extends State<AdminStoreManagementPage> {
  List<StoreItem> _storeItems = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadStoreItems();
  }

  Future<void> _loadStoreItems() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final response = await http.get(
        Uri.parse('${baseUrl}admin/admin_store_api.php'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          _storeItems = (data['data'] as List)
              .map((item) => StoreItem.fromJson(item))
              .toList();
          _isLoading = false;
        });
      } else {
        throw Exception('Failed to load store items');
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      _showSnackBar('Error loading store items: $e');
    }
  }

  Future<void> _deleteItem(String id) async {
    try {
      final response = await http.delete(
        Uri.parse('${baseUrl}admin/admin_store_api.php?id=$id'),
      );

      final result = json.decode(response.body);

      if (result['success']) {
        _showSnackBar('Item deleted successfully');
        _loadStoreItems();
      } else {
        _showSnackBar('Error deleting item: ${result['message']}');
      }
    } catch (e) {
      _showSnackBar('Error deleting item: $e');
    }
  }

  void _showAddItemDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StoreItemDialog(onSave: _loadStoreItems);
      },
    );
  }

  void _showEditItemDialog(StoreItem item) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StoreItemDialog(item: item, onSave: _loadStoreItems);
      },
    );
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 3),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _handleBack() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            _buildTopBar(),
            Expanded(
              child: SingleChildScrollView(
                child: Container(
                  padding: const EdgeInsets.only(bottom: 24),
                  child: Column(
                    children: [
                      _buildStoreLogo(),
                      _buildTitleSection(),
                      _buildAddItemCard(),
                      _buildStoreItemsCard(),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Container(
      height: 74,
      padding: const EdgeInsets.only(top: 16, left: 16, right: 16),
      child: Row(
        children: [
          GestureDetector(
            onTap: _handleBack,
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white, width: 2),
                borderRadius: BorderRadius.circular(18),
                color: Colors.transparent,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.arrow_back, color: Colors.white, size: 18),
                  SizedBox(width: 6),
                  Text(
                    'Back',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStoreLogo() {
    return Container(
      margin: const EdgeInsets.only(top: 24),
      child: const Icon(Icons.store, color: Colors.white, size: 80),
    );
  }

  Widget _buildTitleSection() {
    return Container(
      margin: const EdgeInsets.only(top: 4),
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: const Text(
        'Store Management',
        style: TextStyle(
          color: Colors.white,
          fontSize: 26,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.05,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildAddItemCard() {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(maxWidth: 500),
      margin: const EdgeInsets.only(top: 24, left: 36, right: 36),
      child: Card(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: Colors.white, width: 2),
        ),
        color: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white, width: 2),
          ),
          child: Column(
            children: [
              const Text(
                'Store Actions',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              // Add Item Button
              GestureDetector(
                onTap: _showAddItemDialog,
                child: Container(
                  height: 52,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white, width: 2),
                    borderRadius: BorderRadius.circular(26),
                    color: Colors.transparent,
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.add, color: Colors.white, size: 20),
                      SizedBox(width: 12),
                      Text(
                        'Add New Item',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStoreItemsCard() {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(maxWidth: 500),
      margin: const EdgeInsets.only(top: 24, left: 36, right: 36),
      child: Card(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: Colors.white, width: 2),
        ),
        color: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white, width: 2),
          ),
          child: Column(
            children: [
              const Text(
                'Store Items',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              _isLoading
                  ? const Center(
                      child: CircularProgressIndicator(color: Colors.white),
                    )
                  : _storeItems.isEmpty
                  ? _buildNoItemsMessage()
                  : _buildStoreItemsList(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNoItemsMessage() {
    return Container(
      padding: const EdgeInsets.all(20),
      child: const Text(
        'No store items found',
        style: TextStyle(color: Colors.grey, fontSize: 16),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildStoreItemsList() {
    return Column(
      children: _storeItems.map((item) => _buildStoreItemCard(item)).toList(),
    );
  }

  Widget _buildStoreItemCard(StoreItem item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white, width: 1),
      ),
      child: Row(
        children: [
          Icon(
            _getItemIcon(item.imageResource),
            color: item.isAvailable ? Colors.white : Colors.grey,
            size: 40,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: TextStyle(
                    color: item.isAvailable ? Colors.white : Colors.grey,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  item.description,
                  style: TextStyle(
                    color: item.isAvailable ? Colors.grey : Colors.grey[600],
                    fontSize: 12,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: item.serverType == 'RP'
                            ? Colors.blue.withOpacity(0.2)
                            : Colors.orange.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: item.serverType == 'RP'
                              ? Colors.blue
                              : Colors.orange,
                        ),
                      ),
                      child: Text(
                        item.serverType,
                        style: TextStyle(
                          color: item.serverType == 'RP'
                              ? Colors.blue
                              : Colors.orange,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '\$${item.price}',
                      style: TextStyle(
                        color: item.isAvailable ? Colors.green : Colors.grey,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 8),
                    if (!item.isAvailable)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.red.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: Colors.red),
                        ),
                        child: const Text(
                          'HIDDEN',
                          style: TextStyle(
                            color: Colors.red,
                            fontSize: 8,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Column(
            children: [
              IconButton(
                onPressed: () => _showEditItemDialog(item),
                icon: const Icon(Icons.edit, color: Colors.blue),
              ),
              IconButton(
                onPressed: () => _showDeleteDialog(item),
                icon: const Icon(Icons.delete, color: Colors.red),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showDeleteDialog(StoreItem item) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.black,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: Colors.white, width: 2),
          ),
          title: const Text(
            'Delete Item',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          content: Text(
            'Are you sure you want to delete "${item.name}"?',
            style: const TextStyle(color: Colors.grey),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey, width: 1),
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: const Text(
                  'Cancel',
                  style: TextStyle(color: Colors.grey),
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _deleteItem(item.id);
              },
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.red, width: 1),
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.red.withOpacity(0.1),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: const Text(
                  'Delete',
                  style: TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  IconData _getItemIcon(String imageResource) {
    switch (imageResource) {
      case 'car_icon':
        return Icons.directions_car;
      case 'house_icon':
        return Icons.house;
      case 'business_icon':
        return Icons.business_center;
      case 'weapon_icon':
        return Icons.security;
      case 'armor_icon':
        return Icons.shield;
      default:
        return Icons.shopping_cart;
    }
  }
}

class StoreItemDialog extends StatefulWidget {
  final StoreItem? item;
  final VoidCallback onSave;

  const StoreItemDialog({super.key, this.item, required this.onSave});

  @override
  State<StoreItemDialog> createState() => _StoreItemDialogState();
}

class _StoreItemDialogState extends State<StoreItemDialog> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _imageController = TextEditingController();
  String _selectedServerType = 'RP';
  bool _isAvailable = true;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    if (widget.item != null) {
      _nameController.text = widget.item!.name;
      _descriptionController.text = widget.item!.description;
      _priceController.text = widget.item!.price.toString();
      _selectedServerType = widget.item!.serverType;
      _imageController.text = widget.item!.imageResource;
      _isAvailable = widget.item!.isAvailable;
    }
  }

  Future<void> _saveItem() async {
    if (_nameController.text.isEmpty || _descriptionController.text.isEmpty) {
      _showSnackBar('Name and description are required');
      return;
    }

    final price = int.tryParse(_priceController.text) ?? 0;
    if (price <= 0) {
      _showSnackBar('Price must be greater than 0');
      return;
    }

    setState(() {
      _isSaving = true;
    });

    try {
      final url = Uri.parse('${baseUrl}admin/admin_store_api.php');
      final headers = {'Content-Type': 'application/json'};

      if (widget.item != null) {
        // Update existing item
        final body = json.encode({
          'id': widget.item!.id,
          'name': _nameController.text,
          'description': _descriptionController.text,
          'price': price,
          'server_type': _selectedServerType,
          'image_resource': _imageController.text.isEmpty
              ? 'shopping_cart'
              : _imageController.text,
          'is_available': _isAvailable ? 1 : 0,
        });

        final response = await http.put(url, headers: headers, body: body);
        final result = json.decode(response.body);

        if (result['success']) {
          _showSnackBar('Item updated successfully');
          Navigator.of(context).pop();
          widget.onSave();
        } else {
          _showSnackBar('Error updating item: ${result['message']}');
        }
      } else {
        // Add new item
        final body = json.encode({
          'name': _nameController.text,
          'description': _descriptionController.text,
          'price': price,
          'server_type': _selectedServerType,
          'image_resource': _imageController.text.isEmpty
              ? 'shopping_cart'
              : _imageController.text,
        });

        final response = await http.post(url, headers: headers, body: body);
        final result = json.decode(response.body);

        if (result['success']) {
          _showSnackBar('Item added successfully');
          Navigator.of(context).pop();
          widget.onSave();
        } else {
          _showSnackBar('Error adding item: ${result['message']}');
        }
      }
    } catch (e) {
      _showSnackBar('Error: $e');
    } finally {
      setState(() {
        _isSaving = false;
      });
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 3)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.black,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: Colors.white, width: 2),
      ),
      child: Container(
        margin: const EdgeInsets.all(14),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white, width: 2),
        ),
        constraints: const BoxConstraints(maxHeight: 600),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            Center(
              child: Text(
                widget.item != null
                    ? '✏️ Edit Store Item'
                    : '🛍️ Add Store Item',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Content
            Flexible(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildTextField(_nameController, 'Item Name', Icons.title),
                    const SizedBox(height: 12),
                    _buildTextField(
                      _descriptionController,
                      'Description',
                      Icons.description,
                      maxLines: 3,
                    ),
                    const SizedBox(height: 12),
                    _buildTextField(
                      _priceController,
                      'Price',
                      Icons.attach_money,
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: 12),
                    _buildServerTypeDropdown(),
                    const SizedBox(height: 12),
                    _buildTextField(
                      _imageController,
                      'Image Resource (optional)',
                      Icons.image,
                    ),
                    const SizedBox(height: 12),
                    _buildAvailabilitySwitch(),
                    const SizedBox(height: 20),

                    // Action Buttons
                    Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: _isSaving
                                ? null
                                : () => Navigator.of(context).pop(),
                            child: Container(
                              height: 52,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: _isSaving ? Colors.grey : Colors.white,
                                  width: 2,
                                ),
                                borderRadius: BorderRadius.circular(26),
                                color: Colors.transparent,
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.cancel,
                                    color: _isSaving
                                        ? Colors.grey
                                        : Colors.white,
                                    size: 20,
                                  ),
                                  const SizedBox(width: 12),
                                  Text(
                                    'Cancel',
                                    style: TextStyle(
                                      color: _isSaving
                                          ? Colors.grey
                                          : Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: GestureDetector(
                            onTap: _isSaving ? null : _saveItem,
                            child: Container(
                              height: 52,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: _isSaving ? Colors.grey : Colors.white,
                                  width: 2,
                                ),
                                borderRadius: BorderRadius.circular(26),
                                color: _isSaving
                                    ? Colors.grey.withOpacity(0.2)
                                    : Colors.transparent,
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  _isSaving
                                      ? const SizedBox(
                                          width: 20,
                                          height: 20,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            color: Colors.white,
                                          ),
                                        )
                                      : Icon(
                                          widget.item != null
                                              ? Icons.save
                                              : Icons.add,
                                          color: Colors.white,
                                          size: 20,
                                        ),
                                  const SizedBox(width: 12),
                                  Text(
                                    _isSaving
                                        ? 'Saving...'
                                        : widget.item != null
                                        ? 'Update'
                                        : 'Add Item',
                                    style: TextStyle(
                                      color: _isSaving
                                          ? Colors.grey
                                          : Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(
    TextEditingController controller,
    String hint,
    IconData icon, {
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white, width: 1),
      ),
      child: TextField(
        controller: controller,
        style: const TextStyle(color: Colors.white),
        maxLines: maxLines,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.grey),
          prefixIcon: Icon(icon, color: Colors.white),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.all(16),
        ),
      ),
    );
  }

  Widget _buildServerTypeDropdown() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white, width: 1),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: DropdownButton<String>(
        value: _selectedServerType,
        dropdownColor: Colors.black,
        style: const TextStyle(color: Colors.white),
        underline: const SizedBox(),
        isExpanded: true,
        items: ['RP', 'PVP']
            .map(
              (type) => DropdownMenuItem(
                value: type,
                child: Row(
                  children: [
                    Icon(
                      type == 'RP' ? Icons.people : Icons.sports_esports,
                      color: type == 'RP' ? Colors.blue : Colors.orange,
                    ),
                    const SizedBox(width: 8),
                    Text(type),
                  ],
                ),
              ),
            )
            .toList(),
        onChanged: (value) {
          setState(() {
            _selectedServerType = value!;
          });
        },
      ),
    );
  }

  Widget _buildAvailabilitySwitch() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white, width: 1),
      ),
      child: Row(
        children: [
          Icon(
            _isAvailable ? Icons.visibility : Icons.visibility_off,
            color: _isAvailable ? Colors.green : Colors.grey,
          ),
          const SizedBox(width: 12),
          const Text(
            'Available in store:',
            style: TextStyle(color: Colors.white, fontSize: 16),
          ),
          const Spacer(),
          Switch(
            value: _isAvailable,
            onChanged: (value) {
              setState(() {
                _isAvailable = value;
              });
            },
            activeColor: Colors.green,
          ),
        ],
      ),
    );
  }
}

class StoreItem {
  final String id;
  final String name;
  final String description;
  final int price;
  final String serverType;
  final String imageResource;
  final bool isAvailable;

  StoreItem({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.serverType,
    required this.imageResource,
    required this.isAvailable,
  });

  factory StoreItem.fromJson(Map<String, dynamic> json) {
    return StoreItem(
      id: json['id'].toString(),
      name: json['name'],
      description: json['description'],
      price: int.parse(json['price'].toString()),
      serverType: json['server_type'],
      imageResource: json['image_resource'],
      isAvailable: json['is_available'] == 1,
    );
  }
}
