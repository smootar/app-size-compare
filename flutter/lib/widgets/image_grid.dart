import 'package:flutter/material.dart';

class ImageGrid extends StatelessWidget {
  final Function(int) onImageClick;

  const ImageGrid({
    Key? key,
    required this.onImageClick,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final colors = [
      Colors.pink,
      Colors.purple,
      Colors.blue,
      Colors.cyan,
      Colors.green,
      Colors.orange,
    ];

    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemCount: 6,
      itemBuilder: (context, index) {
        return InkWell(
          onTap: () => onImageClick(index),
          child: Card(
            elevation: 2,
            child: Container(
              color: colors[index],
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.photo,
                    size: 32,
                    color: Colors.white,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Photo ${index + 1}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
