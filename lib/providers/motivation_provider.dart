import 'package:flutter/material.dart';
import '../data/models/book_model.dart';
import '../data/services/book_service.dart';

class BookProvider extends ChangeNotifier {
  List<Book> recommendations = [];
  int page = 1;
  bool isLoading = false;
  bool hasMore = true;
  bool isGenerating = false;

  Future<void> fetchRecommendations() async {
    if (isLoading || !hasMore) return;

    isLoading = true;
    notifyListeners();

    try {
      final result = await BookService.getBooks(page);
      List data = result["data"];

      if (data.isEmpty) {
        hasMore = false;
      } else {
        recommendations.addAll(
          data.map((e) => Book.fromJson(e)).toList(),
        );
        page++;
      }
    } catch (e) {
      debugPrint("Error fetching book: $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> generate(String genre, int total) async {
    isGenerating = true;
    notifyListeners();

    try {
      await BookService.generateBook(genre, total);

      recommendations.clear();
      page = 1;
      hasMore = true;

      await fetchRecommendations();
    } catch (e) {
      debugPrint("Error generating book: $e");
    } finally {
      isGenerating = false;
      notifyListeners();
    }
  }
}