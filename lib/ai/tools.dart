import 'package:flutter_edge_ai/flutter_edge_ai.dart';

class Tools {
  static const tools = [
    Tool(
      name: 'add_calendar_event',
      description:
          "Ajoute un événement au calendrier. Appelle cet outil directement, sans "
          "poser de question : ne demande JAMAIS la date du jour, et recopie le jour "
          "tel que l'utilisateur l'a écrit (vendredi, demain...). Si l'heure n'est "
          "pas donnée, omets le champ time. Exemple : « rendez-vous chez le "
          "garagiste vendredi » -> title: Rendez-vous chez le garagiste, "
          "day: vendredi.",
      parameters: {
        'type': 'object',
        'properties': {
          'title': {
            'type': 'string',
            'description': "Titre court de l'événement",
          },
          'day': {
            'type': 'string',
            'description':
                "Jour tel qu'écrit par l'utilisateur : aujourd'hui, demain, "
                "lundi, mardi... dimanche, ou une date AAAA-MM-JJ",
          },
          'time': {
            'type': 'string',
            'description':
                "Heure au format HH:mm (24h). Omettre si non précisée.",
          },
          'location': {'type': 'string', 'description': 'Lieu, optionnel'},
        },
        'required': ['title', 'day'],
      },
    ),
  ];
}
