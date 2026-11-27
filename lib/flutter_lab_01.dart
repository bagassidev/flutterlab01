import 'package:flutterlab01/widgets/button_section.dart';
import 'package:flutterlab01/widgets/image_section.dart';
import 'package:flutterlab01/widgets/text_section.dart';
import 'package:flutterlab01/widgets/title_section.dart';
import 'package:material_ui/material_ui.dart';

class FlutterLab01 extends StatelessWidget {
  const FlutterLab01({super.key});

  @override
  Widget build(BuildContext context) {
    const String appTitle = 'Flutter layout demo';
    /*    final brightness = View.of(context).platformDispatcher.platformBrightness;

    // Use with Google Fonts package to use downloadable fonts
    TextTheme textTheme = createTextTheme(context, "Roboto", "Nunito Sans");

    MaterialTheme theme = MaterialTheme(textTheme);*/

    return MaterialApp(
      // theme: brightness == Brightness.light ? theme.light() : theme.dark(),
      title: appTitle,
      home: Scaffold(
        appBar: AppBar(title: const Text(appTitle)),
        body: SingleChildScrollView(
          child: Column(
            children: [
              ImageSection(image: 'assets/bangr-weogo.jpeg'),
              TitleSection(
                name: "Bangre Weogo",
                location: "Ouagadougou, Burkina Faso",
              ),
              ButtonSection(),
              TextSection(
                description: "Le Parc urbain Bangr-Weoogo, situé au cœur de Ouagadougou, est l'un des poumons verts de la capitale burkinabè. Ancienne forêt classée, dont le nom signifie « la forêt du savoir » en langue mooré, il s'étend sur plusieurs centaines d'hectares et abrite une végétation variée ainsi que de nombreuses espèces d'oiseaux et de petits animaux. Aménagé en espace de détente et de loisirs, il accueille aussi bien des familles que des joggeurs, des étudiants et des touristes, qui viennent s'y promener, pratiquer du sport ou profiter de la fraîcheur de ses ombrages. Le parc joue également un rôle important dans la sensibilisation à l'environnement et la préservation de la biodiversité en milieu urbain. Dans une ville en pleine expansion, il constitue un précieux espace de respiration, un lieu de rencontre et un symbole de l'attachement des Burkinabè à leur patrimoine naturel.",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
