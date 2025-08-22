import 'package:flutter/material.dart';

class InfoPage extends StatelessWidget {
  const InfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          
          Container(
            height: 220,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.grey[200],
            ),
            child: Image.network(
              'https://static.promediateknologi.id/crop/0x0:0x0/0x0/webp/photo/p2/75/2025/05/02/Gambar-WhatsApp-2025-05-02-pukul-092416_39178825-1840146424.jpg',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return const Center(
                  child: Icon(Icons.error, size: 50, color: Colors.red),
                );
              },
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Center(
                  child: CircularProgressIndicator(
                    value: loadingProgress.expectedTotalBytes != null
                        ? loadingProgress.cumulativeBytesLoaded /
                        loadingProgress.expectedTotalBytes!
                        : null,
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 24),

          const Text(
            'Scuderia Ferrari',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.red,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Scuderia Ferrari adalah tim balap mobil asal Italia dan divisi balap dari pabrikan mobil Ferrari. '
                'Tim ini berlaga di Kejuaraan Dunia Formula Satu (F1) dan merupakan satu-satunya tim yang telah berkompetisi '
                'di setiap musim sejak balapan tersebut dimulai pada tahun 1950. Ferrari adalah tim tersukses dalam sejarah F1 '
                'dengan rekor 16 Gelar Konstruktor dan 15 Gelar Pembalap.',
            style: TextStyle(
              fontSize: 16,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}