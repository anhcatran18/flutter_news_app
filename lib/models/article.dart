class Article {
  final String title, description, urlToImage, url, publishedAt, sourceName, content;

  Article({
    required this.title, required this.description, required this.urlToImage,
    required this.url, required this.publishedAt, required this.sourceName, required this.content,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      title: json['title'] ?? "No Title",
      description: json['description'] ?? "No Description",
      urlToImage: json['urlToImage'] ?? "https://via.placeholder.com/600x400.png?text=No+Image",
      url: json['url'] ?? "",
      publishedAt: json['publishedAt'] ?? DateTime.now().toIso8601String(),
      sourceName: json['source']?['name'] ?? "News",
      content: json['content'] ?? "Content not available",
    );
  }
}