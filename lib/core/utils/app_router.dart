import 'package:book_store/core/utils/service_locator.dart';
import 'package:book_store/features/home/data/models/book_model/book_model.dart';
import 'package:book_store/features/home/data/repos/home_repo_implement.dart';
import 'package:book_store/features/home/presentation/manager/book_details_cubit/book_details_cubit.dart';
import 'package:book_store/features/home/presentation/views/book_details_screen.dart';
import 'package:book_store/features/home/presentation/views/home_screen.dart';
import 'package:book_store/features/search/presentation/views/search_screen.dart';
import 'package:book_store/features/spalsh/presentation/views/splash_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

abstract class AppRouter {
  static const kHomeRoute = "/homeScreen";
  static const kBookDetailsRoute = "/bookDetails";
  static const kSearchScreen = "/searchScreen";

  static final router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: kHomeRoute,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: kBookDetailsRoute,
        builder: (context, state) => BlocProvider(
          create: (context) => BookDetailsCubit(
            getIt.get<HomeRepoImplement>(),),
          child:  BookDetailsScreen(
            bookModel: state.extra as BookModel,
          ),
        ),
      ),
      GoRoute(
        path: kSearchScreen,
        builder: (context, state) => const SearchScreen(),
      ),
    ],
  );
}
