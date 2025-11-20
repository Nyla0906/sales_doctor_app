import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sales_doctor/core/network/api_client.dart';
import 'package:sales_doctor/features/news/data/local/news_local_source.dart';
import 'package:sales_doctor/features/news/data/repo/news_repo.dart';
import 'package:sales_doctor/features/news/logic/news_cubit.dart';
import 'package:sales_doctor/features/news/presentation/widgets/news_item.dart';

class NewsPage extends StatelessWidget {
  const NewsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          NewsCubit(NewsRepo(ApiClient(), NewsLocalSource()))..fetchNews(),
      child: const NewsView(),
    );
  }
}

class NewsView extends StatelessWidget {
  const NewsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Top News')),
      body: BlocBuilder<NewsCubit, NewsState>(
        builder: (context, state) {
          if (state.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.data.isEmpty) {
            return const Center(child: Text('No articles available'));
          }

          return RefreshIndicator(
            onRefresh: () => context.read<NewsCubit>().fetchNews(),
            child: ListView.builder(
              itemCount: state.data.length,
              itemBuilder: (context, index) {
                final item = state.data[index];
                return NewsItem(article: item);
              },
            ),
          );
        },
      ),
    );
  }
}
