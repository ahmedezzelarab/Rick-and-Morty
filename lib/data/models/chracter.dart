class Character {
  final int id;
  final String name;
  final String status;
  final String species;
  final String gender;
  final String image;
  final List<dynamic> episodes;
  final Map<String, dynamic> origin;
  final Map<String, dynamic> location;

  Character({
    required this.id,
    required this.name,
    required this.status,
    required this.species,
    required this.gender,
    required this.image,
    required this.episodes,
    required this.origin,
    required this.location,
  });

  factory Character.fromJson(Map<String, dynamic> json) {
    return Character(
      id: json['id'],
      name: json['name'],
      status: json['status'],
      species: json['species'],
      gender: json['gender'],
      image: json['image'],
      episodes: List<dynamic>.from(json['episode']),
      origin: Map<String, dynamic>.from(json['origin']),
      location: Map<String, dynamic>.from(json['location']),
    );
  }
}