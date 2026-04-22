import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lilac/Utils/Colors.dart';
import 'package:lilac/View/details_screen/details_screen.dart';
import 'package:lilac/controller/movie_list_controller.dart';
import 'package:lilac/widgets/app_text.dart';
import 'package:provider/provider.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<MovieListController>(context, listen: false,).getMovieList();
    });
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.bgBlue, AppColors.bgRed],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Consumer<MovieListController>(
          builder: (context, value, child) {
            if (value.isLoading && value.movieList.isEmpty) {
              return const Center(child: CircularProgressIndicator());
            }
            if (value.movieList.isEmpty) {
              return const Center(child: Text("No Movies Found"));
            }
            final movie = value.movieList[value.currentIndex];

            return SingleChildScrollView(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    children: [
                      Container(
                        height: 582,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.red,
                          image: DecorationImage(
                            image: NetworkImage(movie.poster ?? ""),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: TextFormField(
                          controller: value.searchController,
                          onChanged: (text) {
                            if (text.length > 2) {
                              value.searchMovies();
                            }
                          },
                          decoration: InputDecoration(
                            hintText: "Search movie",
                            hintStyle: TextStyle(color: AppColors.textColor),
              
                            prefixIcon: Icon(
                              Icons.search,
                              color: AppColors.white,
                            ),
              
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(62),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        child: Container(
                          height: 300,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                              colors: [
                                AppColors.bgRed,
                                AppColors.bgRed,
                                Colors.transparent,
                              ],
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 40,
                        left: 0,
                        right: 0,
                        child: SizedBox(
                          height: 140,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: value.movieList.length,
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            itemBuilder: (context, index) {
                              final movieItem = value.movieList[index];
                              return InkWell(onTap: () async {
                                await value.getMovieDetails(
                                  movieItem.imdbID ?? "",
                                );
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => DetailsScreen(),
                                  ),
                                );
                              },
                                child: Container(
                                  width: 100,
                                  margin: const EdgeInsets.symmetric(horizontal: 6),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    image: DecorationImage(
                                      image: NetworkImage(
                                        movieItem.poster ?? "",
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start,spacing: 10,
                      children: [
                        AppText(text: "Trending Movie Near You",color: AppColors.TrendingText,fontSize: 20,
                            fontWeight: FontWeight.w600,),
              
                        SizedBox(
                          height: 140,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: value.movieList.length,
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            itemBuilder: (context, index) {
                              final movieItem = value.movieList[index];
                              return Container(
                                width: 100,
                                margin: const EdgeInsets.symmetric(horizontal: 6),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  image: DecorationImage(
                                    image: NetworkImage(
                                      movieItem.poster ?? "",
                                    ),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        AppText(text: "Upcoming",color: AppColors.TrendingText,fontSize: 20,
                          fontWeight: FontWeight.w600,),

                        SizedBox(
                          height: 140,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: value.movieList.length,
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            itemBuilder: (context, index) {
                              final movieItem = value.movieList[index];
                              return Container(
                                width: 100,
                                margin: const EdgeInsets.symmetric(horizontal: 6),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  image: DecorationImage(
                                    image: NetworkImage(
                                      movieItem.poster ?? "",
                                    ),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
              
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
