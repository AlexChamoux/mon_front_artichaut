import 'package:flutter/material.dart';
import '../../view_model/room_type.dart';
import 'reserve_button.dart';
import '../reservation/reservation_form_page.dart';


class RoomCard extends StatelessWidget {
  final RoomType roomType;
  final VoidCallback onTap;

  const RoomCard({super.key, required this.roomType, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Card(
        margin: const EdgeInsets.only(bottom: 20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 3,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (roomType.imagePath != null)
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    roomType.imagePath!,
                    width: double.infinity,
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                ),
              Text(roomType.roomType, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
              const SizedBox(height: 8),
              Text(roomType.description),
              Text("Prix : ${roomType.price.toStringAsFixed(2)} € / nuit"),
              const SizedBox(height: 12),
              ReserveButton(onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ReservationFormPage(roomType: room, apiClient: ApiClient()),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
