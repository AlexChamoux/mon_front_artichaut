// view_model/reservation_search_response.dart

class AvailableRoom {
  final int availableCount;
  final int totalCapacity;
  final List<int> roomNumbers;
  final Room room;

  AvailableRoom({
    required this.availableCount,
    required this.totalCapacity,
    required this.roomNumbers,
    required this.room,
  });

  factory AvailableRoom.fromJson(Map<String, dynamic> json) {
    return AvailableRoom(
      availableCount: json['availableCount'],
      totalCapacity: json['totalCapacity'],
      roomNumbers: List<int>.from(json['roomNumbers']),
      room: Room.fromJson(json['room']),
    );
  }
}

class Room {
  final int id;
  final String name;
  final String description;
  final double price;

  Room({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
  });

  factory Room.fromJson(Map<String, dynamic> json) {
    return Room(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      price: (json['price'] ?? 0).toDouble(),
    );
  }
}

class OptionPrice {
  final String name;
  final double price;

  OptionPrice({required this.name, required this.price});

  factory OptionPrice.fromJson(Map<String, dynamic> json) {
    return OptionPrice(
      name: json['name'],
      price: (json['price'] ?? 0).toDouble(),
    );
  }
}

class ReservationCreateRequest {
  final String arrivalDate;
  final String departureDate;
  final int nbAdult;
  final int nbChildren;
  final int hotelId;
  final int userId;
  final List<int> roomTypeIds;

  ReservationCreateRequest({
    required this.arrivalDate,
    required this.departureDate,
    required this.nbAdult,
    required this.nbChildren,
    required this.hotelId,
    required this.userId,
    required this.roomTypeIds,
  });

  Map<String, dynamic> toJson() => {
    "arrivalDate": arrivalDate,
    "departureDate": departureDate,
    "nbAdult": nbAdult,
    "nbChildren": nbChildren,
    "hotelId": hotelId,
    "userId": userId,
    "roomTypeRequested": roomTypeIds.map((id) => {"roomTypeId": id}).toList(),
  };
}
