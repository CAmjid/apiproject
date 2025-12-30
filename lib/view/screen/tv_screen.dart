import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:netflixapp/controller/get_controller.dart';
import 'package:netflixapp/view/widget/app_text.dart';
import 'package:netflixapp/view/widget/movie_list.dart';

class TvScreen extends StatelessWidget {
  const TvScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Consumer<GetController>(
        builder: (context, controller, _) {
          if (controller.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AppText(
                  name: 'Top Rated',
                  fontsize: 16,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
                MovieList(movies: controller.tvToprated),

                const SizedBox(height: 20),
                const AppText(
                  name: 'Popular',
                  fontsize: 16,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
                MovieList(movies: controller.tvPopular),
              ],
            ),
          );
        },
      ),
    );
  }
}
