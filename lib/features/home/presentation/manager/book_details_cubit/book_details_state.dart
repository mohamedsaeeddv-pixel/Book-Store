part of 'book_details_cubit.dart';

abstract class BookDetailsState extends Equatable {
  const BookDetailsState();

  @override
  List<Object> get props => [];
}

 class BookDetailsInitial extends BookDetailsState {}
 class BookDetailsLoading extends BookDetailsState {}
 class BookDetailsSuccess extends BookDetailsState {
    final List<BookModel>books;

  const BookDetailsSuccess({required this.books});

 }
 class BookDetailsFailure extends BookDetailsState {
  final String errMessage;

 const BookDetailsFailure({required this.errMessage});

 }
