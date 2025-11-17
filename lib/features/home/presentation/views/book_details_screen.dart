import 'package:book_store/features/home/data/models/book_model/book_model.dart';
import 'package:book_store/features/home/presentation/manager/book_details_cubit/book_details_cubit.dart';
import 'package:book_store/features/home/presentation/views/widgets/book_details_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BookDetailsScreen extends StatefulWidget {
  const BookDetailsScreen({super.key,required this.bookModel});
  final BookModel bookModel;

  @override
  State<BookDetailsScreen> createState() => _BookDetailsScreenState();
  

}

class _BookDetailsScreenState extends State<BookDetailsScreen> {

  @override
  void initState() {
    super.initState();
    BlocProvider.of<BookDetailsCubit>(context).fetchBookDetails(category:widget.bookModel.volumeInfo.categories![0] );
  }
  
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: SafeArea(child: BookDetailsViewBody(bookModel: widget.bookModel,)),
    );
  }
}
