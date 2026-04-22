import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:lilac/Model/MovieDetails/MovieDetails.dart';
import 'package:lilac/Model/MovieListModel/MovieListModel.dart';
import 'package:lilac/Utils/App_Urls.dart';

class MovieListService {

  final Dio dio = Dio();

   Future<List<MovieListModel>> getMovieList(String search, int page) async {
    try {
      final response = await dio.get(AppUrls.movieList(search, page));
      if (response.statusCode == 200) {
        List data = response.data['Search'] ?? [];
        return data.map((e) => MovieListModel.fromJson(e)).toList();
      }
      return [];
    } catch (e) {
      log("Error: $e");
      return [];
    }
  }

  Future<MovieDetailsModel?> getMovieDetails(String imdbId) async {
    final Dio dio = Dio();

    try {
      final response = await dio.get(AppUrls.movieDetails(imdbId),);
      if (response.statusCode == 200) {
        return MovieDetailsModel.fromJson(response.data);
      }
      return null;
    } catch (e) {
      log(e.toString());
      return null;
    }
  }}