import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lilac/Utils/Colors.dart';
import 'package:lilac/View/HomePage/HomePage.dart';
import 'package:lilac/controller/movie_list_controller.dart';
import 'package:lilac/widgets/app_text.dart';
import 'package:provider/provider.dart';

class ContinuePage2 extends StatelessWidget {
  const ContinuePage2({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<MovieListController>(context, listen: false,).getMovieList();
    });

    return Scaffold(
      body: Consumer<MovieListController>(
        builder: (context, value, child) {
          if (value.isLoading && value.movieList.isEmpty) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (value.movieList.isEmpty) {
            return const Center(
              child: Text("No Movies Found"),
            );
          }

          final movie = value.movieList[value.currentIndex];

          return SizedBox.expand(
            child: Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage(
                        movie.poster ?? "",
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    height: height * 0.50,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [
                          AppColors.linearGrey1,
                          AppColors.linearGreay2,
                        ],
                      ),
                    ),
                  ),
                ),

                Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: SizedBox(
                        width: double.infinity,
                        height: height * 0.048,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.whiteClr,
                          ),
                          onPressed: () {
                            value.nextMovie();
                            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Homepage(),
                            ),
                            );
                          },
                          child: AppText(
                            text: "Next",
                            color: AppColors.white,
                            fontSize: 11,
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: height * 0.10),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}