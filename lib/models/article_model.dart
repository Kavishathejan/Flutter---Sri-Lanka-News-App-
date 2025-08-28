class ArticleModel {
  String? author;
  String? title;
  String? description;
  String? url;
  String? urlToImage;
  String? content;

  ArticleModel({
    this.author,
    this.title,
    this.url,
    this.description,
    this.content,
    this.urlToImage,
  });

  factory ArticleModel.fromJson(Map<String, dynamic> json) {
    return ArticleModel(
      author: json["author"] ?? "Unknown",
      title: json["title"] ?? "",
      description: json["description"] ?? json["text"] ?? "",
      url: json["url"] ?? "",
      urlToImage: (json["urlToImage"] ?? json["image"] ?? "").toString().isNotEmpty
          ? json["urlToImage"] ?? json["image"]
          : "https://via.placeholder.com/150",
      content: json["content"] ?? json["text"] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "author": author,
      "title": title,
      "description": description,
      "url": url,
      "urlToImage": urlToImage,
      "content": content,
    };
  }
}
