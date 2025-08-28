import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:newsapp/models/article_model.dart';

class News {
  List<ArticleModel> news = [];

  // Fetch Home news reliably
  Future<void> getNews() async {
    news = [];
    const String apiKey = "Add Your Api Key";
    final String url =
        "https://api.worldnewsapi.com/search-news?text=Sri+Lanka&api-key=$apiKey";

    try {
      var response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        var jsonData = jsonDecode(response.body);
        if (jsonData['news'] != null && jsonData['news'] is List) {
          for (var element in jsonData['news']) {
            if (element is Map<String, dynamic>) {
              news.add(ArticleModel.fromJson(element));
            }
          }
          print("✅ Fetched ${news.length} Home news articles");
        }
      } else {
        print("HTTP Error: ${response.statusCode}");
      }
    } catch (e) {
      print("❌ Error fetching Home news: $e");
    }
  }
}

class CategoryNewsClass {
  List<ArticleModel> news = [];

  // Fetch category news reliably
  Future<void> getNews(String category) async {
    news = [];
    const String apiKey = "Add Your Api Key";
    final String url =
        "https://api.worldnewsapi.com/search-news?text=Sri+Lanka+$category&api-key=$apiKey";

    try {
      var response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        var jsonData = jsonDecode(response.body);
        if (jsonData['news'] != null && jsonData['news'] is List) {
          for (var element in jsonData['news']) {
            if (element is Map<String, dynamic>) {
              news.add(ArticleModel.fromJson(element));
            }
          }
          print("✅ Fetched ${news.length} articles for category $category");
        }
      } else {
        print("HTTP Error: ${response.statusCode}");
      }
    } catch (e) {
      print("❌ Error fetching category news: $e");
    }
  }
}
