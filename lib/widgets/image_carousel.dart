import 'package:flutter/material.dart';

class ImageCarousel extends StatelessWidget {
  final String folder;

  const ImageCarousel({super.key, required this.folder});

  @override
  Widget build(BuildContext context) {
    final List<String> imageList = List.generate(
      3,
      (index) => 'assets/images/$folder/${index + 1}.jpg',
    );

    return SizedBox(
      height: 180,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: imageList.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(right: 12),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                imageList[index],
                width: 250,
                fit: BoxFit.cover,
              ),
            ),
          );
        },
      ),
    );
  }
}
