import 'package:flutter/material.dart';
import '../view_model/room_type.dart';
import 'widget/reserve_button.dart';
import 'reservation/reservation_form_page.dart';

class RoomDetailPage extends StatelessWidget {
  final RoomType roomType;

  const RoomDetailPage({super.key, required this.roomType});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(roomType.roomType)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (roomType.imagePath != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  roomType.imagePath!,
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: 200,
                ),
              ),
            const SizedBox(height: 16),
            Text("Nom : ${roomType.roomType}",
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text("Description : ${roomType.description}"),
            const SizedBox(height: 8),
            Text("Superficie : ${roomType.area} m²"),
            const SizedBox(height: 8),
            Text("Prix : ${roomType.price.toStringAsFixed(2)} €"),
            const SizedBox(height: 16),

            // 🔥 Les équipements sous forme de chips
            if (roomType.equipments.isNotEmpty) ...[
              const Text("Équipements :",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: roomType.equipments.map((eq) {
                  return Chip(
                    label: Text(eq),
                    backgroundColor: Colors.blue.shade50,
                    labelStyle: const TextStyle(color: Colors.black87),
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  );
                }).toList(),
              ),
            ],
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
    );
  }
}
