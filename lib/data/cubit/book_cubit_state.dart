import 'package:equatable/equatable.dart';
import 'package:mazra3a/data/models/bookModel.dart';

//part of 'book_cubit.dart';
sealed class BookState extends Equatable {
  const BookState();

  @override
  List<Object> get props => [];
}

final class BookInitial extends BookState {}

final class BookLoading extends BookState {}

final class BookFailure extends BookState {
  final String error;
  const BookFailure(this.error);
  @override
  List<Object> get props => [error];
}

final class BookSuccess extends BookState {
  final List<BookModel> books;
  const BookSuccess(this.books);

  @override
  List<Object> get props => [books];
}
