import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:my_store/add_item_form.dart';
import 'package:my_store/editData.dart';
import 'package:my_store/globals.dart' as globals;
import 'dart:convert';

class ListData extends StatefulWidget {
  const ListData({super.key});
  @override
  State<ListData> createState() => _ListDataState();
}

class _ListDataState extends State<ListData> {
  List<dynamic> _items = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchItems();
  }

  Future<void> _fetchItems() async {
    var url = Uri.parse("${globals.baseUrl}get_items.php");
    try {
      var result = await http.get(url);
      var data = json.decode(result.body);
      setState(() {
        _items = data['items'] ?? [];
        _isLoading = false;
      });
    } catch (exp) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Erreur: ${exp.toString()}"),
          backgroundColor: Colors.red,
        ),
      );
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _showAddItemDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: AddItemForm(onItemAdded: _fetchItems),
          ),
        );
      },
    );
  }

  void _navigateToItemDetail(Map<String, dynamic> item) {
    Navigator.pushNamed(context, '/itemDetail', arguments: item);
  }

  Future<void> deleteItem(String itemId, String itemName) async {
    bool resp = await showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Confirmer la suppression"),
          content: Text("Êtes-vous sûr de vouloir supprimer \"$itemName\" ?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text("Annuler"),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              style: TextButton.styleFrom(foregroundColor: Colors.red),
              child: const Text("Supprimer"),
            )
          ],
        );
      },
    );

    if (resp) {
      var url = Uri.parse("${globals.baseUrl}delete_item.php");
      try {
        var result = await http.post(
          url,
          body: json.encode({"id": itemId}),
          headers: {'Content-Type': 'application/json'},
        );
        var data = json.decode(result.body);
        if (data['success'] == true) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Article supprimé avec succès"),
              backgroundColor: Colors.green,
            ),
          );
          _fetchItems();
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(data["message"]),
              backgroundColor: Colors.red,
            ),
          );
        }
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Erreur: ${e.toString()}"),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  void _editItem(int itemId) {
    var itemToEdit = _items.firstWhere((item) => item['id'] == itemId);
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: EditData(
              item: itemToEdit,
              onItemUpdated: _fetchItems,
            ),
          ),
        );
      },
    );
  }

  Widget _buildItemCard(Map<String, dynamic> item) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: const Color(0xFF4361EE).withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            _getItemIcon(item['item_name']),
            color: const Color(0xFF4361EE),
            size: 24,
          ),
        ),
        title: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item["item_name"],
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2B2D42),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item["item_description"],
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "\$${item["item_price"]}",
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF4CC9F0),
                    ),
                  ),
                ],
              ),
            ),
            Row(
              children: [
                IconButton(
                  onPressed: () => _editItem(item['id']),
                  icon: const Icon(Icons.edit_rounded, color: Colors.blue),
                  tooltip: "Modifier",
                ),
                IconButton(
                  onPressed: () =>
                      deleteItem(item['id'].toString(), item["item_name"]),
                  icon: const Icon(Icons.delete_rounded, color: Colors.red),
                  tooltip: "Supprimer",
                ),
              ],
            ),
          ],
        ),
        onTap: () => _navigateToItemDetail(item),
      ),
    );
  }

  IconData _getItemIcon(String itemName) {
    final name = itemName.toLowerCase();
    if (name.contains('pc') || name.contains('ordinateur')) {
      return Icons.computer_rounded;
    } else if (name.contains('souris')) {
      return Icons.mouse_rounded;
    } else if (name.contains('clé') || name.contains('usb')) {
      return Icons.usb_rounded;
    } else if (name.contains('chaise')) {
      return Icons.chair_rounded;
    } else if (name.contains('disque') || name.contains('dur')) {
      return Icons.storage_rounded;
    } else {
      return Icons.shopping_bag_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Mes Articles",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color(0xFF4361EE),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_rounded, size: 28),
            onPressed: _showAddItemDialog,
            tooltip: "Ajouter un article",
          ),
        ],
      ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF4361EE)),
              ),
            )
          : _items.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.inventory_2_rounded,
                        size: 80,
                        color: Colors.grey[300],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        "Aucun article",
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.grey[500],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "Commencez par ajouter un article",
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[400],
                        ),
                      ),
                    ],
                  ),
                )
              : RefreshIndicator(
                  onRefresh: _fetchItems,
                  color: const Color(0xFF4361EE),
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _items.length,
                    itemBuilder: (context, index) {
                      var item = _items[index];
                      return _buildItemCard(item);
                    },
                  ),
                ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddItemDialog,
        backgroundColor: const Color(0xFF4361EE),
        foregroundColor: Colors.white,
        child: const Icon(Icons.add_rounded),
      ),
    );
  }
}
