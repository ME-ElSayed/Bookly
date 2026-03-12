import 'package:bookly/core/theme/styles.dart';
import 'package:bookly/features/home/presentation/views/widgets/similar_books_list_view.dart';
import 'package:flutter/material.dart';

class SimilarBooksSection extends StatelessWidget {
  const SimilarBooksSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'You can also like',
          style: Styles.textstyle14.copyWith(fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 20),
        SimilarBooksListview(),
      ],
    );
  }
}
