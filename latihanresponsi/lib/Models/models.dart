class Amiibo {
  final String name;
  final String amiiboSeries;
  final String character;
  final String gameSeries;
  final String type;
  final String image;
  final String tail;
  final String head;
  final Map<String, dynamic> release;

  Amiibo({
    required this.name,
    required this.amiiboSeries,
    required this.character,
    required this.gameSeries,
    required this.type,
    required this.image,
    required this.tail,
    required this.head,
    required this.release,
  });

  factory Amiibo.fromJson(Map<String, dynamic> json) {
    return Amiibo(
      name: json['name'],
      amiiboSeries: json['amiiboSeries'],
      character: json['character'],
      gameSeries: json['gameSeries'],
      type: json['type'],
      image: json['image'],
      tail: json['tail'],
      head: json['head'],
      release: json['release'] ?? {},
    );
  }

  Map<String, dynamic> toJson() => {
    'name': name,
    'amiiboSeries': amiiboSeries,
    'character': character,
    'gameSeries': gameSeries,
    'type': type,
    'image': image,
    'tail': tail,
    'head': head,
    'release': release,
  };
  final Map<String, String> regionMapping = {
    "au": "Australia",
    "eu": "Europe",
    "jp": "Japan",
    "na": "North America",
  };
}
