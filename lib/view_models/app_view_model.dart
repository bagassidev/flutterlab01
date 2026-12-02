import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_edge_ai/flutter_edge_ai.dart';
import 'package:flutter_edge_ai_builtin_ai/flutter_edge_ai_builtin_ai.dart';
import 'package:flutter_edge_ai_litertlm/flutter_edge_ai_litertlm.dart';
import 'package:flutterlab01/firebase_options.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppViewModel extends ValueNotifier {
  AppViewModel() : super(false);

  final ValueNotifier<bool> isModelInstalled = ValueNotifier(false);

  void initializeModel() async {
    isModelInstalled.value = false;

    await FlutterEdgeAi.initialize(
      inferenceEngines: [LiteRtLmEngine(), BuiltInAiEngine()],
    );

    // await FlutterEdgeAi.installModel(
    //       modelType: ModelType.gemma4,
    //       fileType: ModelFileType.builtIn,
    //     )
    //     //.fromAsset("assets/models/gemma-4-E2B-it.litertlm").install();
    //     // .fromNetwork(
    //     //   "https://huggingface.co/litert-community/gemma-4-E2B-it-litert-lm/resolve/main/gemma-4-E2B-it.litertlm",
    //     // )
    //     // .withProgress((progress) {
    //     //   print("Download progress: $progress%");
    //     // })
    //     .install();

    await checkLocalModel();

    isModelInstalled.value = true;
  }

  Future<void> _installGeminiNano() async {
    await BuiltInAi.ensureReady(
      onProgress: (percent) => print('Preparing built-in AI: $percent%'),
    );
    await FlutterEdgeAi.installModel(
      modelType: ModelType.general,
      fileType: ModelFileType.builtIn,
    ).fromBundled(BuiltInAiModels.geminiNano.name).install();
  }

  Future<void> checkLocalModel() async {
    final status = await BuiltInAi.availability();

    debugPrint("-------- $status");

    switch (status) {
      case BuiltInAiAvailability.available:
        break;
      case BuiltInAiAvailability.downloadable:
      case BuiltInAiAvailability.downloading:
        await _installGeminiNano(); // cas android
        break;
      default:
        // unavailable* (par exemple unavailableDeviceUnsupported sur émulateur)
        // Repli : modèle Gemma téléchargé, ou fonction désactivée
        //await _installGemma4();
        break;
    }
  }

  Future<void> _installGemma4() async {
    await FlutterEdgeAi.installModel(
      modelType: ModelType.gemma4,
      fileType: ModelFileType.litertlm,
    ).fromAsset("assets/models/gemma-4-E2B-it.litertlm").install();
  }

  final ValueNotifier<bool?> isDarkMode = ValueNotifier(null);

  void toggleTheme() async {
    isDarkMode.value = isDarkMode.value == null ? true : !isDarkMode.value!;
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setBool("isDarkMode", isDarkMode.value!);
  }

  void getPreferredTheme() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    isDarkMode.value = prefs.getBool("isDarkMode") ?? false;
  }
}
