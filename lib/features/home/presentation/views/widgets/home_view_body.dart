import 'package:bookly/core/theme/styles.dart';
import 'package:bookly/features/home/presentation/managers/featureBooksCubit/featured_books_cubit.dart';
import 'package:bookly/features/home/presentation/managers/newestBooksCubit/newest_books_cubit.dart';
import 'package:bookly/features/home/presentation/views/widgets/newest_book_list_view.dart';
import 'package:bookly/features/home/presentation/views/widgets/custom_app_bar.dart';
import 'package:bookly/features/home/presentation/views/widgets/feature_books_list_view.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      color: Colors.lightBlueAccent,
      onRefresh: () async {
        await Future.wait([
          context.read<FeaturedBooksCubit>().getFeaturedBooks(),
          context.read<NewestBooksCubit>().getNewestBooks(),
        ]);
      },
      child: CustomScrollView(
        physics: BouncingScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: CustomAppBar(),
            ),
          ),
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [FeaturedBooksListView(), SizedBox(height: 40)],
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Text('Newest Books', style: Styles.textstyle18),
            ),
          ),

          SliverFillRemaining(child: NewestBooksListView()),
        ],
      ),
    );
  }
}
