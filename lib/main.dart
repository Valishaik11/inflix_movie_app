import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/bloc/movie_bloc.dart';
import 'package:movie_app/bloc/movie_events.dart';
import 'package:movie_app/bloc/movie_state.dart';
import 'package:movie_app/screens/home_screen.dart';
import 'package:movie_app/bloc/favorites_bloc.dart';
import 'package:movie_app/bloc/favorites_event.dart'; // Nee folder path batti ivvu

// Note: If you don't have FavoritesBloc yet,
// remove it from the providers list below.

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // Provide MovieBloc and immediately trigger the Fetch event
        BlocProvider<MovieBloc>(
          create: (context) => MovieBloc()..add(FetchHomeMovies()),
        ),
        BlocProvider<FavoritesBloc>(
        create: (context) => FavoritesBloc()..add(LoadFavorites()),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Inflix',
        theme: ThemeData.dark().copyWith(
          scaffoldBackgroundColor: Colors.black,
          useMaterial3: true,
        ),
        home: const HomeScreen(),
      ),
    );
  }
}