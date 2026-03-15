import 'package:flutter/material.dart';
import 'package:movie_app/bloc/favorites_event.dart';
import 'package:movie_app/bloc/favorites_state.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/bloc/favorites_bloc.dart';
import 'package:movie_app/constants/constants.dart';
import 'package:movie_app/screens/details_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Favorites"), centerTitle: true),
      body: BlocBuilder<FavoritesBloc, FavoritesState>(
        builder: (context, state) {
          if (state.favorites.isEmpty) {
            return const Center(child: Text("No favorites added yet!"));
          }
          return ListView.builder(
            itemCount: state.favorites.length,
            itemBuilder: (context, index) {
              final movie = state.favorites[index];
              return ListTile(
                leading: Image.network('${Constants.imagePath}${movie.posterPath}'),
                title: Text(movie.title),
                subtitle: Text(movie.releaseDate),
                onTap: () => Navigator.push(context, MaterialPageRoute(
                    builder: (context) => DetailsScreen(movie: movie)
                )),
              );
            },
          );
        },
      ),
    );
  }
}