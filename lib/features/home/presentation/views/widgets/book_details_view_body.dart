import 'package:book_store/core/utils/styles.dart';
import 'package:book_store/core/widgets/custom_book_image.dart';
import 'package:book_store/core/widgets/custom_circular_indicator.dart';
import 'package:book_store/core/widgets/custom_failure_widget.dart';
import 'package:book_store/features/home/data/models/book_model/book_model.dart';
import 'package:book_store/features/home/presentation/manager/book_details_cubit/book_details_cubit.dart';
import 'package:book_store/features/home/presentation/views/widgets/book_ratting.dart';
import 'package:book_store/features/home/presentation/views/widgets/feature_book_item.dart';
import 'package:book_store/features/home/presentation/views/widgets/app_bar_with_cart.dart';
import 'package:flutter/material.dart';
import 'package:book_store/features/home/presentation/views/widgets/book_action.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BookDetailsViewBody extends StatelessWidget {
  const BookDetailsViewBody({super.key,required this.bookModel});
    final BookModel bookModel;


  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
        
        
          return Column(
        children: [
          const AppBarWithCart(),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.23),
            child:  FeatureBookItem(imageUrl: bookModel.volumeInfo.imageLinks?.thumbnail??"",),
          ),
           Text(
           bookModel.volumeInfo.title??"No Title",
            style: Styles.textstyle30,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(
            height: 6,
          ),
          Opacity(
            opacity: 0.7,
            child: Text(bookModel.volumeInfo.authors?.first??"Book without authors",
                style: Styles.textstyle18.copyWith(
                  fontStyle: FontStyle.italic,
                  fontWeight: FontWeight.w500,
                ),textAlign: TextAlign.center,),
          ),
          const SizedBox(
            height: 18,
          ),
          const BookRatting(
            mainAxisAlignment: MainAxisAlignment.center,
          ),
          const SizedBox(
            height: 37,
          ),
           Padding(
            padding:const EdgeInsets.symmetric(horizontal: 26),
            child: BookAction(bookModel:bookModel ,),
          ),
          const SizedBox(
            height: 33,
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 26, vertical: 17),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "You can also like",
                style: Styles.textstyle14,
              ),
            ),
          ),
          const BookDetailsList()
        ],
      );
        
         
   
  }
}

class BookDetailsList extends StatelessWidget {
  const BookDetailsList({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BookDetailsCubit, BookDetailsState>(
      builder: (context, state) {
        if(state is BookDetailsSuccess){
          return SizedBox(
          height: MediaQuery.of(context).size.width * 0.34,
          child: ListView.builder(
            itemBuilder: (context, index) => Padding(
              padding: const EdgeInsets.only(right: 10.0),
              child: AspectRatio(
                aspectRatio: 2.7 / 4,
                child: CustomBookImage(imageUrl: state.books[index].volumeInfo.imageLinks?.thumbnail??'')
              ),
            ),
            itemCount: state.books.length,
            scrollDirection: Axis.horizontal,
          ));
        }else if(state is BookDetailsFailure){
          return CustomFailureWidget(message: state.errMessage);
        }else{
          return const CustomCircularIndicator() ;
        }
        
      },
      
    );
  
  }}
