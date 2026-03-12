import 'package:bookly/core/utils/generate_dummy_books.dart';
import 'package:bookly/features/home/presentation/views/widgets/book_list_view_item.dart';
import 'package:bookly/features/search/presentation/manager/searchBooksCubit/search_books_cubit.dart';
import 'package:bookly/features/search/presentation/views/widgets/no_books_body.dart';
import 'package:bookly/shared/custom_error_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

class SearchResultListView extends StatelessWidget {
  const SearchResultListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SearchBooksCubit, SearchBooksState>(
      builder: (context, state) {
        if (state is SearchBooksInitial) {
          return NoBooksBody();
        } else if (state is SearchBooksFailure) {
          return CustomeErrorBody(errorMessage: state.errorMessage);
        }
        bool isLoading = state is SearchBooksLoading;
        final books = state is SearchBooksSuccess
            ? state.books
            : generateDummyBooks();
        return Skeletonizer(
           enabled:isLoading ,
            effect: const ShimmerEffect(duration: Duration(milliseconds: 1200)),
          child: ListView.builder(
            padding: EdgeInsets.zero,
            itemCount: 10,
            itemBuilder: (BuildContext context, int index) => Padding(
              padding: EdgeInsets.only(bottom: 20),
              child: 
             BookListViewItem(book:books[index] ),
            ),
          ),
        );
      },
    );
  }
}
