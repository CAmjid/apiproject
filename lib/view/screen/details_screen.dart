import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:netflixapp/constant/utlis.dart';
import 'package:netflixapp/controller/get_controller.dart';
import 'package:netflixapp/model/movie_model.dart';
import 'package:netflixapp/view/widget/app_text.dart';
import 'package:netflixapp/view/widget/cast_list.dart';
import 'package:netflixapp/view/widget/movie_list.dart';

class DetailsScreen extends StatefulWidget {
  final MovieModel movie;

  const DetailsScreen({super.key, required this.movie});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  @override
  void initState() {
    super.initState();
    // Fetch cast and recommended movies after first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final controller = Provider.of<GetController>(context, listen: false);
      controller.movieCasts(widget.movie.id);
      controller.fetchRecommended(widget.movie.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final backdropUrl = widget.movie.backdropPath == null
        ? null
        : ApiConstants.imageBaseUrl + widget.movie.backdropPath!;

    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Backdrop image with back button
            Stack(
              children: [
                SizedBox(
                  height: 240,
                  width: double.infinity,
                  child: backdropUrl == null
                      ? const ColoredBox(color: Colors.black)
                      : Image.network(backdropUrl, fit: BoxFit.cover),
                ),
                Positioned(
                  top: 40,
                  left: 10,
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Consumer<GetController>(
                builder: (context, controller, _) {
                  final castList = controller.movieCast;
                  final recommendedList = controller.currentRecommended;

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Movie Title
                      AppText(
                        name: widget.movie.title ?? 'No title',
                        color: Colors.white,
                        fontsize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                      const SizedBox(height: 6),
                      // Rating and release date
                      Row(
                        children: [
                          const Icon(Icons.star, color: Colors.amber, size: 18),
                          const SizedBox(width: 4),
                          AppText(
                            name: widget.movie.rating.toStringAsFixed(1),
                            color: Colors.white,
                          ),
                          const SizedBox(width: 12),
                          AppText(
                            name: widget.movie.releaseDate ?? '',
                            color: Colors.grey,
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      // Overview
                      AppText(
                        name: 'Overview',
                        color: Colors.white,
                        fontsize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                      const SizedBox(height: 6),
                      AppText(
                        name: widget.movie.overview ?? 'No overview available',
                        color: Colors.grey,
                        fontsize: 14,
                      ),
                      const SizedBox(height: 20),
                      // Cast Section
                      AppText(
                        name: 'Cast',
                        color: Colors.white,
                        fontsize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                      const SizedBox(height: 10),
                      if (controller.isLoading)
                        const SizedBox(
                          height: 160,
                          child: Center(child: CircularProgressIndicator()),
                        )
                      else if (castList.isEmpty)
                        const Text(
                          'No cast available',
                          style: TextStyle(color: Colors.white),
                        )
                      else
                        CastList(movieId: widget.movie.id),
                      const SizedBox(height: 20),
                      // Recommended Section
                      AppText(
                        name: 'Recommended',
                        color: Colors.white,
                        fontsize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                      const SizedBox(height: 10),
                      if (controller.isLoading)
                        const SizedBox(
                          height: 180,
                          child: Center(child: CircularProgressIndicator()),
                        )
                      else if (recommendedList.isEmpty)
                        const Text(
                          'No recommended movies',
                          style: TextStyle(color: Colors.white),
                        )
                      else
                        MovieList(movies: recommendedList),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
