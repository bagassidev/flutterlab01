import 'package:flutterlab01/main.dart';
import 'package:flutterlab01/theme/theme.dart';
import 'package:flutterlab01/theme/util.dart';
import 'package:flutterlab01/ui/pages/home_page.dart';
import 'package:flutterlab01/view_models/app_view_model.dart';
import 'package:material_ui/material_ui.dart';

class FlutterLab01 extends StatelessWidget {
  FlutterLab01({super.key});

  final AppViewModel _appViewModel = getIt<AppViewModel>();

  @override
  Widget build(BuildContext context) {
    const String appTitle = 'Flutter layout demo';
    // final brightness = View.of(context).platformDispatcher.platformBrightness;

    // Use with Google Fonts package to use downloadable fonts
    TextTheme textTheme = createTextTheme(context, "Roboto", "Nunito Sans");

    MaterialTheme theme = MaterialTheme(textTheme);

    return ValueListenableBuilder<bool?>(
      valueListenable: _appViewModel.isDarkMode,
      builder: (context, isDarkMode, child) {
        return MaterialApp(
          theme: isDarkMode == true ? theme.dark() : theme.light(),
          title: appTitle,
          home: HomePage(),
        );
      },
    );
  }
}
