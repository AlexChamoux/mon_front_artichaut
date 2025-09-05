class RoomType {
  final int id;
  final String roomType;
  final String description;
  final int area;
  final double price;
  final List<String> equipments;
  final String? imagePath;
  final int hotelId; // ⚠ ajouter ici

  RoomType({
    required this.id,
    required this.roomType,
    required this.description,
    required this.area,
    required this.price,
    required this.equipments,
    this.imagePath,
    required this.hotelId,
  });

  factory RoomType.fromJson(Map<String, dynamic> json) {
    return RoomType(
      id: json['id'] ?? 0,
      roomType: json['roomType'] ?? '',
      description: json['description'] ?? '',
      area: json['area'] ?? 0,
      price: (json['price'] as num?)?.toDouble() ?? 0,
      equipments: (json['equipments'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList() ?? [],
      imagePath: json['imagePath'],
      hotelId: json['hotelId'] ?? 0, // valeur par défaut si null
    );
  }
}
