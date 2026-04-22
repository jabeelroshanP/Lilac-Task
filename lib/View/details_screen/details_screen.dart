import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lilac/Utils/Colors.dart';
import 'package:lilac/View/TicketScreen/Ticket_screen.dart';
import 'package:lilac/controller/movie_list_controller.dart';
import 'package:provider/provider.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {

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

          final movie = value.movieDetails;

          if (value.isLoading || movie == null) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Image.network(
                  movie.poster ?? "",
                  width: double.infinity,
                  height: 300,
                  fit: BoxFit.cover,
                ),

                const SizedBox(height: 12),
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Text(
                    movie.title ?? "",
                    style: const TextStyle(
                      fontSize: 22,
                      color: AppColors.TrendingText,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8),
                  child: Container(
                    color: AppColors.linearGreay2,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Text(
                        movie.genre ?? "",
                        style: TextStyle(color: AppColors.whiteClr),

                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Text(
                    movie.plot ?? "",
                    style: TextStyle(color: AppColors.whiteClr),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Container(
                    color: AppColors.black,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        "Cast: ${movie.actors}",
                        style: TextStyle(color: AppColors.white),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Text(
                    "IMDb: ${movie.imdbRating}",
                  ),
                ),
              ],
            ),
          );
        },
      ),
          bottomNavigationBar: Padding(
            padding: const EdgeInsets.all(8.0),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.bookNowRed),
              onPressed: () {
                showModalBottomSheet(
                  backgroundColor: AppColors.bottomSheetCollor,
                  context: context,
                  isScrollControlled: true,
                  enableDrag: true,
                  showDragHandle: true,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                  ),
                  builder: (context) {
                    return Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      height: MediaQuery.of(context).size.height * 0.5,
                      child: Column(
                        children: [
                           SizedBox(
                            height: 80,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: 7,
                              itemBuilder: (context, index) {
                                bool isSelected = index == 3;
                                return Container(
                                  width: 60,
                                  margin: const EdgeInsets.symmetric(horizontal: 4),
                                  decoration: BoxDecoration(
                                    color: isSelected ? Colors.white : Colors.transparent,
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text("${12 + index}",
                                          style: TextStyle(color: isSelected ? Colors.black : Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                                      Text("Day",
                                          style: TextStyle(color: isSelected ? Colors.black : Colors.grey, fontSize: 12)),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
                          const SizedBox(height: 20),

                           Expanded(
                            child: GridView.builder(
                              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 4,
                                childAspectRatio: 2.1,
                                mainAxisSpacing: 10,
                                crossAxisSpacing: 10,
                              ),
                              itemCount: 8,
                              itemBuilder: (context, index) {
                                 if (index == 4) {
                                  return const SizedBox.shrink();
                                }
                                return Container(
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(color: Colors.white12),
                                  ),
                                  child: const Text("09:40 AM", style: TextStyle(color: Colors.white, fontSize: 10)),
                                );
                              },
                            ),
                          ),
                          SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.bookNowRed,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                              ),
                              onPressed: () {
                                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => TicketScreen(),));
                              },
                              child: const Text("BOOK NOW", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                            ),
                          ),
                          const SizedBox(height: 20),
                        ],
                      ),
                    );
                  },
                );

              },
              child: const Text("Book Now", style: TextStyle(color: Colors.white)),
            ),
          ),


        ),
    );
  }
}