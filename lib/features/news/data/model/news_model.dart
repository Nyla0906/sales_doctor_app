import 'dart:typed_data';

class NewsModel {
  final String? title;
  final String? description;
  final String? content;
  final String? imageUrl;
  final String? publishedAt;
  final Uint8List? imageBytes;

  NewsModel({
    this.title,
    this.description,
    this.content,
    this.imageUrl,
    this.publishedAt,
    this.imageBytes,
  });

  Map<String, dynamic> toJson() => {
    "title": title,
    "description": description,
    "content": content,
    "imageUrl": imageUrl,
    "publishedAt": publishedAt,
    "imageBytes": imageBytes?.toList(),
  };


  factory NewsModel.fromJson(Map<String, dynamic> json) {
    return NewsModel(
      title: json["title"],
      description: json["description"],
      content: json["content"],
      imageUrl: json["imageUrl"],
      publishedAt: json["publishedAt"],
      imageBytes: json["imageBytes"] != null
          ? Uint8List.fromList(List<int>.from(json["imageBytes"]))
          : null,
    );
  }
}
