import 'dart:convert';
import 'package:http/http.dart' as http;
import '../view_model/room_type.dart';
import 'api_config.dart';

class RoomService {
  final String apiUrl;

  RoomService({String? apiUrl}) : apiUrl = apiUrl ?? ApiConfig.baseUrl;

  /// Récupère tous les types de chambre
  Future<List<RoomType>> fetchRoomTypes() async {
    final response = await http.get(Uri.parse('$apiUrl/roomtypes'));

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => RoomType.fromJson(json)).toList();
    } else {
      throw Exception("Erreur de récupération des chambres (${response.statusCode})");
    }
  }
}
