import 'package:book_store/features/home/presentation/views/widgets/app_bar_with_search.dart';
import 'package:book_store/features/home/presentation/views/widgets/newest_books_item_list.dart';
import 'package:book_store/features/home/presentation/views/widgets/features_books_list.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreenBody extends StatelessWidget {
  const HomeScreenBody({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const BouncingScrollPhysics(),
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 30.0),
              child: AppBarWithSearch(),
            ),
            const FeaturesBooksList(),
           const  SizedBox(height: 16,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30.0),
              child: Text(
                'Newest Books',
                style: GoogleFonts.montserrat(
                    fontSize: 18, fontWeight: FontWeight.w600),
              ),
            ),
            const NewestBooksListView(),
          ],
        ),
      ],
    );
  }
}
