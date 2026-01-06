import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/article.dart';

class NewsProvider with ChangeNotifier {
  List<Article> _articles = [];
  bool _isLoading = false;
  String _apiKey = "491b6e28e5be431f91b0378c1bce3948"; 

  List<Article> get articles => _articles;
  bool get isLoading => _isLoading;

  Future<void> fetchNews({String category = "general", String? search}) async {
    _isLoading = true;
    notifyListeners();

    String url = search != null && search.isNotEmpty
        ? "https://newsapi.org/v2/everything?q=$search&apiKey=$_apiKey"
        : "https://newsapi.org/v2/top-headlines?country=us&category=$category&apiKey=$_apiKey";

    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        _articles = (data['articles'] as List).map((e) => Article.fromJson(e)).toList();
      }
    } catch (e) {
      debugPrint("Error: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}