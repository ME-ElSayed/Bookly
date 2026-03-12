import 'package:bookly/core/theme/styles.dart';
import 'package:bookly/features/search/presentation/manager/searchBooksCubit/search_books_cubit.dart';
import 'package:bookly/features/search/presentation/views/widgets/custom_text_field.dart';
import 'package:bookly/features/search/presentation/views/widgets/search_result_list_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchBookBodyView extends StatelessWidget {
  const SearchBookBodyView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomTextfield(
              onSumbit: (String value) {
                if (value.isEmpty) {
                  return;
                } else {
                  BlocProvider.of<SearchBooksCubit>(context).searchBooks(value);
                }
              },
            ),
            const SizedBox(height: 20),
            Text('Search Results', style: Styles.textstyle18),
            const SizedBox(height: 20),
            const Expanded(child: SearchResultListView()),
          ],
        ),
      ),
    );
  }
}
