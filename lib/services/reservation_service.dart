import 'dart:convert';
import 'api_client.dart';
import '../view_model/reservation.dart';

class ReservationService {
  final ApiClient apiClient;

  ReservationService({required this.apiClient});

  Future<List<Reservation>> getUserReservations() async {
    final response = await apiClient.get('/user/reservations');

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => Reservation.fromJson(json)).toList();
    } else {
      throw Exception(
          "Erreur lors de la récupération des réservations (${response.statusCode})");
    }
  }

  Future<void> createReservation(ReservationCreateRequest request) async {
    final response = await apiClient.post('/reservations', request.toJson());

    if (response.statusCode != 200) {
      throw Exception(
          "Erreur lors de la création de la réservation (${response.statusCode})");
    }
  }
}
