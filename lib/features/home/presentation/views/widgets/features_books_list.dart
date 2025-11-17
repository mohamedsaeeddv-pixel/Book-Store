import 'package:book_store/core/utils/app_router.dart';
import 'package:book_store/core/widgets/custom_circular_indicator.dart';
import 'package:book_store/core/widgets/custom_failure_widget.dart';
import 'package:book_store/features/home/presentation/manager/featured_books_cubit/featured_books_cubit.dart';
import 'package:book_store/features/home/presentation/views/widgets/feature_book_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class FeaturesBooksList extends StatelessWidget {
  const FeaturesBooksList({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FeaturedBooksCubit,FeaturedBooksState>(
      builder: (context, state) {
        if(state is FeaturedBooksSuccuss){
          return
           SizedBox(
        height: MediaQuery.of(context).size.height * .3,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: state.books.length,
          physics: const BouncingScrollPhysics(),
          itemBuilder: (context, index) => Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: FeatureBookItem(
              imageUrl: state.books[index].volumeInfo.imageLinks?.thumbnail??'',
              playIcon: Padding(
                padding: const EdgeInsets.all(8.0),
                child: GestureDetector(
      onTap: () => GoRouter.of(context).push(AppRouter.kBookDetailsRoute,extra: state.books[index]),
                  child: Align(
                      alignment: AlignmentDirectional.bottomEnd,
                      child: SvgPicture.asset(
                        'assets/images/Play.svg',
                        fit: BoxFit.none,
                        colorFilter:  const ColorFilter.mode( Color.fromARGB(255, 4, 46, 83), BlendMode.srcIn),
                        
                      )),
                ),
              ),
            ),
          ),
        ),
      );
        } else if(state is FeaturedBooksFailure){
          return CustomFailureWidget(message: state.errMessage);
        }else{
          return const CustomCircularIndicator();
        }
      }
      
    );
  }
}
