import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/article_model.dart';
import '../models/blog_model.dart';
import '../models/report_model.dart';

class ApiService {
  static const base = 'https://api.spaceflightnewsapi.net/v4';

  Future<List<Article>> fetchArticles({int limit = 20}) async {
    final res = await http.get(Uri.parse('$base/articles/?limit=$limit'));
    final data = jsonDecode(res.body);
    return (data['results'] as List)
        .map((e) => Article.fromJson(e))
        .toList();
  }

  Future<List<Blog>> fetchBlogs({int limit = 20}) async {
    final res = await http.get(Uri.parse('$base/blogs/?limit=$limit'));
    final data = jsonDecode(res.body);
    return (data['results'] as List)
        .map((e) => Blog.fromJson(e))
        .toList();
  }

  Future<List<Report>> fetchReports({int limit = 20}) async {
    final res = await http.get(Uri.parse('$base/reports/?limit=$limit'));
    final data = jsonDecode(res.body);
    return (data['results'] as List)
        .map((e) => Report.fromJson(e))
        .toList();
  }

  Future<Article> fetchArticleDetail(int id) async {
    final res = await http.get(Uri.parse('$base/articles/$id/'));
    final data = jsonDecode(res.body);
    return Article.fromJson(data);
  }

  Future<Blog> fetchBlogDetail(int id) async {
    final res = await http.get(Uri.parse('$base/blogs/$id/'));
    final data = jsonDecode(res.body);
    return Blog.fromJson(data);
  }

  Future<Report> fetchReportDetail(int id) async {
    final res = await http.get(Uri.parse('$base/reports/$id/'));
    final data = jsonDecode(res.body);
    return Report.fromJson(data);
  }
}
