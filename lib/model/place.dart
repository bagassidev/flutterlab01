class Place {
  String name;
  String location;
  int starsCount;
  String description;
  String gpsLocation;
  String phoneNumber;
  String imageUrl;

  Place({
    required this.name,
    required this.location,
    required this.starsCount,
    required this.description,
    required this.gpsLocation,
    required this.phoneNumber,
    required this.imageUrl,
  });

  Place.fromJson(Map<String, dynamic> json)
    : name = json['name'],
      location = json['location'],
      imageUrl = json['imageUrl'],
      phoneNumber = json['phoneNumber'],
      gpsLocation = json['gpsLocation'],
      description = json['description'],
      starsCount = json['starsCount'];
}
