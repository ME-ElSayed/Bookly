import 'package:bookly/core/utils/generate_dummy_books.dart';
import 'package:bookly/features/home/presentation/managers/newestBooksCubit/newest_books_cubit.dart';
import 'package:bookly/features/home/presentation/views/widgets/book_list_view_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

class NewestBooksListView extends StatelessWidget {
  const NewestBooksListView({super.key});

 

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NewestBooksCubit, NewestBooksState>(
      builder: (context, state) {
        if (state is NewestBooksFailure) {
          return Center(child: Text(state.errorMessage));
        }

      
        bool isLoading = state is NewestBooksLoading;
        final books = state is NewestBooksCubitSuccess
            ? state.books
            : generateDummyBooks();

        return Skeletonizer(
          enabled: isLoading,
          effect: const ShimmerEffect(
            duration: Duration(milliseconds: 1200),
          ),
          child: ListView.builder(
            itemCount: books.length,
            itemBuilder: (context, index) {
              final book = books[index];

              return Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                child: BookListViewItem(book: book),
              );
            },
          ),
        );
      },
    );
  }
}