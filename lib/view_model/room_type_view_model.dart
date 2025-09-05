import '../services/room_type_service.dart';
import 'room_type.dart';

class RoomTypeViewModel {
  final RoomTypeService service;
  List<RoomType> roomTypes = [];

  RoomTypeViewModel(this.service);

  Future<void> fetchRoomTypes() async {
    roomTypes = await service.getRoomTypes();
  }
}
