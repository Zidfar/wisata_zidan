import 'package:flutter/material.dart';
import '../models/wisata_model.dart';
import '../widgets/image_carousel.dart';

class DetailScreen extends StatelessWidget {
  final Wisata wisata;

  const DetailScreen({super.key, required this.wisata});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset('assets/images/${wisata.pathFolder}/hero.jpg'),
            ),
            const SizedBox(height: 16),
            Center(
              child: Text(
                wisata.nama,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    const Icon(Icons.calendar_today),
                    Text('Buka'),
                    Text(wisata.jamBuka),
                  ],
                ),
                Column(
                  children: [
                    const Icon(Icons.monetization_on),
                    Text('Harga'),
                    Text(wisata.harga),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Text(
              'Tentang',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(wisata.deskripsi),
            const SizedBox(height: 16),
            const Text('Galeri', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            ImageCarousel(folder: wisata.pathFolder),
          ],
        ),
      ),
    );
  }
}
