import 'package:flutterlab01/model/place.dart';
import 'package:flutterlab01/ui/widgets/button_section.dart';
import 'package:flutterlab01/ui/widgets/image_section.dart';
import 'package:flutterlab01/ui/widgets/text_section.dart';
import 'package:flutterlab01/ui/widgets/title_section.dart';
import 'package:material_ui/material_ui.dart';

class PlacePage extends StatelessWidget {
  const PlacePage({super.key, required this.place});

  final Place place;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            ImageSection(image: place.imageUrl),
            TitleSection(name: place.name, location: place.location),
            ButtonSection(place: place),
            TextSection(description: place.description),
          ],
        ),
      ),
    );
  }
}
