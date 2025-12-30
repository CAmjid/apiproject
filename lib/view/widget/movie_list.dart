import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:netflixapp/controller/get_controller.dart';
import 'package:netflixapp/constant/utlis.dart';
import 'package:netflixapp/model/movie_model.dart';
import 'package:netflixapp/view/screen/details_screen.dart';
import 'package:netflixapp/view/widget/app_text.dart';

class MovieList extends StatelessWidget {
  final List<MovieModel>? movies;

  const MovieList({super.key, this.movies});

  @override
  Widget build(BuildContext context) {
    return Consumer<GetController>(
      builder: (context, controller, child) {
        final movieList = movies ?? controller.trending;

        if (movieList.isEmpty) {
          return const SizedBox(
            height: 200,
            child: Center(
              child: AppText(name: 'No movies found', color: Colors.white),
            ),
          );
        }

        return SizedBox(
          height: 200,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: movieList.length,
            itemBuilder: (context, index) {
              final item = movieList[index];
              final posterPath = item.posterPath;

              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DetailsScreen(movie: item),
                    ),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: SizedBox(
                      height: 180,
                      width: 140,
                      child: posterPath == null
                          ? const ColoredBox(
                              color: Colors.grey,
                              child: Icon(
                                Icons.image_not_supported,
                                color: Colors.white,
                              ),
                            )
                          : Image.network(
                              ApiConstants.imageBaseUrl + posterPath,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) {
                                return const ColoredBox(
                                  color: Colors.grey,
                                  child: Icon(
                                    Icons.broken_image,
                                    color: Colors.white,
                                  ),
                                );
                              },
                            ),
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
