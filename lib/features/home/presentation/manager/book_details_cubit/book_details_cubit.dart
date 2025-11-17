import 'package:bloc/bloc.dart';
import 'package:book_store/features/home/data/models/book_model/book_model.dart';
import 'package:book_store/features/home/data/repos/home_repo.dart';
import 'package:equatable/equatable.dart';

part 'book_details_state.dart';

class BookDetailsCubit extends Cubit<BookDetailsState> {
  BookDetailsCubit(this.homeRepo) : super(BookDetailsInitial());
  final HomeRepo homeRepo;

  Future<void> fetchBookDetails({required String category}) async {
    emit(BookDetailsLoading());
    var result = await homeRepo.fetchBookDetaills(category: category);
    result.fold((failure) {
      emit(
        BookDetailsFailure(errMessage: failure.message),
      );
    }, (books) {
      emit(
        BookDetailsSuccess(books: books),
      );
    });
  }
}
