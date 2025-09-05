import 'dart:convert';
import 'package:http/http.dart' as http;
import '../view_model/room_type.dart';
import 'api_config.dart';

class RoomTypeService {
  final String apiUrl;

  RoomTypeService({String? apiUrl}) : apiUrl = apiUrl ?? ApiConfig.baseUrl;

  Future<List<RoomType>> getRoomTypes() async {
    final response = await http.get(Uri.parse('$apiUrl/roomtypes'));

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => RoomType.fromJson(json)).toList();
    } else {
      throw Exception('Erreur lors du chargement des types de chambres');
    }
  }
}
