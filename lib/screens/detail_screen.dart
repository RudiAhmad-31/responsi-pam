import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:responsi_mobile/models/article_model.dart';
import 'package:responsi_mobile/services/api_service.dart';

class DetailScreen extends StatefulWidget {
  final String head;
  const DetailScreen({Key? key, required this.head}) : super(key: key);

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  bool isFavorite = false;

  @override
  void initState() {
    super.initState();
    _checkFavorite();
  }

  Future<void> _checkFavorite() async {
    final prefs = await SharedPreferences.getInstance();
    final favData = prefs.getStringList('favorites') ?? [];
    final exists = favData.any((item) => json.decode(item)['head'] == widget.head);
    setState(() {
      isFavorite = exists;
    });
  }

  Future<void> _toggleFavorite(Article article) async {
    final prefs = await SharedPreferences.getInstance();
    final favData = prefs.getStringList('favorites') ?? [];

    if (isFavorite) {
      favData.removeWhere((item) => json.decode(item)['head'] == article.id);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("${article.title} removed from favorites")),
      );
    } else {
      favData.add(json.encode({
        'title': article.title,
        'authors': article.authors,
        'imageUrl': article.image_url,

      }));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("${article.title} added to favorites")),
      );
    }

    await prefs.setStringList('favorites', favData);
    setState(() {
      isFavorite = !isFavorite;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Article Details"),
        actions: [
          IconButton(
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: isFavorite ? Colors.red : null,
            ),
            onPressed: () async {
              final article = await ApiService.fetchArticleList("");
              _toggleFavorite(article[0]);
            },
          )
        ],
      ),
      // body: FutureBuilder<Article>(
      //   future: ApiService.fetchArticleList(""),
      //   builder: (context, snapshot) {
      //     if (snapshot.connectionState == ConnectionState.waiting) {
      //       return const Center(child: CircularProgressIndicator());
      //     } else if (snapshot.hasError) {
      //       return Center(child: Text("Error: ${snapshot.error}"));
      //     } else if (!snapshot.hasData) {
      //       return const Center(child: Text("No data"));
      //     } else {
      //       final article = snapshot.data!;
      //       return SingleChildScrollView(
      //         padding: const EdgeInsets.all(16.0),
      //         child: Column(
      //           crossAxisAlignment: CrossAxisAlignment.start,
      //           children: [
      //             Center(
      //               child: Image.network(
      //                 article.image_url,
      //                 width: 150,
      //                 height: 150,
      //               ),
      //             ),
      //             const SizedBox(height: 16),
      //             Text("Name: ${article.title}",
      //                 style: const TextStyle(
      //                     fontSize: 20, fontWeight: FontWeight.bold)),
      //             const SizedBox(height: 8),
      //             Text("Article ID : ${article.id}"),
      //             Text("Authors: ${article.authors}"),
      //             Text("Title ${article.title}"),
      //             const SizedBox(height: 12),
      //             const Text("Release Dates:",
      //                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      //           ],
      //         ),
      //       );
      //     }
      //   },
      // ),
    );
  }
}
