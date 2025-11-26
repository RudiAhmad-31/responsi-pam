import 'package:flutter/material.dart';
import 'package:responsi_mobile/screens/detail_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:responsi_mobile/models/article_model.dart';
import 'package:responsi_mobile/services/api_service.dart';


class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    if (index == 1) {
      Navigator.pushNamed(context, '/favorites');
    }
  }

  Future<bool> _isFavorite(String head) async {
    final prefs = await SharedPreferences.getInstance();
    final favData = prefs.getStringList('favorites') ?? [];
    return favData.any((fav) => json.decode(fav)['title'] == head);
  }

  Future<void> _toggleFavorite(Article article, bool isFav) async {
    final prefs = await SharedPreferences.getInstance();
    final favData = prefs.getStringList('favorites') ?? [];

    if (isFav) {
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
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Selamat Datang Rudi"),
        centerTitle: true,
      ),
      body: FutureBuilder<List<Article>>(
        future: ApiService.fetchArticleList(""),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No data"));
          } else {
            final articleList = snapshot.data!;
            return ListView.builder(
              itemCount: articleList.length,
              itemBuilder: (context, index) {
                final article = articleList[index];
                return FutureBuilder<bool>(
                  future: _isFavorite(article.title),
                  builder: (context, favSnapshot) {
                    final isFav = favSnapshot.data ?? false;
                    return ListTile(
                      leading: Image.network(article.image_url, width: 50, height: 50),
                      title: Text(article.title),
                      subtitle: Text("Authors: ${article.authors}"),
                      trailing: IconButton(
                        icon: Icon(
                          isFav ? Icons.favorite : Icons.favorite_border,
                          color: isFav ? Colors.red : null,
                        ),
                        onPressed: () => _toggleFavorite(article, isFav),
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetailScreen(head: article.id),
                          ),
                        );
                      },
                    );
                  },
                );
              },
            );
          }
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "Favorites"),
        ],
      ),
    );
  }
}
