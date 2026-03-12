import 'package:bookly/core/functions/launch_custom_url.dart';
import 'package:bookly/core/theme/app_colors.dart';
import 'package:bookly/features/home/data/models/book_model/book_model.dart';
import 'package:bookly/shared/custom_button.dart';
import 'package:flutter/material.dart';

class CustomBookActions extends StatelessWidget {
  final BookModel bookModel;
  const CustomBookActions({super.key, required this.bookModel});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: CustomButton(
            onPressed: () async {
              await launchCustomUrl(
                bookModel.accessInfo?.webReaderLink ?? '',
                context,
              );
            },
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16),
              bottomLeft: Radius.circular(16),
            ),
            height: 60,
            backgroundcolor: AppColors.white,
            textcolor: Colors.black,
            text: "Google Play",
          ),
        ),
        Expanded(
          child: CustomButton(
            onPressed: () async {
              await launchCustomUrl(bookModel.volumeInfo.previewLink!, context);
            },
            height: 60,
            borderRadius: BorderRadius.only(
              topRight: Radius.circular(16),
              bottomRight: Radius.circular(16),
            ),
            backgroundcolor: AppColors.orange,
            textcolor: Colors.white,
            text: "Free overview",
          ),
        ),
      ],
    );
  }
}
