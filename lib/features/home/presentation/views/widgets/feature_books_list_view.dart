import 'package:bookly/core/routing/app_routes_names.dart';
import 'package:bookly/core/utils/app_image_assets.dart';
import 'package:bookly/core/utils/generate_dummy_books.dart';
import 'package:bookly/features/home/presentation/managers/featureBooksCubit/featured_books_cubit.dart';
import 'package:bookly/features/home/presentation/views/widgets/custom_book_image.dart';
import 'package:bookly/shared/custom_error_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';

class FeaturedBooksListView extends StatelessWidget {
  const FeaturedBooksListView({super.key});


  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height * .27;

    return BlocBuilder<FeaturedBooksCubit, FeaturedBooksState>(
      builder: (context, state) {
        if (state is FeaturedBooksFailure) {
          return CustomeErrorBody(errorMessage: state.errorMessage);
        }

        final isLoading = state is FeaturedBooksLoading;

        final books = state is FeaturedBooksSuccess
            ? state.books
            : generateDummyBooks();

        return SizedBox(
          height: height,
          child: Skeletonizer(
            enabled: isLoading,
            effect: const ShimmerEffect(duration: Duration(milliseconds: 1200)),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: books.length,
              itemBuilder: (context, index) {
                final book = books[index];

                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: GestureDetector(
                    onTap: isLoading
                        ? null
                        : () => GoRouter.of(
                            context,
                          ).push(AppRoutesNames.bookDetails, extra: book),
                    child: CustomBookImage(
                     
                      aspectRatio: 2.7 / 4,
                      imageUrl: book.volumeInfo.imageLinks?.thumbnail ?? AppImageAssets.bookImage,
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }
}
