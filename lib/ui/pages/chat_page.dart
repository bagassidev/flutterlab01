import 'package:flutter_ai_toolkit/flutter_ai_toolkit.dart';
import 'package:flutterlab01/provider/gemini_nano_provider.dart';
import 'package:flutterlab01/provider/gemma_provider.dart';
import 'package:material_ui/material_ui.dart';

class ChatPage extends StatefulWidget {
  const new({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('KuntigiAI')),
      body: LlmChatView(
        provider: GemmaLocalProvider(),
        // provider: GeminiNanoProvider(),
        welcomeMessage:
            "👋 Bienvenue ! Je suis votre guide pour explorer le Burkina Faso : sites, culture, festivals, conseils pratiques... "
            "Où souhaitez-vous partir à la découverte ? 🌍",
        strings: LlmChatViewStrings(noMessagesYet: "hello"),
        suggestions: [
          "Quel est le top 3 des sites touristiques ?",
          "Visite dans 2 jours du Monument des Martyrs",
          "Quels lieux pour de la musique ?",
        ],
      ),
    );
  }
}
