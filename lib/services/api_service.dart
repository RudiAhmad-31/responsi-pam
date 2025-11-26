import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:responsi_mobile/models/article_model.dart';

class ApiService {
  static const String article = "https://api.spaceflightnewsapi.net/v4/articles/2100/";
  static const String blog = "https://api.spaceflightnewsapi.net/v4/blogs/2100";
  static const String report = "https://api.spaceflightnewsapi.net/v4/reports/2100";


  // Get all data
  static Future<List<Article>> fetchArticleList(String id) async {
    final response = await http.get(Uri.parse(article));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List articleList = data['article'];
      return articleList.map((json) => Article.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load article list');
    }
  }

  // static Future<List<Article>> fetchBlogList() async {
  //   final response = await http.get(Uri.parse(article));

  //   if (response.statusCode == 200) {
  //     final data = json.decode(response.body);
  //     final List amiiboList = data['amiibo'];
  //     return amiiboList.map((json) => Article.fromJson(json)).toList();
  //   } else {
  //     throw Exception('Failed to load amiibo list');
  //   }
  // }

}

