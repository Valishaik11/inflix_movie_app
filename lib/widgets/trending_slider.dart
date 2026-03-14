import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:movie_app/constants/constants.dart';
import 'package:movie_app/screens/details_screen.dart';


class TrendingSlider extends StatelessWidget {
   TrendingSlider({
    super.key,
     required this.snapshot,
  });
  final AsyncSnapshot snapshot;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: CarouselSlider.builder(
        itemCount: snapshot.data!.length,
        options: CarouselOptions(
          height: 300,             // image moving
          autoPlay: true,
          viewportFraction:0.55,
          enlargeCenterPage:  true,
          pageSnapping:  true,
          autoPlayCurve:  Curves.fastOutSlowIn,
          autoPlayAnimationDuration: const Duration(seconds: 1),
        ),
        itemBuilder: (context, itemIndex, pageViewIndex) {
          return GestureDetector(
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context)=>
               DetailsScreen(movie: snapshot.data[itemIndex],
               ),
              ),
              );
            },


            //for image
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: SizedBox(
                height: 300,
                width: 200,
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: Image.network(
                        '${Constants.imagePath}${snapshot.data![itemIndex].posterPath}',
                        fit: BoxFit.cover,
                      ),
                    ),



                    //play button
                    Positioned(
                      bottom: 15,
                      left: 15,
                      right: 15,
                      child: Container(
                        height: 40,

                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.6), // Classic Netflix-style red
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [

                            Icon(Icons.play_arrow, color: Colors.black),
                            SizedBox(width: 5),
                            Text(
                              'Play',
                              style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },

      ),
    );
  }
}
