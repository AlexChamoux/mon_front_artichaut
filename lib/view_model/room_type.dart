class RoomType {
  final int id;
  final String roomType;
  final String description;
  final int area;
  final double price;
  final List<String> equipments;
  final String? imagePath;

  RoomType({
    required this.id,
    required this.roomType,
    required this.description,
    required this.area,
    required this.price,
    required this.equipments,
    this.imagePath,
  });

  factory RoomType.fromJson(Map<String, dynamic> json) {
    return RoomType(
      id: json['id'],
      roomType: json['roomType'] ?? '',
      description: json['description'] ?? '',
      area: json['area'] ?? 0,
      price: (json['price'] as num?)?.toDouble() ?? 0,
      equipments: (json['equipments'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList() ??
          [],
      imagePath: json['imagePath'],
    );
  }
}
