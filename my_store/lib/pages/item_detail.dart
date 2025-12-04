import 'package:flutter/material.dart';
import '../globals.dart';

class ItemDetailPage extends StatelessWidget {
  const ItemDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> item =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>;

    String imageUrl = item['item_image'] ?? '';

    if (imageUrl.isNotEmpty && !imageUrl.startsWith('http')) {
      imageUrl = '${Globals.baseUrl}images/$imageUrl';
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(item['item_name'] ?? 'Détails de l\'article'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            item['item_image'] != null && imageUrl.isNotEmpty
                ? Image.network(
                    imageUrl,
                    fit: BoxFit.cover,
                    height: 200,
                    width: double.infinity,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) {
                        return child;
                      } else {
                        return Center(
                          child: CircularProgressIndicator(
                            value: loadingProgress.expectedTotalBytes != null
                                ? loadingProgress.cumulativeBytesLoaded /
                                    (loadingProgress.expectedTotalBytes ?? 1)
                                : null,
                          ),
                        );
                      }
                    },
                    errorBuilder: (context, error, stackTrace) {
                      return const Center(
                        child: Text('Erreur lors du chargement de l\'image'),
                      );
                    },
                  )
                : const Icon(Icons.image, size: 100, color: Colors.grey),
            const SizedBox(height: 16.0),
            Text(
              item['item_name'] ?? 'Nom non disponible',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8.0),
            Text(
              item['item_description'] ?? 'Description non disponible',
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 8.0),
            Text(
              'Prix: \$${item['price'] ?? 'Prix non disponible'}',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
