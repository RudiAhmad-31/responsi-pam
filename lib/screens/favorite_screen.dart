import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:responsi_mobile/screens/detail_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavoritePage extends StatefulWidget {
  const FavoritePage({super.key});

  @override
  State<FavoritePage> createState() => _FavoritePageState();
}

class _FavoritePageState extends State<FavoritePage> {
  List<Map<String, dynamic>> favorites = [];

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList('favorites') ?? [];
    setState(() {
      favorites = list.map((e) => jsonDecode(e) as Map<String, dynamic>).toList();
    });
  }

  Future<void> _removeFavorite(int id) async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList('favorites') ?? [];
    list.removeWhere((e) {
      final map = jsonDecode(e) as Map<String, dynamic>;
      return map['id'] == id;
    });
    await prefs.setStringList('favorites', list);
    _loadFavorites();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Item berhasil dihapus')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favorite Page')),
      body: favorites.isEmpty
          ? const Center(child: Text('Belum ada favorit'))
          : ListView.separated(
              itemCount: favorites.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (context, i) {
                final item = favorites[i];
                return Dismissible(
                  key: ValueKey(item['id']),
                  background: Container(
                    color: Colors.red.withOpacity(0.7),
                    alignment: Alignment.centerLeft,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  secondaryBackground: Container(
                    color: Colors.red.withOpacity(0.7),
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  onDismissed: (_) => _removeFavorite(item['id']),
                  child: ListTile(
                    leading: item['image_url'] != null
                        ? Image.network(item['image_url'],
                            width: 56, height: 56, fit: BoxFit.cover)
                        : const Icon(Icons.favorite_border),
                    title: Text(item['title'] ?? '',
                        maxLines: 2, overflow: TextOverflow.ellipsis),
                    subtitle: Text(item['news_site'] ?? 'Unknown'),
                    onTap: () {
                      int type = 0;
                      if (item['type'] == 'blogs') type = 1;
                      if (item['type'] == 'reports') type = 2;

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DetailPage(id: item['id'], type: type),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}
