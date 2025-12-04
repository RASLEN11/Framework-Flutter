import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:my_store/globals.dart' as globals;

class EditData extends StatefulWidget {
  // CHANGER editData en EditData
  final Map<String, dynamic> item;
  final VoidCallback onItemUpdated;

  const EditData({
    // CHANGER editData en EditData
    Key? key,
    required this.item,
    required this.onItemUpdated,
  }) : super(key: key);

  @override
  State<EditData> createState() =>
      _EditDataState(); // CHANGER editData en EditData
}

class _EditDataState extends State<EditData> {
  // CHANGER editData en EditData
  TextEditingController controllerName = TextEditingController();
  TextEditingController controllerDescription = TextEditingController();
  TextEditingController controllerPrice = TextEditingController();

  Future editData() async {
    var url = Uri.parse("${globals.baseUrl}edit_item.php");
    var response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: json.encode({
        'id': widget.item['id'].toString(),
        'item_name': controllerName.text,
        'item_description': controllerDescription.text,
        'item_price': controllerPrice.text,
        'item_image': widget.item['item_image'],
      }),
    );

    if (response.statusCode == 200) {
      var data = json.decode(response.body);
      if (data['success'] == true) {
        widget.onItemUpdated();
        Navigator.of(context).pop();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content:
                  Text(data['message'] ?? "Erreur lors de la modification")),
        );
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Erreur serveur")),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    controllerName.text = widget.item['item_name'] ?? '';
    controllerDescription.text = widget.item['item_description'] ?? '';
    controllerPrice.text = widget.item['item_price']?.toString() ?? '';
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: controllerName,
              decoration: const InputDecoration(labelText: 'Nom'),
            ),
            TextField(
              controller: controllerDescription,
              decoration: const InputDecoration(labelText: 'Description'),
            ),
            TextField(
              controller: controllerPrice,
              decoration: const InputDecoration(labelText: 'Prix'),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: editData,
              child: const Text("Modifier"),
            ),
          ],
        ),
      ),
    );
  }
}
