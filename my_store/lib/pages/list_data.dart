import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../globals.dart';
import 'add_item_form.dart';
import 'item_detail.dart';

class ListDataPage extends StatefulWidget {
  const ListDataPage({super.key});

  @override
  State<ListDataPage> createState() => _ListDataPageState();
}

class _ListDataPageState extends State<ListDataPage> {
  List<dynamic> _items = [];

  @override
  void initState() {
    super.initState();
    _fetchItems();
  }

  Future<void> _fetchItems() async {
    var url = Uri.parse("${Globals.baseUrl}get_items.php");
    try {
      var result = await http.get(url);
      var data = json.decode(result.body);
      setState(() {
        _items = data['items'] ?? [];
      });
    } catch (exp) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(exp.toString()),
      ));
    }
  }

  void _showAddItemDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Ajouter un Article'),
          content: AddItemFormPage(onItemAdded: _fetchItems),
        );
      },
    );
  }

  void _navigateToItemDetail(Map<String, dynamic> item) {
    Navigator.pushNamed(
      context,
      '/itemDetail',
      arguments: item,
    );
  }

  Future<void> _deleteItem(String itemId) async {
    bool resp = await showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Suppression"),
          content:
              const Text("Êtes-vous sûr de vouloir supprimer cet article?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text("Annuler"),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text("Supprimer"),
            ),
          ],
        );
      },
    );

    if (resp) {
      var url = Uri.parse("${Globals.baseUrl}delete_item.php");
      try {
        var result =
            await http.post(url, body: json.encode({"item_id": itemId}));
        var data = json.decode(result.body);
        if (data['success'] == true) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Article supprimé !!")),
          );
          _fetchItems();
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(data["message"])),
          );
        }
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.toString())),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Liste des articles"),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: _showAddItemDialog,
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: _items.length,
        itemBuilder: (context, index) {
          var item = _items[index];
          var imgurl = item['item_image'] ?? '';
          var fullImgurl = "${Globals.baseUrl}images/$imgurl";

          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 8.0),
            child: Card(
              elevation: 2,
              child: ListTile(
                leading: Container(
                  width: 50.0,
                  height: 50.0,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.grey[200],
                  ),
                  child: imgurl.isNotEmpty
                      ? Image.network(fullImgurl.toString(), fit: BoxFit.cover)
                      : const Icon(Icons.image, color: Colors.grey),
                ),
                title: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item['item_name'] ?? 'Nom non disponible',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            item['item_description'] ??
                                'Description non disponible',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[600],
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "\$${item["price"].toString()}",
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Colors.green,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Row(
                      children: [
                        IconButton(
                          onPressed: () => _navigateToItemDetail(item),
                          icon: const Icon(
                            Icons.edit,
                            color: Colors.greenAccent,
                          ),
                        ),
                        IconButton(
                          onPressed: () => _deleteItem(item['id'].toString()),
                          icon: const Icon(
                            Icons.delete,
                            color: Colors.redAccent,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                onTap: () => _navigateToItemDetail(item),
              ),
            ),
          );
        },
      ),
    );
  }
}
