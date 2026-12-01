import 'dart:convert';

import 'package:flutterlab01/model/place.dart';
import 'package:http/http.dart' as http;

class PlaceService {
  List<Place> places = [
    Place(
      name: "Bangre Weogo",
      location: "Ouagadougou, Burkina Faso",
      starsCount: 10,
      description: "Le Parc urbain Bangr-Weoogo, situé au cœur de Ouagadougou, est l'un des poumons verts de la capitale burkinabè. Ancienne forêt classée, dont le nom signifie « la forêt du savoir » en langue mooré, il s'étend sur plusieurs centaines d'hectares et abrite une végétation variée ainsi que de nombreuses espèces d'oiseaux et de petits animaux. Aménagé en espace de détente et de loisirs, il accueille aussi bien des familles que des joggeurs, des étudiants et des touristes, qui viennent s'y promener, pratiquer du sport ou profiter de la fraîcheur de ses ombrages. Le parc joue également un rôle important dans la sensibilisation à l'environnement et la préservation de la biodiversité en milieu urbain. Dans une ville en pleine expansion, il constitue un précieux espace de respiration, un lieu de rencontre et un symbole de l'attachement des Burkinabè à leur patrimoine naturel.",
      gpsLocation: "https://maps.app.goo.gl/GpfbqNPFqAq7n2fX8",
      phoneNumber: "76639311",
      imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRmzy3KPKU94PybKKFM-p3RUr0XJI9vPkFbHr6rE-r3RQ&s=10",
    ),
    Place(
      name: "Ruines de Loropéni",
      location: "Loropéni, Région du Sud-Ouest, Burkina Faso",
      starsCount: 9,
      description: "Les ruines de Loropéni, inscrites au patrimoine mondial de l'UNESCO en 2009, sont le premier site burkinabè à avoir reçu cette distinction. Cette vaste forteresse de pierre, entourée de hauts murs en latérite, aurait été édifiée il y a plus de mille ans et liée au commerce de l'or dans la région. Son architecture imposante et son mystère en font un lieu fascinant pour les amateurs d'histoire et d'archéologie.",
      gpsLocation: "https://www.google.com/maps/search/?api=1&query=Ruines+de+Loropéni+Burkina+Faso",
      phoneNumber: "70112233",
      imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTI_zBoCcUhNHpyX47uF88wPT8Nli999i6uFD1OxtC2ZALu4KIH2q3nJpI&s=10",
    ),
    Place(
      name: "Pics de Sindou",
      location: "Sindou, Région des Cascades, Burkina Faso",
      starsCount: 10,
      description: "Les Pics de Sindou sont un impressionnant massif de formations rocheuses sculptées par l'érosion, qui s'élèvent jusqu'à une cinquantaine de mètres au-dessus de la plaine. Ces aiguilles et ces murailles de grès offrent des paysages spectaculaires, particulièrement au lever et au coucher du soleil. Le site est idéal pour la randonnée, la photographie et la découverte de la culture locale des villages environnants.",
      gpsLocation: "https://www.google.com/maps/search/?api=1&query=Pics+de+Sindou+Burkina+Faso",
      phoneNumber: "76445566",
      imageUrl: "https://dynamic-media-cdn.tripadvisor.com/media/photo-o/05/58/2b/93/pics-de-sindou.jpg?w=1200&h=-1&s=1",
    ),
    Place(
      name: "Cascades de Karfiguéla",
      location: "Banfora, Région des Cascades, Burkina Faso",
      starsCount: 9,
      description: "Situées à quelques kilomètres de Banfora, les cascades de Karfiguéla sont l'un des sites naturels les plus appréciés du pays. L'eau y dévale des rochers en plusieurs étages, formant des bassins naturels où il est possible de se rafraîchir, surtout pendant la saison des pluies. Entourées d'une végétation luxuriante et de manguiers, elles constituent un lieu de détente et de promenade très prisé.",
      gpsLocation: "https://www.google.com/maps/search/?api=1&query=Cascades+de+Karfiguéla+Banfora",
      phoneNumber: "70223344",
      imageUrl: "https://upload.wikimedia.org/wikipedia/commons/6/63/Cascades_de_Karfiguela_%2812567794645%29.jpg?utm_source=fr.wikivoyage.org&utm_campaign=index&utm_content=thumbnail_unscaled",
    ),
    Place(
      name: "Lac de Tengréla",
      location: "Banfora, Région des Cascades, Burkina Faso",
      starsCount: 9,
      description: "Le lac de Tengréla, à proximité de Banfora, est célèbre pour sa colonie d'hippopotames que l'on peut observer en pirogue, à une distance raisonnable. Les rives du lac abritent aussi de nombreuses espèces d'oiseaux, ce qui en fait un site apprécié des amateurs d'ornithologie. Une sortie en fin de journée, avec un guide local, est une expérience paisible et mémorable.",
      gpsLocation: "https://www.google.com/maps/search/?api=1&query=Lac+de+Tengréla+Banfora",
      phoneNumber: "78556677",
      imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQK2CQWp8_Q-TgjA5wdeok_lUqw6MlnbjMb2XhXfd_0qQ&s",
    ),
    Place(
      name: "Dômes de Fabédougou",
      location: "Banfora, Région des Cascades, Burkina Faso",
      starsCount: 8,
      description: "Les dômes de Fabédougou sont d'étonnantes formations de grès aux formes arrondies, façonnées par des millions d'années d'érosion. Leur silhouette évoque des champignons ou des tours naturelles, et la lumière dorée du soleil couchant y est particulièrement belle. Le site est facilement accessible depuis Banfora et se prête à la marche et à la photographie.",
      gpsLocation: "https://www.google.com/maps/search/?api=1&query=Dômes+de+Fabédougou+Banfora",
      phoneNumber: "70334455",
      imageUrl: "https://www.geodiversite.net/IMG/jpg/IMG_2495-2.jpg",
    ),
    Place(
      name: "Mare de Bala",
      location: "Bala, près de Bobo-Dioulasso, Burkina Faso",
      starsCount: 8,
      description: "Située à environ une soixantaine de kilomètres de Bobo-Dioulasso, la mare de Bala est un site de conservation où vivent des hippopotames dans leur milieu naturel. Les villageois, qui considèrent ces animaux comme sacrés, participent à leur protection. Les visites se font en pirogue avec des guides locaux, et permettent d'observer aussi de nombreux oiseaux.",
      gpsLocation: "https://www.google.com/maps/search/?api=1&query=Mare+aux+hippopotames+de+Bala+Burkina+Faso",
      phoneNumber: "76667788",
      imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTaZmy3QX8uu5VuTHOts6M65LB_qb6E3l-UzvBfjJmw-QV_3KEf8sUFwkz1&s=10",
    ),
    Place(
      name: "Mosquée de Bobo-Dioulasso",
      location: "Dioulassoba, Bobo-Dioulasso, Burkina Faso",
      starsCount: 9,
      description: "Construite en banco (terre crue) dans le style soudanais, la Grande Mosquée de Bobo-Dioulasso est l'un des plus beaux monuments de la vieille ville de Dioulassoba. Ses contreforts de terre hérissés de poutres en bois lui donnent un aspect unique. En visitant ce quartier historique, on découvre l'histoire de la ville, ses ruelles étroites et ses traditions.",
      gpsLocation: "https://www.google.com/maps/search/?api=1&query=Grande+Mosquée+Bobo-Dioulasso",
      phoneNumber: "20971234",
      imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSdpFqDvlEydIKg0rwD-rcrrfQpuam-9HiBvDyWelS8rvvDvfeH2uUvxc_R&s=10",
    ),
    Place(
      name: "Cour royale de Tiébélé",
      location: "Tiébélé, Région du Centre-Sud, Burkina Faso",
      starsCount: 10,
      description: "La cour royale de Tiébélé, village du peuple Kassena, est célèbre pour ses habitations en terre aux façades richement décorées de motifs géométriques peints par les femmes, avec des pigments naturels. Chaque dessin a une signification symbolique liée à la protection, à la fertilité et à l'histoire de la communauté. C'est l'un des témoignages les plus remarquables de l'architecture traditionnelle d'Afrique de l'Ouest.",
      gpsLocation: "https://www.google.com/maps/search/?api=1&query=Cour+royale+de+Tiébélé+Burkina+Faso",
      phoneNumber: "71889900",
      imageUrl: "https://burkina24.com/wp-content/uploads/2024/08/La-Case-de-Binger-1024x683.jpg",
    ),
    Place(
      name: "Parc national d'Arly",
      location: "Est du Burkina Faso, près de Pama",
      starsCount: 8,
      description: "Le parc national d'Arly fait partie du grand complexe W-Arly-Pendjari, l'un des plus importants espaces de biodiversité d'Afrique de l'Ouest. On y trouve des éléphants, des buffles, des antilopes, des hippotragues, des phacochères et, avec un peu de chance, des lions. Il est apprécié pour les safaris et l'observation de la faune sauvage. Avant toute visite, il est conseillé de se renseigner sur les conditions de sécurité et d'accès.",
      gpsLocation: "https://www.google.com/maps/search/?api=1&query=Parc+national+d'Arly+Burkina+Faso",
      phoneNumber: "70445566",
      imageUrl: "https://infosculturedufaso.net/wp-content/uploads/2025/06/FB_IMG_1750768436632.jpg",
    ),
    Place(
      name: "Palais du Mogho Naba",
      location: "Ouagadougou, Burkina Faso",
      starsCount: 8,
      description: "Le palais du Mogho Naba, empereur des Mossi, est le centre de la tradition mossi à Ouagadougou. Chaque vendredi matin, la cérémonie du « Naba Koom » rassemble des dignitaires en tenue d'apparat autour du souverain, dans un rituel respectueux des coutumes ancestrales. Assister à cette cérémonie permet de mieux comprendre l'organisation sociale et la culture mossi.",
      gpsLocation: "https://www.google.com/maps/search/?api=1&query=Palais+du+Mogho+Naba+Ouagadougou",
      phoneNumber: "25301234",
      imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSgI2_5BkPz00Ptfetwx_0KyAldWbY2bKMyDb5HT6p6IZs1MDzfJEqr97c&s=10",
    ),
    Place(
      name: "Musée national du Burkina Faso",
      location: "Ouagadougou, Burkina Faso",
      starsCount: 7,
      description: "Le Musée national de Ouagadougou présente des collections d'objets ethnographiques, de masques, d'instruments de musique, de vêtements et d'outils traditionnels issus des nombreuses communautés du pays. Il offre un bon aperçu de la diversité culturelle burkinabè. C'est une halte idéale pour comprendre les traditions et l'histoire du pays avant de partir à la découverte des régions.",
      gpsLocation: "https://www.google.com/maps/search/?api=1&query=Musée+national+du+Burkina+Faso+Ouagadougou",
      phoneNumber: "25312345",
      imageUrl: "https://libreinfo.net/wp-content/uploads/2024/09/loo.png",
    ),
    Place(
      name: "Site de sculpture de Laongo",
      location: "Laongo, près de Ouagadougou, Burkina Faso",
      starsCount: 8,
      description: "À environ une trentaine de kilomètres de Ouagadougou, le site de Laongo est un musée à ciel ouvert où des sculpteurs venus du monde entier ont taillé d'immenses blocs de granit. Les œuvres, installées parmi les rochers naturels, forment un parcours à la fois artistique et paysager. Le lieu est idéal pour une sortie d'une journée loin de l'agitation de la capitale.",
      gpsLocation: "https://www.google.com/maps/search/?api=1&query=Site+de+sculpture+de+Laongo+Burkina+Faso",
      phoneNumber: "78990011",
      imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRJKRzzyCSQCrMNG_U3JwpC-GkO4u5N9kzA-FjaWrZ5Dkap6BOWE9vA_VY&s=10",
    ),
    Place(
      name: "Mosquées de Bani",
      location: "Bani, Région du Sahel, Burkina Faso",
      starsCount: 8,
      description: "Le village de Bani, dans le Sahel, est connu pour ses sept mosquées en terre de style soudano-sahélien, qui se dressent sur une colline. Ces édifices, aux murs rugueux ponctués de pointes, témoignent de la longue tradition d'architecture en banco de la région. Le site permet de découvrir un patrimoine religieux et culturel encore vivant.",
      gpsLocation: "https://www.google.com/maps/search/?api=1&query=Mosquées+de+Bani+Burkina+Faso",
      phoneNumber: "70556677",
      imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSN28PZs_ojnPrKusVaVSbS-0CCLPYzEyU4AqCr_Xw7zw&s=10",
    ),
    Place(
      name: "Dunes de Oursi",
      location: "Oursi, Région du Sahel, Burkina Faso",
      starsCount: 8,
      description: "Les dunes d'Oursi, dans le nord du pays, forment un paysage saharien spectaculaire, à proximité de la mare d'Oursi, une zone humide qui attire de nombreux oiseaux migrateurs. La région est aussi le territoire de communautés peules et touarègues, dont on peut découvrir le mode de vie pastoral. C'est une destination pour les voyageurs en quête de grands espaces et d'authenticité. Il est conseillé de se renseigner sur la situation sécuritaire avant de s'y rendre.",
      gpsLocation: "https://www.google.com/maps/search/?api=1&query=Dunes+d'Oursi+Burkina+Faso",
      phoneNumber: "76778899",
      imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTMkRT18kZ6avdD8Ea8oHCNMmGxIcrvX83jUJDmZ3NaWJEnRa3FzK_FNU4&s=10",
    ),
    Place(
      name: "Barrage de Loumbila",
      location: "Loumbila, près de Ouagadougou, Burkina Faso",
      starsCount: 7,
      description: "Le lac de retenue de Loumbila, à une vingtaine de kilomètres de Ouagadougou, est une destination de week-end appréciée des habitants de la capitale. On peut y faire des balades en pirogue, observer les oiseaux, se détendre en bord d'eau et déguster du poisson frais dans les restaurants des environs. Le site offre un cadre calme et verdoyant, idéal pour se ressourcer.",
      gpsLocation: "https://www.google.com/maps/search/?api=1&query=Barrage+de+Loumbila+Burkina+Faso",
      phoneNumber: "25324567",
      imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQkK-yE0mC557r1XjviIi_HlVX_kN1HhFLSSd-BLMpti90ZwK1slXGF9JGr&s=10",
    ),
  ];

  /*  Future<List<Place>> getPlaces() async {
    return Future.delayed(const Duration(seconds: 2), () => places);
  }*/

  Future<List<Place>> getPlaces() async {
    var url = Uri.http('2ie.bagassidev.com', '/api/places');
    http.Response res = await http.get(url);
    List json = jsonDecode(res.body);
    List<Place> mapped = json.map((el) => Place.fromJson(el)).toList();
    return Future.delayed(Duration(seconds: 2), () => mapped);
  }
}
