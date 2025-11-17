import 'package:book_store/core/utils/app_router.dart';
import 'package:book_store/core/utils/assets.dart';
import 'package:book_store/core/utils/themes/theme_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class AppBarWithSearch extends StatelessWidget {
  const AppBarWithSearch({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 32.0, top: 50, bottom: 40),
      child: Row(
        children: [
          Image.asset(
            Theme.of(context).brightness == Brightness.dark?AssetsData.logoLight:AssetsData.logoBlack,
            height: 22,
          ),
          const Spacer(),
          GestureDetector(
            child: SvgPicture.asset(
              AssetsData.searchIcon,
              color: Theme.of(context).brightness == Brightness.dark
                  ? Colors.white
                  : Colors.black,
              height: 26,
            ),
            onTap: () {
              GoRouter.of(context).push(AppRouter.kSearchScreen);
            },
          ),
          const SizedBox(
            width: 5,
          ),
          IconButton(
            icon: const Icon(Icons.brightness_6),
            onPressed: () {
              context.read<ThemeCubit>().toggleTheme();
            },
          )
        ],
      ),
    );
  }
}
