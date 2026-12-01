import 'package:flutterlab01/model/place.dart';
import 'package:flutterlab01/ui/widgets/button_with_text.dart';
import 'package:material_ui/material_ui.dart';

class ButtonSection extends StatelessWidget {
  const ButtonSection({super.key, required this.place});

  final Place place;

  @override
  Widget build(BuildContext ctx) {
    return SizedBox(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          ButtonWithText(icon: Icons.call, label: 'CALL'),
          ButtonWithText(icon: Icons.near_me, label: 'ROUTE'),
          ButtonWithText(icon: Icons.share, label: 'SHARE'),
        ],
      ),
    );
  }
}
