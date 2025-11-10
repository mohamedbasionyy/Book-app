import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mazra3a/data/cubit/book_cubit_cubit.dart';
import 'package:mazra3a/data/repo/book_repo.dart';
import 'package:mazra3a/screens/book_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider(
      create: (_) => BookRepo(),
      child: BlocProvider(
        create: (context) => BookCubit(context.read<BookRepo>()),
        child: MaterialApp(
          title: 'Book Finder',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          ),
          home: const BookHomePage(),
        ),
      ),
    );
  }
}
