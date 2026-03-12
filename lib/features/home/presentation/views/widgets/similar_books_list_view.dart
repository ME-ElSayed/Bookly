import 'package:bookly/core/utils/app_image_assets.dart';
import 'package:bookly/core/utils/generate_dummy_books.dart';
import 'package:bookly/features/home/presentation/managers/similarBooksCubit/similar_books_cubit.dart';
import 'package:bookly/features/home/presentation/views/widgets/custom_book_image.dart';
import 'package:bookly/shared/custom_error_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

class SimilarBooksListview extends StatelessWidget {
  const SimilarBooksListview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SimilarBooksCubit, SimilarBooksState>(
      builder: (context, state) {
          if (state is SimilarBooksFailure) {
            return CustomeErrorBody(errorMessage: state.errorMessage);
          }

        final books = state is SimilarBooksSuccess
            ? state.books
            : generateDummyBooks();
          
          return SizedBox(
            height: MediaQuery.of(context).size.height * .21,
            child: Skeletonizer(
              enabled: state is SimilarBooksLoading,
              effect: const ShimmerEffect(duration: Duration(milliseconds: 1200)),
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 10,
                itemBuilder: (context, index) {
                  final book = books[index];
                  return Padding(
                    padding: const EdgeInsets.only(right: 15.0),
                    child: CustomBookImage(
                      aspectRatio: 2.7 / 4,
                      imageUrl:
                          book.volumeInfo.imageLinks?.thumbnail ??
                          AppImageAssets.bookImage,
                    ),
                  );
                },
              ),
            ),
          );
        }
      
    );
  }
}
