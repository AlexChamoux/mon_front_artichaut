import 'package:flutter/material.dart';
import '../view_model/room_type_view_model.dart';
import '../services/room_type_service.dart';
import '../view_model/room_type.dart';
import 'room_detail_page.dart';
import 'widget/room_card.dart';

class RoomPage extends StatefulWidget {
  final RoomTypeService service;

  const RoomPage({super.key, required this.service});

  @override
  State<RoomPage> createState() => _RoomPageState();
}

class _RoomPageState extends State<RoomPage> {
  late final RoomTypeViewModel viewModel;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    viewModel = RoomTypeViewModel(widget.service);
    _loadRoomTypes();
  }

  Future<void> _loadRoomTypes() async {
    await viewModel.fetchRoomTypes();
    setState(() => _loading = false);
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) return const Center(child: CircularProgressIndicator());
    if (viewModel.errorMessage != null) {
      return Center(child: Text(viewModel.errorMessage!));
    }
    if (viewModel.roomTypes.isEmpty) {
      return const Center(child: Text("Aucun type de chambre trouvé"));
    }

    return ListView.builder(
      itemCount: viewModel.roomTypes.length,
      itemBuilder: (context, index) {
        final roomType = viewModel.roomTypes[index];
        return RoomCard(
          roomType: roomType,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => RoomDetailPage(roomType: roomType),
              ),
            );
          },
        );
      },
    );
  }

}
