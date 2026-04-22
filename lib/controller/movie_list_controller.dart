import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:lilac/Model/MovieDetails/MovieDetails.dart';
import 'package:lilac/Model/MovieListModel/MovieListModel.dart';
import 'package:lilac/Service/MovieListService/MovieListService.dart';

class MovieListController extends ChangeNotifier {

  bool isLoading = false;
  int currentIndex = 0;

  final MovieListService service = MovieListService();
  List<MovieListModel> movieList = [];

  MovieDetailsModel? movieDetails;

  final TextEditingController searchController = TextEditingController();

  int page = 1;

  String searchText = "batman";

  Future<void> getMovieList({bool isLoadMore = false}) async {
    if (isLoading) return;

    isLoading = true;
    notifyListeners();
    if (isLoadMore) {
      page++;
    } else {
      page = 1;
      movieList.clear();
    }

    try {
      final movies = await service.getMovieList(searchText,page);
      movieList.addAll(movies);
    } catch (e) {
      log("Error: $e");

    }

    isLoading = false;
    notifyListeners();

  }

  Future<void> getMovieDetails(String imdbId) async {
    if (isLoading) return;

    isLoading = true;
    notifyListeners();

    try {
      movieDetails = await service.getMovieDetails(imdbId);
    } catch (e) {
      log("Movie Details Error: $e");
    }

    isLoading = false;
    notifyListeners();
  }

  void searchMovies() {
    searchText = searchController.text.trim();
    if (searchText.isEmpty) {
      searchText = "Spider";
    }
    getMovieList();
  }

  void loadMoreMovies() {
    getMovieList(
      isLoadMore: true,
    );

  }

  void nextMovie() {
    if (currentIndex < movieList.length - 1) {
      currentIndex++;
    } else {
      getMovieList(isLoadMore: true);
    }
    notifyListeners();

  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

}