import 'package:book_store/core/widgets/custom_circular_indicator.dart';
import 'package:book_store/core/widgets/custom_failure_widget.dart';
import 'package:book_store/features/home/presentation/manager/newest_books_cubit/newest_books_cubit.dart';
import 'package:book_store/features/home/presentation/views/widgets/newest_books_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NewestBooksListView extends StatelessWidget {
  const NewestBooksListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NewestBooksCubit, NewestBooksState>(
        builder: (context, state) {
      if (state is NewestBooksSuccess) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30.0),
          child: ListView.builder(
            itemBuilder: (context, index) => NewestBooksItem(
              bookModel: state.books[index],
            ),
            physics: const NeverScrollableScrollPhysics(),
            itemCount: state.books.length,
            shrinkWrap: true,
          ),
        );
      } else if (state is NewestBooksFailure) {
        return CustomFailureWidget(message: state.errMessage);
      } else {
        return const CustomCircularIndicator();
      }
    });
  }
}
