import 'package:flutterlab01/model/place.dart';
import 'package:flutterlab01/ui/pages/place_page.dart';
import 'package:material_ui/material_ui.dart';

class PlaceCard extends StatelessWidget {
  const new({super.key, required this.place});

  final Place place;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: SizedBox(
              height: 150,
              child: Hero(
                tag: place.imageUrl,
                child: Image.network(place.imageUrl, fit: BoxFit.cover),
              ),
            ),
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  place.name,
                  style: TextStyle(
                    fontSize: TextTheme.of(context).labelLarge?.fontSize,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ),
            ],
          ),
          /*Row(
            children: [
              Text(
                "${place.starsCount}",
                style: TextStyle(
                  fontSize: TextTheme.of(context).bodySmall?.fontSize,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Icon(Icons.star, color: Colors.yellow[800], size: 16),
            ],
          ),*/
        ],
      ),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => PlacePage(place: place)),
        );
      },
    );
  }
}
