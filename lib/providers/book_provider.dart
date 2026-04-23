import 'package:flutter/material.dart';
import '../data/models/book_model.dart';
import '../data/services/book_service.dart';

class BookProvider extends ChangeNotifier {
  List<Book> recommendations = [];
  int page = 1;
  bool isLoading = false;
  bool hasMore = true;
  bool isGenerating = false;
  String? errorMessage;

  Future<void> fetchRecommendations({bool isRefresh = false}) async {
    if (isRefresh) {
      page = 1;
      recommendations = [];
      hasMore = true;
    }

    if (isLoading || !hasMore) return;

    isLoading = true;
    notifyListeners();

    try {
      final result = await BookService.getBooks(page);

      List<dynamic> dataList = [];
      if (result is List) {
        dataList = result;
      } else if (result is Map && result.containsKey('data')) {
        dataList = result['data'];
      }

      if (dataList.isEmpty) {
        hasMore = false;
      } else {
        final List<Book> newBooks =
        dataList.map((e) => Book.fromJson(e)).toList();
        recommendations.addAll(newBooks);
        page++;
        if (newBooks.length < 10) {
          hasMore = false;
        }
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
    errorMessage = null;
    notifyListeners();

    try {
      await BookService.generateBook(genre, total);
      await Future.delayed(Duration(seconds: 1));
      await fetchRecommendations(isRefresh: true);
    } catch (e) {
      errorMessage = e.toString();
      debugPrint("Error generating book: $e");
    } finally {
      isGenerating = false;
      notifyListeners();
    }
  }
}