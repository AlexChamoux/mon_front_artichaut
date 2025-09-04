import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mon_front_artichaut/views/widget/room_card.dart';
import 'package:mon_front_artichaut/view_model/room.dart';
import 'package:mon_front_artichaut/views/widget/reserve_button.dart';

void main() {
  testWidgets('RoomCard affiche correctement les informations de base', (WidgetTester tester) async {
    final room = Room(
      roomType: "Suite Deluxe",
      description: "Grande chambre avec vue sur la mer",
      price: 120.0,
      imagePath: null, // pour éviter le problème d’asset
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: RoomCard(room: room),
        ),
      ),
    );

    // Vérifie le type de chambre
    expect(find.text("Suite Deluxe"), findsOneWidget);

    // Vérifie la description
    expect(find.text("Grande chambre avec vue sur la mer"), findsOneWidget);

    // Vérifie le prix
    expect(find.text("Prix : 120.00 € / nuit"), findsOneWidget);

    // Vérifie le bouton "Réserver"
    expect(find.text("RÉSERVER"), findsOneWidget);
  });
}
