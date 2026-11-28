import 'package:flutterlab01/flutter_lab_01.dart';
import 'package:flutterlab01/service/place_service.dart';
import 'package:flutterlab01/view_models/app_view_model.dart';
import 'package:flutterlab01/view_models/home_view_model.dart';
import 'package:get_it/get_it.dart';
import 'package:material_ui/material_ui.dart';

final getIt = GetIt.instance;

void main() {
  _configureDependencies();
  var appViewModel = getIt<AppViewModel>();
  appViewModel.getPreferredTheme();
  //appViewModel.initializeFirebase();
  runApp(FlutterLab01());
}

void _configureDependencies() {
  getIt.registerLazySingleton<AppViewModel>(() => AppViewModel());
  getIt.registerLazySingleton<PlaceService>(() => PlaceService());
  getIt.registerLazySingleton<HomeViewModel>(() => HomeViewModel());
}
