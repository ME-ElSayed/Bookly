import 'package:bookly/features/home/data/models/book_model/book_model.dart';
import 'package:bookly/features/home/presentation/managers/similarBooksCubit/similar_books_cubit.dart';
import 'package:bookly/features/home/presentation/views/widgets/book_details_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BookDetailsView extends StatefulWidget {
  final BookModel bookModel;
  const BookDetailsView({super.key, required this.bookModel});

  @override
  State<BookDetailsView> createState() => _BookDetailsViewState();
}

class _BookDetailsViewState extends State<BookDetailsView> {
  @override
  void initState() {
    BlocProvider.of<SimilarBooksCubit>(context).getSimilarBooks(
      category: widget.bookModel.volumeInfo.categories?[0] ?? 'Programming',
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        leading: Padding(
          padding: const EdgeInsets.only(left: 20),
          child: IconButton(
            padding: EdgeInsets.zero,
            splashRadius: 24,
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(Icons.close, size: 35),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: IconButton(
              padding: EdgeInsets.zero,
              splashRadius: 24,
              onPressed: () {},
              icon: const Icon(Icons.shopping_cart_outlined, size: 35),
            ),
          ),
        ],
      ),
      body: BookDetailsBody(bookModel: widget.bookModel),
    );
  }
}
