part of 'featured_books_cubit.dart';

abstract class FeaturedBooksState extends Equatable {
  const FeaturedBooksState();

  @override
  List<Object> get props => [];
}

 class FeaturedBooksInitial extends FeaturedBooksState {}
  class FeaturedBooksLoading extends FeaturedBooksState {}
 class FeaturedBooksFailure extends FeaturedBooksState {
final String errMessage;

  const FeaturedBooksFailure({required this.errMessage});


 }
 class FeaturedBooksSuccuss extends FeaturedBooksState {
  final List<BookModel>books;

 const FeaturedBooksSuccuss({required this.books});
 }

