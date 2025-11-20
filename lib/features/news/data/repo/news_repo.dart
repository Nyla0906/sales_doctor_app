import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:sales_doctor/core/constants/api_constants.dart';
import 'package:sales_doctor/core/network/api_client.dart';
import 'package:sales_doctor/features/news/data/local/news_local_source.dart';
import 'package:sales_doctor/features/news/data/model/news_model.dart';

class NewsRepo {
  final ApiClient client;
  final NewsLocalSource local;

  NewsRepo(this.client, this.local);

  Future<List<NewsModel>> getNews() async {
    final url =
        '${ApiConstants.baseUrl}?country=${ApiConstants.country}&apiKey=${ApiConstants.apiKey}';

    try {
      final response = await client.getRequest(url);

      if (response.statusCode != 200) {
        throw Exception('Server error: ${response.statusCode}');
      }

      final body = jsonDecode(response.body);
      final List articles = body['articles'] ?? [];
      List<NewsModel> result = [];

      for (var item in articles) {
        Uint8List? imageBytes;
        final imageUrl = item['urlToImage'];
        if (imageUrl != null && imageUrl.toString().isNotEmpty) {
          try {
            final imgResponse = await http
                .get(Uri.parse(imageUrl))
                .timeout(const Duration(seconds: 3));

            if (imgResponse.statusCode == 200) {
              imageBytes = imgResponse.bodyBytes;
            } else {
              debugPrint("IMAGE ERROR ${imgResponse.statusCode}: $imageUrl");
            }
          } catch (e) {
            debugPrint("IMAGE LOAD FAILED: $imageUrl");
          }
        }
        result.add(
          NewsModel(
            title: item['title'],
            description: item['description'],
            content: item['content'],
            imageUrl: imageUrl,
            publishedAt: item['publishedAt'],
            imageBytes: imageBytes,
          ),
        );
      }
      local.saveNews(result);

      return result;
    } catch (e) {
      return local.getSavedNews();
    }
  }
}
