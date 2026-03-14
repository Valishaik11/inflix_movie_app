import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movie_app/api/api.dart';
import 'package:movie_app/widgets/top_rated.dart';
import 'package:movie_app/widgets/trending_slider.dart';
import 'package:movie_app/widgets/popular_slider.dart';
import 'package:movie_app/models/movie.dart';
import 'package:movie_app/screens/favoriates_screen.dart';
import 'package:movie_app/screens/search_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;


  final List<Widget> _pages = [
    const HomeContent(),
    const SearchScreen(),
    const FavoritesScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(),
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

class HomeContent extends StatefulWidget {
  const HomeContent({super.key});

  @override
  State<HomeContent> createState() => _HomeContentState();
}

class _HomeContentState extends State<HomeContent> {
  late Future<List<Movie>> trendingMovies;
  late Future<List<Movie>> topRatedMovies;
  late Future<List<Movie>> upComingMovies;

  @override
  void initState() {
    super.initState();
    trendingMovies = Api().getTrendingMovies();
    topRatedMovies = Api().getTopRatedMovies();
    upComingMovies = Api().getupComingMovies();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Trending Movies', style: GoogleFonts.aBeeZee(fontSize: 25)),
            const SizedBox(height: 32),
            FutureBuilder(
              future: trendingMovies,
              builder: (context, snapshot) {
                if (snapshot.hasData) return TrendingSlider(snapshot: snapshot);
                return const Center(child: CircularProgressIndicator());
              },
            ),
            const SizedBox(height: 32),
            Text('Top Rated Movies', style: GoogleFonts.aBeeZee(fontSize: 25)),
            const SizedBox(height: 20),
            FutureBuilder(
              future: topRatedMovies,
              builder: (context, snapshot) {
                if (snapshot.hasData) return TopRated(snapshot: snapshot);
                return const Center(child: CircularProgressIndicator());
              },
            ),
            const SizedBox(height: 32),
            Text('Popular Movies', style: GoogleFonts.aBeeZee(fontSize: 25)),
            const SizedBox(height: 20),
            FutureBuilder(
              future: upComingMovies,
              builder: (context, snapshot) {
                if (snapshot.hasData) return PopularSlider(snapshot: snapshot);
                return const Center(child: CircularProgressIndicator());
              },
            ),
            ]
        ),
      ),
    );
  }
}
