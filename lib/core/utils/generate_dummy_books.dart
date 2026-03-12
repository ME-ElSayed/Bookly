 import 'package:bookly/features/home/data/models/book_model/book_model.dart';

List<BookModel> generateDummyBooks([int count = 8]) {
    return List.generate(count, (_) => BookModel.fake());
  }