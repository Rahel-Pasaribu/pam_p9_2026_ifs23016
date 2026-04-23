import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../core/constants/api_constants.dart';

class BookService {
  static Future<dynamic> getBooks(int page) async {
    final response = await http.get(
      Uri.parse("${ApiConstants.book}?page=$page&per_page=10"),
      headers: {
        "Accept": "application/json",
      },
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Failed to load book recommendations: ${response.body}");
    }
  }

  static Future<void> generateBook(String genre, int total) async {
    final response = await http.post(
      Uri.parse(ApiConstants.generateBook),
      headers: {
        "Content-Type": "application/json",
        "Accept": "application/json",
      },
      body: jsonEncode({
        "genre": genre,
        "total": total,
      }),
    );

    if (response.statusCode != 200 && response.statusCode != 201) {
      throw Exception("Failed to generate book: ${response.body}");
    }
  }
}