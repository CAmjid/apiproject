import 'package:dio/dio.dart';
import 'package:netflixapp/constant/utlis.dart';
import 'package:netflixapp/model/cast_model.dart';
import 'package:netflixapp/model/movie_model.dart';

class GetService {
  final Dio dio = Dio();

  Future<List<MovieModel>> trendingData() async {
    const endpoint = "trending/movie/day";

    final url =
        "${ApiConstants.baseUrl}/$endpoint?api_key=${ApiConstants.apiKey}";

    try {
      final res = await dio.get(url);

      if (res.statusCode == 200) {
        final List<dynamic> data = res.data['results'];

        return data.map((e) => MovieModel.fromJson(e)).toList();
      } else {
        throw Exception('error');
      }
    } catch (e) {
      print('Error: $e');
      return [];
    }
  }

  Future<List<MovieModel>> topRated() async {
    final endpoint = 'movie/top_rated';
    final url =
        "${ApiConstants.baseUrl}/$endpoint?api_key=${ApiConstants.apiKey}";

    try {
      final res = await dio.get(url);

      if (res.statusCode == 200) {
        final List<dynamic> data = res.data['results'];

        return data.map((e) => MovieModel.fromJson(e)).toList();
      } else {
        throw Exception('error');
      }
    } catch (e) {
      print('error$e');
      return [];
    }
  }

  Future<List<MovieModel>> upcoming() async {
    final endpoint = 'movie/upcoming';
    final url =
        "${ApiConstants.baseUrl}/$endpoint?api_key=${ApiConstants.apiKey}";

    try {
      final res = await dio.get(url);

      if (res.statusCode == 200) {
        final List<dynamic> data = res.data['results'];

        return data.map((e) => MovieModel.fromJson(e)).toList();
      } else {
        throw Exception('error');
      }
    } catch (e) {
      print('error$e');
      return [];
    }
  }

  Future<List<MovieModel>> popular() async {
    final endpoint = 'movie/popular';
    final url =
        "${ApiConstants.baseUrl}/$endpoint?api_key=${ApiConstants.apiKey}";

    try {
      final res = await dio.get(url);

      if (res.statusCode == 200) {
        final List<dynamic> data = res.data['results'];

        return data.map((e) => MovieModel.fromJson(e)).toList();
      } else {
        throw Exception('error');
      }
    } catch (e) {
      print('error$e');
      return [];
    }
  }

  Future<List<MovieModel>> tvToprated() async {
    final endpoint = 'tv/top_rated';
    final url =
        "${ApiConstants.baseUrl}/$endpoint?api_key=${ApiConstants.apiKey}";

    try {
      final res = await dio.get(url);

      if (res.statusCode == 200) {
        final List<dynamic> data = res.data['results'];

        return data.map((e) => MovieModel.fromJson(e)).toList();
      } else {
        throw Exception('error');
      }
    } catch (e) {
      print('error$e');
      return [];
    }
  }

  Future<List<MovieModel>> tvpPopular() async {
    final endpoint = 'tv/popular';
    final url =
        "${ApiConstants.baseUrl}/$endpoint?api_key=${ApiConstants.apiKey}";

    try {
      final res = await dio.get(url);

      if (res.statusCode == 200) {
        final List<dynamic> data = res.data['results'];

        return data.map((e) => MovieModel.fromJson(e)).toList();
      } else {
        throw Exception('error');
      }
    } catch (e) {
      print('error$e');
      return [];
    }
  }

  Future<List<MovieModel>> details(int movieid) async {
    final endpoint = 'movie/$movieid';
    final url =
        "${ApiConstants.baseUrl}/$endpoint?api_key=${ApiConstants.apiKey}";

    try {
      final res = await dio.get(url);

      if (res.statusCode == 200) {
        final List<dynamic> data = res.data['results'];

        return data.map((e) => MovieModel.fromJson(e)).toList();
      } else {
        throw Exception('error');
      }
    } catch (e) {
      print('error$e');
      return [];
    }
  }

  Future<List<MovieModel>> recommend(int movieId) async {
    final endpoint = 'movie/$movieId/recommendations';
    final url =
        "${ApiConstants.baseUrl}/$endpoint?api_key=${ApiConstants.apiKey}";

    try {
      final res = await dio.get(url);

      if (res.statusCode == 200) {
        final List data = res.data['results'];
        return data.map((e) => MovieModel.fromJson(e)).toList();
      } else {
        throw Exception('Status error');
      }
    } catch (e) {
      print('Recommendation error: $e');
      return [];
    }
  }

  Future<List<CastModel>> movieCast(int movieId) async {
    final endpoint = 'movie/$movieId/credits';
    final url =
        "${ApiConstants.baseUrl}/$endpoint?api_key=${ApiConstants.apiKey}";

    try {
      final res = await dio.get(url);
      if (res.statusCode == 200) {
        final List data = res.data['cast'];
        return data.map((e) => CastModel.fromJson(e)).toList();
      } else {
        throw Exception('Failed to load cast');
      }
    } catch (e) {
      print('Cast error: $e');
      return [];
    }
  }

  Future<List<MovieModel>> searchMovies(String query) async {
    final url =
        "${ApiConstants.baseUrl}/search/movie?api_key=${ApiConstants.apiKey}&query=$query";

    try {
      final res = await dio.get(url);

      if (res.statusCode == 200) {
        final List data = res.data['results'];
        return data.map((e) => MovieModel.fromJson(e)).toList();
      } else {
        throw Exception('Failed to load search results');
      }
    } catch (e) {
      print('Search error: $e');
      return [];
    }
  }
}
