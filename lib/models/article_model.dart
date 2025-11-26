class Article {
  final int id;
  final String title;
  final String? imageUrl;
  final String? newsSite;
  final String? publishedAt;
  final String? summary;
  final String? url;

  Article({
    required this.id,
    required this.title,
    this.imageUrl,
    this.newsSite,
    this.publishedAt,
    this.summary,
    this.url,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      id: json['id'],
      title: json['title'] ?? '',
      imageUrl: json['image_url'],
      newsSite: json['news_site'],
      publishedAt: json['published_at'],
      summary: json['summary'],
      url: json['url'],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'image_url': imageUrl,
        'news_site': newsSite,
        'published_at': publishedAt,
        'summary': summary,
        'url': url,
      };
}
