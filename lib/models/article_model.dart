class Article {
  final String id;
  final String title;
  final String authors;
  final String url;
  final String image_url;
  final String news_site;
  final String summary;
  final String published_at;
  final String updated_at;
  final String featured;

Article({
  required this.id,
  required this.title,
  required this.authors,
  required this.url,
  required this.image_url,
  required this.news_site,
  required this.summary,
  required this.published_at,
  required this.updated_at,
  required this.featured
})

  : super(); factory Article.fromJson(Map<String, dynamic> json) {
  return Article(
    id: json['id'] ?? "",
    title: json['title'] ?? "",
    authors: json['authors'] ?? "",
    url: json['url'] ?? "",
    image_url: json['image_url'] ?? "",
    news_site: json['news_site'] ?? "",
    summary: json['summary'] ?? "",
    published_at: json['published_at'] ?? "",
    updated_at: json['updated_at'] ?? "",
    featured: json['featured'] ?? "",
  );
}

}