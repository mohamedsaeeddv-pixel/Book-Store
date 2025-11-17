// import 'package:book_store/features/home/presentation/views/widgets/newest_books_item.dart';
import 'package:flutter/material.dart';

class SearchListView extends StatelessWidget {
  const SearchListView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30.0),
      child: ListView.builder(
        itemBuilder: (context, index) => const Text("data"),
        // const NewestBooksItem(),
        itemCount: 10,
        shrinkWrap: true,
      ),
    );
  }
}
