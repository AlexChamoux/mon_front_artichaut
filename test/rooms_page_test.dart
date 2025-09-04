import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import '../lib/views/rooms_page.dart';
import '../lib/services/mock_data.dart';

void main() {
  testWidgets('RoomsPage affiche toutes les chambres', (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(home: RoomsPage()));

    expect(find.text("Chambre standard"), findsOneWidget);
    expect(find.text("Chambre de luxe"), findsOneWidget);
    expect(find.text("Suite"), findsOneWidget);

  });
}
