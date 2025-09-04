import 'package:flutter/material.dart';
import '../view_model/room.dart';
import 'widget/reserve_button.dart';
import 'widget/equipment_tags.dart';


class RoomDetailPage extends StatelessWidget {
  final Room room;

  const RoomDetailPage({super.key, required this.room});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(room.roomType ?? "Détails")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (room.imagePath != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  room.imagePath!,
                  width: double.infinity,
                  height: 200,
                  fit: BoxFit.cover
                ),
              ),
            const SizedBox(height: 16),
            Text(
              room.roomType ?? "",
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 40),
            const SizedBox(height: 10),
            Text(room.description ?? ""),
            const SizedBox(height: 10),
            Text("Superficie : ${room.area} m²"),
            Text("Prix : ${room.price?.toStringAsFixed(2)} € / nuit"),
            const SizedBox(height: 20),
            if (room.equipments != null && room.equipments!.isNotEmpty) ...[
              const Text(
                "Équipements :",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              EquipmentTags(equipments: room.equipments!),
            ],
            const Spacer(),
            ReserveButton(
              onPressed: () {
                // TODO: action réserver
              },
            ),
          ],
        ),
      ),
    );
  }
}
