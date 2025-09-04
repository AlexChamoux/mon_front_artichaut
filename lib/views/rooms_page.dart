import 'package:flutter/material.dart';
import '../services/mock_data.dart';
import 'widget/room_card.dart';

class RoomsPage extends StatelessWidget {
  const RoomsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Nos chambres")),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: mockRooms.length,
        itemBuilder: (context, index) {
          final room = mockRooms[index];
          return RoomCard(room: room);
        },
      ),
    );
  }
}
