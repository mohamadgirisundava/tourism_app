import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:tourism_app/data/model/tourism_detail_response.dart';
import 'package:tourism_app/data/model/tourism_list_response.dart';

class ApiServices {
  static const String baseUrl = 'https://tourism-api.dicoding.dev';

  Future<TourismListResponse> getTourismList() async {
    final response = await http.get(Uri.parse('$baseUrl/list'));

    try {
      if (response.statusCode == 200) {
        return TourismListResponse.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Failed to load tourism list');
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<TourismDetailResponse> getTourismDetail(int id) async {
    final response = await http.get(Uri.parse('$baseUrl/detail/$id'));

    try {
      if (response.statusCode == 200) {
        return TourismDetailResponse.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Failed to load tourism detail');
      }
    } catch (e) {
      rethrow;
    }
  }
}
