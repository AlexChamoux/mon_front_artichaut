import 'package:flutter/material.dart';
import '../../view_model/room_type.dart';
import '../../services/api_client.dart';
import '../../view_model/reservation.dart';

class ReservationFormPage extends StatefulWidget {
  final RoomType roomType;
  final ApiClient apiClient; // ⚠️ Nécessaire pour les requêtes API

  const ReservationFormPage({super.key, required this.roomType, required this.apiClient});

  @override
  State<ReservationFormPage> createState() => _ReservationFormPageState();
}

class _ReservationFormPageState extends State<ReservationFormPage> {
  DateTime? _arrivalDate;
  DateTime? _departureDate;
  int _adults = 1;
  int _children = 0;

  Future<void> _selectDate(BuildContext context, bool isArrival) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(Duration(days: isArrival ? 1 : 2)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );

    if (picked != null) {
      setState(() {
        if (isArrival) {
          _arrivalDate = picked;
        } else {
          _departureDate = picked;
        }
      });
    }
  }

  Future<void> _confirmReservation() async {
    if (_arrivalDate == null || _departureDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Veuillez choisir vos dates")),
      );
      return;
    }

    try {
      // ⚡ Construire l'objet à envoyer
      final request = ReservationCreateRequest(
        arrivalDate: _arrivalDate!.toIso8601String(),
        departureDate: _departureDate!.toIso8601String(),
        nbAdult: _adults,
        nbChildren: _children,
        hotelId: widget.roomType.hotelId, // Il faut que RoomType ait un hotelId
        userId: 0, // l’API doit récupérer l’user depuis le token
        roomTypeIds: [widget.roomType.id],
      );

      // ⚡ Appel API
      final response = await widget.apiClient.post('/reservation', request.toJson());

      if (response.statusCode == 201) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Réservation envoyée !")),
        );
        Navigator.pop(context);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Erreur lors de la réservation (${response.statusCode})")),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Erreur lors de la réservation : $e")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Nouvelle Réservation")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Type de chambre : ${widget.roomType.roomType}",
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 16),

            // Dates
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(_arrivalDate == null
                    ? "Date d'arrivée : non choisie"
                    : "Arrivée : ${_arrivalDate!.toLocal()}".split(' ')[0]),
                ElevatedButton(
                  onPressed: () => _selectDate(context, true),
                  child: const Text("Choisir"),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(_departureDate == null
                    ? "Date de départ : non choisie"
                    : "Départ : ${_departureDate!.toLocal()}".split(' ')[0]),
                ElevatedButton(
                  onPressed: () => _selectDate(context, false),
                  child: const Text("Choisir"),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Adultes
            Row(
              children: [
                const Text("Adultes : "),
                IconButton(
                  onPressed: () => setState(() => _adults = (_adults > 1) ? _adults - 1 : 1),
                  icon: const Icon(Icons.remove),
                ),
                Text("$_adults"),
                IconButton(
                  onPressed: () => setState(() => _adults++),
                  icon: const Icon(Icons.add),
                ),
              ],
            ),

            // Enfants
            Row(
              children: [
                const Text("Enfants : "),
                IconButton(
                  onPressed: () => setState(() => _children = (_children > 0) ? _children - 1 : 0),
                  icon: const Icon(Icons.remove),
                ),
                Text("$_children"),
                IconButton(
                  onPressed: () => setState(() => _children++),
                  icon: const Icon(Icons.add),
                ),
              ],
            ),

            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _confirmReservation,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green[900],
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text("CONFIRMER LA RÉSERVATION"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
