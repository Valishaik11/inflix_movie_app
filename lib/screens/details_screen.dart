import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movie_app/colors.dart';
import 'package:movie_app/constants/constants.dart';
import 'package:movie_app/models/movie.dart';
// Import your BLoC files
import 'package:movie_app/bloc/favorites_bloc.dart';
import 'package:movie_app/bloc/favorites_event.dart';
import 'package:movie_app/bloc/favorites_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';      // <--- Fixes 'BlocBuilder'
import 'package:movie_app/bloc/favorites_bloc.dart';   // <--- Fixes 'FavoritesBloc'
import 'package:movie_app/bloc/favorites_state.dart';  // <--- Fixes 'FavoritesState'
import 'package:movie_app/bloc/favorites_event.dart';  // <--- Fixes 'ToggleFavorite'

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({
    super.key,
    required this.movie,
  });
  final Movie movie;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar.large(
            leading: Container(
              height: 70,
              width: 70,
              margin: const EdgeInsets.only(top: 16, left: 16),
              decoration: BoxDecoration(
                color: Colours.scaffoldBgColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.arrow_back_rounded),
              ),
            ),
            actions: [

              BlocBuilder<FavoritesBloc, FavoritesState>(
                builder: (context, state) {

                  final isFav = state.favorites.any((m) => m.title == movie.title);

                  return Container(
                    margin: const EdgeInsets.only(top: 16, right: 16),
                    decoration: BoxDecoration(
                      color: Colours.scaffoldBgColor,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: IconButton(
                      onPressed: () {
                        context.read<FavoritesBloc>().add(ToggleFavorite(movie));
                      },
                      icon: Icon(
                        isFav ? Icons.favorite_rounded : Icons.favorite,
                        color: isFav ? Colors.red : Colors.cyanAccent,
                      ),
                      iconSize: 32,
                    ),
                  );
                },
              ),
              // --- BLoC Integration Ends Here ---
            ],
            backgroundColor: Colors.black,
            expandedHeight: 500,
            pinned: true,
            floating: true,
            flexibleSpace: FlexibleSpaceBar(
              background: ClipRRect(
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
                child: Image.network(
                  '${Constants.imagePath}${movie.posterPath}',
                  filterQuality: FilterQuality.high,
                  fit: BoxFit.fill,
                  // Error builder in case the image fails to load
                  errorBuilder: (context, error, stackTrace) => const Center(
                    child: Icon(Icons.broken_image, size: 50),
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionTitle('Overview'),
                  const SizedBox(height: 10),
                  Text(
                    movie.overview,
                    style: GoogleFonts.roboto(
                      fontSize: 18,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 25),
                  _buildSectionTitle('Release Date'),
                  const SizedBox(height: 10),
                  Text(
                    movie.releaseDate,
                    style: GoogleFonts.roboto(
                      fontSize: 18,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 25),
                  _buildSectionTitle('Rating'),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 28),
                      const SizedBox(width: 5),
                      Text(
                        '${movie.voteAverage.toStringAsFixed(1)}/10',
                        style: GoogleFonts.roboto(
                          fontSize: 18,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Helper method to keep UI code clean
  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: GoogleFonts.openSans(
        fontSize: 26,
        fontWeight: FontWeight.w800,
      ),
    );
  }
}