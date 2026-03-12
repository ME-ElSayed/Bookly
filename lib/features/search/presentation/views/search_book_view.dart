import 'package:bookly/features/search/presentation/views/widgets/search_book_body_view.dart';
import 'package:flutter/material.dart';

class SearchBookView extends StatelessWidget {
  const SearchBookView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: const SearchBookBodyView(),
    );
  }
}

