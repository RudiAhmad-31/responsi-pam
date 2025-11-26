import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../services/api_service.dart';

class DetailPage extends StatefulWidget {
  final int id;
  final int type;

  const DetailPage({super.key, required this.id, required this.type});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  final _api = ApiService();
  late Future<dynamic> _future;

  @override
  void initState() {
    super.initState();
    if (widget.type == 0) {
      _future = _api.fetchArticleDetail(widget.id);
    } else if (widget.type == 1) {
      _future = _api.fetchBlogDetail(widget.id);
    } else {
      _future = _api.fetchReportDetail(widget.id);
    }
  }

  Future<void> _openUrl(String? url) async {
    if (url == null) return;
    final uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Tidak bisa membuka link')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Page')),
      body: FutureBuilder<dynamic>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final item = snapshot.data;
          if (item == null) {
            return const Center(child: Text('Data tidak ditemukan'));
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (item.imageUrl != null)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(item.imageUrl!,
                        fit: BoxFit.cover, width: double.infinity),
                  ),
                const SizedBox(height: 12),
                Text(item.title,
                    style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 6),
                Text('${item.newsSite ?? 'Unknown'} • ${item.publishedAt ?? ''}',
                    style: Theme.of(context).textTheme.bodyMedium),
                const SizedBox(height: 12),
                Text(item.summary ?? 'No summary available',
                    style: Theme.of(context).textTheme.bodyMedium),
                const SizedBox(height: 24),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FutureBuilder<dynamic>(
        future: _future,
        builder: (context, snapshot) {
          final canOpen = snapshot.hasData && snapshot.data?.url != null;
          return FloatingActionButton.extended(
            onPressed: canOpen ? () => _openUrl(snapshot.data.url) : null,
            icon: const Icon(Icons.public),
            label: const Text('Read more'),
          );
        },
      ),
    );
  }
}
