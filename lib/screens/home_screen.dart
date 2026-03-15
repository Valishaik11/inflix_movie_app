import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/bloc/movie_bloc.dart';
import 'package:movie_app/bloc/movie_events.dart';
import 'package:movie_app/bloc/movie_state.dart';
import 'package:movie_app/screens/home_screen.dart';
import 'package:movie_app/widgets/trending_slider.dart';
import 'package:movie_app/widgets/top_rated.dart';
import 'package:movie_app/widgets/popular_slider.dart';
import 'package:movie_app/screens/search_screen.dart';
import 'package:movie_app/screens/favoriates_screen.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    HomeContent(),
    const SearchScreen(),
    const FavoritesScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Image.asset(
          'assets/Inflix11_logo.png',
          fit: BoxFit.cover,
          height: 90,
          filterQuality: FilterQuality.high,
        ),

        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.person_rounded, size: 24),
          )
        ],
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        selectedItemColor: Colors.red,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Fav'),
        ],
      ),
    );
  }
}

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: BlocBuilder<MovieBloc, MovieState>(
          builder: (context, state) {
            if (state is MovieLoading) {
              return const SizedBox(
                height: 500,
                child: Center(child: CircularProgressIndicator(color: Colors.red)),
              );
            }

            else if (state is MovieError) {
              return Center(
                child: Column(
                  children: [
                    const Icon(Icons.error_outline, color: Colors.red, size: 40),
                    const SizedBox(height: 10),
                    Text(state.message, textAlign: TextAlign.center),
                    TextButton(
                      onPressed: () => context.read<MovieBloc>().add(FetchHomeMovies()),
                      child: const Text("Retry Connection", style: TextStyle(color: Colors.red)),
                    )
                  ],
                ),
              );
            }

            else if (state is MovieLoaded) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Trending Movies', style: GoogleFonts.aBeeZee(fontSize: 25)),
                  const SizedBox(height: 32),

                  TrendingSlider(movies: state.trending),

                  const SizedBox(height: 32),
                  Text('Top Rated Movies', style: GoogleFonts.aBeeZee(fontSize: 25)),
                  const SizedBox(height: 20),
                  TopRated(movies: state.topRated),

                  const SizedBox(height: 32),
                  Text('Popular Movies', style: GoogleFonts.aBeeZee(fontSize: 25)),
                  const SizedBox(height: 20),
                  PopularSlider(movies: state.upcoming),
                ],
              );
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }
}