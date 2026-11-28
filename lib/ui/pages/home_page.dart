import 'package:flutterlab01/main.dart';
import 'package:flutterlab01/ui/pages/chat_page.dart';
import 'package:flutterlab01/ui/widgets/place_card.dart';
import 'package:flutterlab01/view_models/app_view_model.dart';
import 'package:flutterlab01/view_models/home_view_model.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final AppViewModel _appViewModel = getIt<AppViewModel>();
  final HomeViewModel _homeViewModel = getIt<HomeViewModel>();

  @override
  void initState() {
    super.initState();
    _homeViewModel.getPlaces();
    _appViewModel.initializeModel();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () {
              _appViewModel.toggleTheme();
            },
            icon: ValueListenableBuilder(
              valueListenable: _appViewModel.isDarkMode,
              builder: (ctx, isDarkMode, child) {
                return Icon(
                  isDarkMode!
                      ? Icons.light_mode_outlined
                      : Icons.dark_mode_outlined,
                );
              },
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              Text(
                "(Re) Découvre la beauté du Burkina Faso",
                style: GoogleFonts.slackey(
                  fontSize: TextTheme.of(context).headlineLarge?.fontSize,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              SizedBox(height: 20),
              ValueListenableBuilder(
                valueListenable: _homeViewModel.places,
                builder: (ctx, places, child) {
                  return GridView.builder(
                    itemCount: places.length,
                    itemBuilder: (ctx, index) {
                      return PlaceCard(place: places[index]);
                    },
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 10,
                          mainAxisExtent: 210,
                        ),
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                  );
                },
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: ValueListenableBuilder(
        valueListenable: _appViewModel.isModelInstalled,
        builder: (context, isModelInstalled, child) {
          return isModelInstalled
              ? FloatingActionButton(
                  onPressed: () {
                    Navigator.of(
                      context,
                    ).push(MaterialPageRoute(builder: (context) => ChatPage()));
                  },
                  child: Icon(Icons.assistant_outlined),
                )
              : SizedBox.shrink();
        },
      ),
    );
  }
}
