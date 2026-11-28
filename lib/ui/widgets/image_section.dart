import 'package:material_ui/material_ui.dart';

class ImageSection extends StatelessWidget {
  const ImageSection({super.key, required this.image});

  final String image;

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: image,
      child: Image.network(image, width: 600, height: 240, fit: BoxFit.cover),
    );
  }
}
