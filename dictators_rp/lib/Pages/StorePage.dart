import 'package:flutter/material.dart';
import '../Widgets/BottomNavigation.dart';
import '../Widgets/globals.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class StorePage extends StatefulWidget {
  const StorePage({super.key});

  @override
  State<StorePage> createState() => _StorePageState();
}

class _StorePageState extends State<StorePage> {
  int _currentNavPosition = 2;
  bool _isRPServerSelected = true;
  List<StoreItem> _rpItems = [];
  List<StoreItem> _pvpItems = [];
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
      // Load RP items
      final rpResponse = await http.get(
        Uri.parse('${baseUrl}admin/admin_store_api.php?server_type=RP'),
      );

      // Load PVP items
      final pvpResponse = await http.get(
        Uri.parse('${baseUrl}admin/admin_store_api.php?server_type=PVP'),
      );

      if (rpResponse.statusCode == 200 && pvpResponse.statusCode == 200) {
        final rpData = json.decode(rpResponse.body);
        final pvpData = json.decode(pvpResponse.body);

        setState(() {
          _rpItems = (rpData['data'] as List)
              .map((item) => StoreItem.fromJson(item))
              .toList();
          _pvpItems = (pvpData['data'] as List)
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
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error loading store items: $e'),
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  void _onItemSelected(int index) {
    setState(() {
      _currentNavPosition = index;
    });

    switch (index) {
      case 0:
        Navigator.pushNamed(context, '/home');
        break;
      case 1:
        Navigator.pushNamed(context, '/app');
        break;
      case 2:
        break;
      case 3:
        Navigator.pushNamed(context, '/account');
        break;
    }
  }

  void _switchToRPServer() {
    setState(() {
      _isRPServerSelected = true;
    });
  }

  void _switchToPVPServer() {
    setState(() {
      _isRPServerSelected = false;
    });
  }

  void _purchaseItem(StoreItem item) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Purchased ${item.name} for \$${item.price} (${item.serverType} Server)',
        ),
        duration: const Duration(seconds: 2),
      ),
    );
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
              child: CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Column(
                        children: [
                          const SizedBox(height: 8),
                          Text(
                            'Treasury',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 26,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 0.05,
                              fontFamily: 'sans-serif',
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Purchase items for your gaming experience',
                            style: TextStyle(
                              color: const Color(0xFFB0B0B0),
                              fontSize: 14,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 36),
                      constraints: const BoxConstraints(maxWidth: 500),
                      child: Column(
                        children: [
                          const SizedBox(height: 32),
                          _buildServerTypeSelector(),
                          const SizedBox(height: 24),
                          _isLoading
                              ? _buildLoadingIndicator()
                              : _buildStoreItems(),
                          _buildComingSoonMessage(),
                          const SizedBox(height: 40),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            BottomNavigation(
              currentPosition: _currentNavPosition,
              onItemSelected: _onItemSelected,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 64, left: 16, right: 16, bottom: 16),
      child: Row(
        children: [
          _buildBackButton(context),
          const Spacer(),
          // Add Admin button if user is admin
          if (currentUser?.isAdmin ?? false) _buildAdminButton(context),
        ],
      ),
    );
  }

  Widget _buildBackButton(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => Navigator.of(context).pop(),
          child: Container(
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
      ),
    );
  }

  Widget _buildAdminButton(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.amber, width: 2),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {
            Navigator.pushNamed(context, '/admin_store_management');
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.admin_panel_settings, color: Colors.amber, size: 18),
                SizedBox(width: 6),
                Text(
                  'Admin',
                  style: TextStyle(
                    color: Colors.amber,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildServerTypeSelector() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: Container(
        padding: const EdgeInsets.all(8),
        child: Row(
          children: [
            Expanded(
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: _switchToRPServer,
                  child: Container(
                    height: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: const Color(0xFF2196F3),
                        width: 2,
                      ),
                      color: _isRPServerSelected
                          ? const Color(0xFF2196F3).withOpacity(0.2)
                          : Colors.transparent,
                    ),
                    child: Center(
                      child: Text(
                        'RP Server',
                        style: TextStyle(
                          color: const Color(0xFF2196F3),
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: _switchToPVPServer,
                  child: Container(
                    height: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: const Color(0xFFFF5722),
                        width: 2,
                      ),
                      color: !_isRPServerSelected
                          ? const Color(0xFFFF5722).withOpacity(0.2)
                          : Colors.transparent,
                    ),
                    child: Center(
                      child: Text(
                        'PVP Server',
                        style: TextStyle(
                          color: const Color(0xFFFF5722),
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingIndicator() {
    return Container(
      padding: const EdgeInsets.all(40),
      child: const CircularProgressIndicator(color: Colors.white),
    );
  }

  Widget _buildStoreItems() {
    final items = _isRPServerSelected ? _rpItems : _pvpItems;
    final isEmpty = items.isEmpty;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Text(
              _isRPServerSelected ? 'RP Server Items' : 'PVP Server Items',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            if (isEmpty)
              Padding(
                padding: const EdgeInsets.all(32.0),
                child: Text(
                  _isRPServerSelected
                      ? 'No RP items available'
                      : 'No PVP items available',
                  style: const TextStyle(
                    color: Color(0xFFB0B0B0),
                    fontSize: 16,
                  ),
                  textAlign: TextAlign.center,
                ),
              )
            else
              Column(
                children: items.map((item) => _buildItemCard(item)).toList(),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildItemCard(StoreItem item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: Colors.white.withOpacity(0.1),
            ),
            child: Icon(
              _getItemIcon(item.imageResource),
              color: Colors.white,
              size: 28,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  item.description,
                  style: const TextStyle(
                    color: Color(0xFFB0B0B0),
                    fontSize: 13,
                    height: 1.4,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '\$${item.price}',
                style: const TextStyle(
                  color: Color(0xFF4CAF50),
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white, width: 2),
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(10),
                    onTap: () => _purchaseItem(item),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: const Text(
                        'BUY',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildComingSoonMessage() {
    return Container(
      margin: const EdgeInsets.only(top: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.update, color: Colors.white, size: 16),
          SizedBox(width: 8),
          Text(
            'More items coming soon!',
            style: TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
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
