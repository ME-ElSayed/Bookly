import 'package:bookly/core/routing/app_routes_names.dart';
import 'package:bookly/core/utils/service_locator.dart';
import 'package:bookly/features/home/data/models/book_model/book_model.dart';
import 'package:bookly/features/home/data/repo/home_repo.dart';
import 'package:bookly/features/home/presentation/managers/similarBooksCubit/similar_books_cubit.dart';
import 'package:bookly/features/home/presentation/views/book_details_view.dart';
import 'package:bookly/features/home/presentation/views/home_view.dart';
import 'package:bookly/features/search/data/repo/search_repo.dart';
import 'package:bookly/features/search/presentation/manager/searchBooksCubit/search_books_cubit.dart';
import 'package:bookly/features/search/presentation/views/search_book_view.dart';
import 'package:bookly/features/splash/presentation/views/splash_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

final router = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (context, state) => SplashView()),
    GoRoute(path: AppRoutesNames.home, builder: (context, state) => HomeView()),

    GoRoute(
      path: AppRoutesNames.bookDetails,
      builder: (context, state) => BlocProvider(
        create: (context) => SimilarBooksCubit(getIt.get<HomeRepo>()),
        child: BookDetailsView(bookModel: state.extra as BookModel),
      ),
    ),
    GoRoute(
      path: AppRoutesNames.searchBook,
      builder: (context, state) => BlocProvider(
        create: (context) => SearchBooksCubit(getIt.get<SearchRepo>()),
        child: SearchBookView(),
      ),
    ),
  ],
);
