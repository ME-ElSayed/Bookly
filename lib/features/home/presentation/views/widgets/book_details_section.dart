import 'package:bookly/core/theme/styles.dart';
import 'package:bookly/core/utils/app_image_assets.dart';
import 'package:bookly/features/home/data/models/book_model/book_model.dart';
import 'package:bookly/features/home/presentation/views/widgets/book_rating.dart';
import 'package:bookly/features/home/presentation/views/widgets/custom_book_actions.dart';
import 'package:bookly/features/home/presentation/views/widgets/custom_book_image.dart';
import 'package:flutter/material.dart';

class BookDetailsSection extends StatelessWidget {
  final BookModel bookModel;
  const BookDetailsSection({super.key, required this.bookModel});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.sizeOf(context).width;
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: width * .2),

          child: CustomBookImage(
            aspectRatio: 2.7 / 4,
            imageUrl:
                bookModel.volumeInfo.imageLinks?.thumbnail ??
                AppImageAssets.bookImage,
          ),
        ),
        SizedBox(height: 34),
        Text(
          bookModel.volumeInfo.title ?? "No Title",
          style: Styles.textstyle30,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 6),
        Opacity(
          opacity: .7,
          child: Text(
            bookModel.volumeInfo.authors?.first ?? "Unknown Author",
            textAlign: TextAlign.center,
            style: Styles.textstyle18.copyWith(
              fontStyle: FontStyle.italic,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        SizedBox(height: 18),
        BookRating(
          rating: bookModel.volumeInfo.maturityRating ?? "4.5",
          ratingCount: bookModel.volumeInfo.pageCount ?? 0,
          mainAxisAlignment: MainAxisAlignment.center,
        ),
        SizedBox(height: 37),
         CustomBookActions(bookModel: bookModel,),
      ],
    );
  }
}
