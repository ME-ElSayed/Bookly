import 'package:bookly/core/constants/constant.dart';
import 'package:bookly/core/routing/app_routes_names.dart';
import 'package:bookly/core/theme/styles.dart';
import 'package:bookly/core/utils/app_image_assets.dart';
import 'package:bookly/features/home/data/models/book_model/book_model.dart';
import 'package:bookly/features/home/presentation/views/widgets/book_rating.dart';
import 'package:bookly/features/home/presentation/views/widgets/custom_book_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class BookListViewItem extends StatelessWidget {
  final BookModel book;
  const BookListViewItem({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        GoRouter.of(context).push(AppRoutesNames.bookDetails, extra: book);
      },
      child: Row(
        children: [
          SizedBox(
            height: 150,
            child: CustomBookImage(

              imageUrl:
                  book.volumeInfo.imageLinks?.thumbnail ??
                  AppImageAssets.bookImage,
              aspectRatio: 3 / 4,
            ),
          ),
          SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width * .5,
                  child: Text(
                    book.volumeInfo.title ?? "No Title",
                    style: Styles.textstyle20.copyWith(
                      fontFamily: kfontfamily1,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  book.volumeInfo.authors?.first ?? "No Author",
                  style: Styles.textstyle14,
                ),
                const SizedBox(height: 3),

                Row(
                  children: [
                    Text("Free", style: Styles.textstyle16),
                    const Spacer(),
                    Flexible(
                      child: BookRating(
                        rating:
                            book.volumeInfo.maturityRating?.toString() ?? "0.0",
                        ratingCount: book.volumeInfo.pageCount ?? 0,
                        mainAxisAlignment: MainAxisAlignment.end,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
