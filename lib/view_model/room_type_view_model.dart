import '../view_model/room_type.dart';
import '../services/room_type_service.dart';

class RoomTypeViewModel {
  final RoomTypeService service;
  List<RoomType> roomTypes = [];
  String? errorMessage;

  RoomTypeViewModel(this.service);

  Future<void> fetchRoomTypes() async {
    try {
      roomTypes = await service.getRoomTypes();
    } catch (e) {
      errorMessage = "Erreur chargement types de chambres: $e";
      roomTypes = [];
      print(errorMessage);
    }
  }
}
