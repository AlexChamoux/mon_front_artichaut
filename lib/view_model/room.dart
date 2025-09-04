class Room {
  final int? id;
  final String? roomType;
  final String? description;
  final int? area;
  final double? price;
  final Map<int, int>? bedTypeIdToCount;
  final List<String>? equipments;
  final String? imagePath;

  Room({
    this.id,
    this.roomType,
    this.description,
    this.area,
    this.price,
    this.bedTypeIdToCount,
    this.equipments,
    this.imagePath,
  });

  factory Room.fromJson(Map<String, dynamic> json) {
    return Room(
      id: json['id'],
      roomType: json['roomType'],
      description: json['description'],
      area: json['area'],
      price: (json['price'] as num?)?.toDouble(),
      bedTypeIdToCount: (json['bedTypeIdToCount'] as Map<String, dynamic>?)
          ?.map((key, value) => MapEntry(int.parse(key), value as int)),
      equipments: (json['equipments'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList(),
      imagePath: json['imagePath'],
    );
  }
}
