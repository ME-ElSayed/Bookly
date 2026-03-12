import 'package:bloc/bloc.dart';
import 'package:bookly/features/home/data/models/book_model/book_model.dart';
import 'package:bookly/features/search/data/repo/search_repo.dart';
import 'package:equatable/equatable.dart';

part 'search_books_state.dart';

class SearchBooksCubit extends Cubit<SearchBooksState> {
  SearchBooksCubit(this.searchRepo) : super(SearchBooksInitial());
  final SearchRepo searchRepo;
  Future<void> searchBooks(String query) async {
    emit(SearchBooksLoading());
    var result = await searchRepo.search(query);
    result.fold(
      (failure) => emit(SearchBooksFailure(failure.errormessage)),
      (books) => emit(SearchBooksSuccess(books)),
    );
  }
}
