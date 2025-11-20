import 'package:flutter/material.dart';
import 'package:sales_doctor/features/news/data/model/news_model.dart';
import 'package:sales_doctor/features/news/presentation/pages/detail_page.dart';

class NewsItem extends StatelessWidget {
  final NewsModel article;

  const NewsItem({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: article.imageBytes != null
          ? Image.memory(
              article.imageBytes!,
              width: 70,
              fit: BoxFit.cover,
            )
          : (article.imageUrl != null
                ? Image.network(
                    article.imageUrl!,
                    width: 80,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const Icon(Icons.image),
                  )
                : const Icon(Icons.image)),

      title: Text(article.title ?? ''),
      subtitle: Text(article.description ?? ''),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => DetailPage(article: article)),
        );
      },
    );
  }
}
