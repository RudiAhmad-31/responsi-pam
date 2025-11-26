import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/api_service.dart';
import 'detail_screen.dart';
import '../services/favorite_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _api = ApiService();
  String username = '';
  int _menuIndex = 0;
  late Future<List<dynamic>> _future;

  @override
  void initState() {
    super.initState();
    _loadUsername();
    _future = _api.fetchArticles();
  }

  Future<void> _loadUsername() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      username = prefs.getString('username') ?? '';
    });
  }

  void _switchMenu(int index) {
    setState(() {
      _menuIndex = index;
      if (index == 0) {
        _future = _api.fetchArticles();
      } else if (index == 1) {
        _future = _api.fetchBlogs();
      } else {
        _future = _api.fetchReports();
      }
    });
  }

  Future<void> _toggleFavorite(Map<String, dynamic> item) async {
    final favService = FavoriteService();
    final favorites = await favService.getFavorites();
    final exists = favorites.any((f) => f['id'] == item['id']);
    if (exists) {
      await favService.removeFavorite(item['id']);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Removed from favorites')),
      );
    } else {
      await favService.addFavorite(item);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Added to favorites')),
      );
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Selamat datang $username')),
      body: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ChoiceChip(
                label: const Text('Articles'),
                selected: _menuIndex == 0,
                onSelected: (_) => _switchMenu(0),
              ),
              const SizedBox(width: 8),
              ChoiceChip(
                label: const Text('Blogs'),
                selected: _menuIndex == 1,
                onSelected: (_) => _switchMenu(1),
              ),
              const SizedBox(width: 8),
              ChoiceChip(
                label: const Text('Reports'),
                selected: _menuIndex == 2,
                onSelected: (_) => _switchMenu(2),
              ),
            ],
          ),
          const Divider(),
          Expanded(
            child: FutureBuilder<List<dynamic>>(
              future: _future,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                }
                final items = snapshot.data ?? [];
                if (items.isEmpty) {
                  return const Center(child: Text('No data'));
                }
                return ListView.builder(
                  itemCount: items.length,
                  itemBuilder: (context, i) {
                    final item = items[i];
                    final title = item.title;
                    final site = item.newsSite ?? 'Unknown';
                    final date = item.publishedAt ?? '';
                    final image = item.imageUrl;

                    return ListTile(
                      leading: image != null
                          ? Image.network(image, width: 56, height: 56, fit: BoxFit.cover)
                          : const Icon(Icons.article_outlined),
                      title: Text(title, maxLines: 2, overflow: TextOverflow.ellipsis),
                      subtitle: Text('$site\n$date'),
                      isThreeLine: true,
                      trailing: FutureBuilder<List<Map<String, dynamic>>>(
                        future: FavoriteService().getFavorites(),
                        builder: (context, favSnap) {
                          bool isFav = false;
                          if (favSnap.hasData) {
                            isFav = favSnap.data!.any((f) => f['id'] == item.id);
                          }
                          return IconButton(
                            icon: Icon(
                              isFav ? Icons.favorite : Icons.favorite_border,
                              color: isFav ? Colors.red : Colors.black,
                            ),
                            onPressed: () => _toggleFavorite(item.toJson()),
                          );
                        },
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => DetailPage(
                              id: item.id,
                              type: _menuIndex,
                            ),
                          ),
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
