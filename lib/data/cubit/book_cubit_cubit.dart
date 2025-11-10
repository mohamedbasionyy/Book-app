import 'package:bloc/bloc.dart';

import 'package:equatable/equatable.dart';
import 'package:mazra3a/data/cubit/book_cubit_state.dart';
import 'package:mazra3a/data/repo/book_repo.dart';

// part 'book_state.dart';

class BookCubit extends Cubit<BookState> {
  final BookRepo bookRepo;

  BookCubit(this.bookRepo) : super(BookInitial());

  Future<void> getBooks(String query) async {
    emit(BookLoading());
    try {
      final books = await bookRepo.fetchBooks(query);
      emit(BookSuccess(books));
    } catch (e) {
      emit(BookFailure(e.toString()));
    }
  }
}
