import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:netflixapp/constant/utlis.dart';
import 'package:netflixapp/controller/get_controller.dart';
import 'package:netflixapp/view/screen/details_screen.dart';
import 'package:netflixapp/view/widget/app_text.dart';
import 'package:netflixapp/view/widget/movie_list.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final controller = Provider.of<GetController>(context, listen: false);
      controller.fetchAllSections();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        centerTitle: true,
        title: const AppText(
          name: 'NETFLIX',
          fontsize: 30,
          color: Colors.redAccent,
          fontWeight: FontWeight.bold,
        ),
      ),
      backgroundColor: Colors.black,
      body: Consumer<GetController>(
        builder: (context, controller, child_) {
          if (controller.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          final results = controller.searchResults.isNotEmpty;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (!results && controller.trending.isNotEmpty)
                  CarouselSlider(
                    options: CarouselOptions(
                      autoPlay: true,
                      viewportFraction: 0.8,
                      aspectRatio: 16 / 9,
                    ),
                    items: controller.trending.map((movie) {
                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => DetailsScreen(movie: movie),
                            ),
                          );
                        },
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: 6),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            image: DecorationImage(
                              image: NetworkImage(
                                ApiConstants.imageBaseUrl + movie.posterPath!,
                              ),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                const SizedBox(height: 20),
                const AppText(
                  name: 'Trending Now',
                  fontsize: 16,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
                MovieList(movies: controller.trending),
                const SizedBox(height: 20),
                const AppText(
                  name: 'Top Rated',
                  fontsize: 16,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
                MovieList(movies: controller.topRated),
                const SizedBox(height: 20),
                const AppText(
                  name: 'Upcoming',
                  fontsize: 16,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
                MovieList(movies: controller.upcoming),
                const SizedBox(height: 20),
                const AppText(
                  name: 'Popular',
                  fontsize: 16,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
                MovieList(movies: controller.popular),
              ],
            ),
          );
        },
      ),
    );
  }
}
