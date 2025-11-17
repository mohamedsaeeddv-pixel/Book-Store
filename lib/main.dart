import 'package:book_store/core/utils/app_router.dart';
import 'package:book_store/core/utils/app_themes.dart';
import 'package:book_store/core/utils/service_locator.dart';
import 'package:book_store/core/utils/themes/theme_cubit.dart';
import 'package:book_store/features/home/data/repos/home_repo_implement.dart';
import 'package:book_store/features/home/presentation/manager/featured_books_cubit/featured_books_cubit.dart';
import 'package:book_store/features/home/presentation/manager/newest_books_cubit/newest_books_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const BookStore());
  setUpServiceLocator();
}

class BookStore extends StatelessWidget {
  const BookStore({super.key});

  @override
  Widget build(BuildContext context) {
    

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => FeaturedBooksCubit(
         getIt.get<HomeRepoImplement>())..fetchFeaturedBooks(),
          ),
       
        BlocProvider(
          create: (context) => NewestBooksCubit(
            getIt.get<HomeRepoImplement>())..fetchNewestBooks(),
          ),
           BlocProvider(
          create: (context) => ThemeCubit(),
        ),
      ],
      child: BlocBuilder<ThemeCubit, ThemeMode>(

          builder: (context, themeMode) {
          return MaterialApp.router(
            routerConfig: AppRouter.router,
            debugShowCheckedModeBanner: false,
            theme: Themes.lightTheme,
            darkTheme: Themes.darkTheme,
            themeMode: themeMode,
          );
        },
      ),
    );
  }
}
