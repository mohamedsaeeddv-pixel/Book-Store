import 'package:book_store/core/utils/styles.dart';
import 'package:book_store/features/search/presentation/views/widgets/search_bar.dart';
import 'package:book_store/features/search/presentation/views/widgets/search_list_view.dart';
import 'package:flutter/material.dart';

class SearchScreenBody extends StatelessWidget {
  const SearchScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 26.0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: CustomSearchBar()),
          Text(
            "Search Result",
            style: Styles.textstyle18,
          ),
          SizedBox(
            height: 16,
          ),
          Expanded(
            child: SearchListView(),
          )
        ],
      ),
    );
  }
}
