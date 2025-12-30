import 'package:flutter/material.dart';
import 'package:netflixapp/model/cast_model.dart';
import 'package:netflixapp/model/movie_model.dart';
import 'package:netflixapp/service/get_service.dart';

class GetController extends ChangeNotifier {
  final GetService getService = GetService();

  List<MovieModel> trending = [];
  List<MovieModel> topRated = [];
  List<MovieModel> upcoming = [];
  List<MovieModel> popular = [];
  List<MovieModel> tvToprated = [];
  List<MovieModel> tvPopular = [];
  List<MovieModel> searchResults = [];
  List<CastModel> movieCast = [];
  List<MovieModel> currentRecommended = [];

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  Future<void> fetchAllSections() async {
    _setLoading(true);
    try {
      trending = await getService.trendingData();
      topRated = await getService.topRated();
      upcoming = await getService.upcoming();
      popular = await getService.popular();
      tvToprated = await getService.tvToprated();
      tvPopular = await getService.tvpPopular();
    } catch (e) {
      trending = [];
      topRated = [];
      upcoming = [];
      popular = [];
      tvToprated = [];
      tvPopular = [];
      print('Error fetching movies: $e');
    }
    _setLoading(false);
  }

  Future<void> searchMovies(String query) async {
    if (query.isEmpty) {
      searchResults = [];
      notifyListeners();
      return;
    }
    _setLoading(true);
    try {
      searchResults = await getService.searchMovies(query);
    } catch (e) {
      searchResults = [];
      print('Search error: $e');
    }
    _setLoading(false);
  }

  Future<void> movieCasts(int movieId) async {
    try {
      movieCast = [];
      notifyListeners();
      final cast = await getService.movieCast(movieId);
      movieCast = cast;
      notifyListeners();
    } catch (e) {
      movieCast = [];
      print('Error fetching cast: $e');
      notifyListeners();
    }
  }

  Future<void> fetchRecommended(int movieId) async {
    try {
      currentRecommended = [];
      notifyListeners();
      final recommended = await getService.recommend(movieId);
      currentRecommended = recommended;
      notifyListeners();
    } catch (e) {
      currentRecommended = [];
      print('Error fetching recommended: $e');
      notifyListeners();
    }
  }
}
