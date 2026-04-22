class AppUrls {

  static const String baseUrl = "http://www.omdbapi.com/";

  static const String apiKey = "ec573ca9";

  static String movieList(String search, int page) {
    return "$baseUrl?apikey=$apiKey&s=$search&page=$page";
  }

  static String movieDetails(String imdbId) {
    return "$baseUrl?apikey=$apiKey&i=$imdbId&plot=full";
  }

}