import 'package:flutter/material.dart';
import '../models/wisata_model.dart';
import '../widgets/wisata_card.dart';
import 'detail_screen.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final List<Wisata> wisataList = [
    Wisata(
      nama: 'Bromo',
      pathFolder: 'bromo',
      jamBuka: '01:00 - 24:00',
      harga: '20k',
      deskripsi: 'Gunung indah di Jawa Timur',
    ),
    Wisata(
      nama: 'Raja Ampat',
      pathFolder: 'raja_ampat',
      jamBuka: '06:00 - 18:00',
      harga: '50k',
      deskripsi: 'Surga bawah laut Indonesia',
    ),
    Wisata(
      nama: 'Komodo',
      pathFolder: 'komodo',
      jamBuka: '08:00 - 16:00',
      harga: '75k',
      deskripsi: 'Habitat komodo terbesar',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "MAU KEMANA\nHARI INI?",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: ListView.builder(
                  itemCount: wisataList.length,
                  itemBuilder: (context, index) {
                    final wisata = wisataList[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: WisataCard(
                        wisata: wisata,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => DetailScreen(wisata: wisata),
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
