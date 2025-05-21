import 'package:flutter/material.dart';
import '../models/wisata_model.dart';

class WisataCard extends StatelessWidget {
  final Wisata wisata;
  final VoidCallback onTap;

  const WisataCard({super.key, required this.wisata, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              'assets/images/${wisata.pathFolder}/hero.jpg',
              height: 120,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            wisata.nama,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
