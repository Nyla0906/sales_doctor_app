import 'package:flutter/material.dart';
import 'package:sales_doctor/features/news/data/model/news_model.dart';

class DetailPage extends StatelessWidget {
  final NewsModel article;
  const DetailPage({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(article.title ?? 'Article')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (article.imageBytes != null)
              Image.memory(article.imageBytes!)
            else if (article.imageUrl != null)
              Image.network(article.imageUrl!)
            else
              Container(
                height: 200,
                color: Colors.grey,
                child: const Icon(Icons.image),
              ),

            const SizedBox(height: 12),
            Text(
              article.title ?? '',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text('Published at: ${article.publishedAt ?? ''}'),
            const SizedBox(height: 16),
            Text(article.content ?? article.description ?? ''),
          ],
        ),
      ),
    );
  }
}
