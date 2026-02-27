import 'package:flutter/material.dart';
import '../widgets/image_grid.dart';

class GalleryScreen extends StatelessWidget {
  const GalleryScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ImageGrid(
      onImageClick: (index) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Photo ${index + 1} clicked')),
        );
      },
    );
  }
}
