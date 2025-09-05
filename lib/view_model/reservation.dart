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

class Reservation {
  final int id;
  final String arrivalDate;
  final String departureDate;
  final int nbAdult;
  final int nbChildren;
  final Room room;

  Reservation({
    required this.id,
    required this.arrivalDate,
    required this.departureDate,
    required this.nbAdult,
    required this.nbChildren,
    required this.room,
  });

  factory Reservation.fromJson(Map<String, dynamic> json) {
    return Reservation(
      id: json['id'],
      arrivalDate: json['arrivalDate'],
      departureDate: json['departureDate'],
      nbAdult: json['nbAdult'],
      nbChildren: json['nbChildren'],
      room: Room.fromJson(json['room']),
    );
  }
}
