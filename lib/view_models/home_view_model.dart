import 'package:flutterlab01/main.dart';
import 'package:flutterlab01/model/place.dart';
import 'package:flutterlab01/service/place_service.dart';
import 'package:material_ui/material_ui.dart';

class HomeViewModel extends ValueNotifier {
  HomeViewModel() : super(false);

  ValueNotifier<List<Place>> places = ValueNotifier([]);

  final PlaceService _placeService = getIt<PlaceService>();

  void getPlaces() async {
    var results = await _placeService.getPlaces();
    places.value = results;
  }
}
