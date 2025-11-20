import 'package:hive/hive.dart';
import 'package:sales_doctor/features/news/data/model/news_model.dart';

class NewsLocalSource {
  final box = Hive.box('newsBox');

  void saveNews(List<NewsModel> list) {
    final data = list.map((e) => e.toJson()).toList();
    box.put('news', data);
  }

  List<NewsModel> getSavedNews() {
    final cached = box.get('news', defaultValue: []);
    try {
      return List<NewsModel>.from(
        (cached as List).map(
          (e) => NewsModel.fromJson(Map<String, dynamic>.from(e as Map)),
        ),
      );
    } catch (e) {
      return [];
    }
  }
}
