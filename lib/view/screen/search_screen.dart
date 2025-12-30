import 'package:flutter/material.dart';
import 'package:netflixapp/constant/utlis.dart';
import 'package:netflixapp/controller/get_controller.dart';
import 'package:netflixapp/view/screen/details_screen.dart';
import 'package:netflixapp/view/widget/app_text.dart';
import 'package:netflixapp/view/widget/custom_textfiled.dart';
import 'package:provider/provider.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController controller = TextEditingController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Consumer<GetController>(
          builder: (context, Prox, child) => Column(
            children: [
              CustomTextfield(
                controller: controller,
                hintText: 'Search',
                onchanged: (value) {
                  Prox.searchMovies(value!);
                  return null;
                },
              ),
              const SizedBox(height: 10),
              Expanded(
                child: Prox.isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : Prox.searchResults.isEmpty
                    ? const Center(
                        child: AppText(
                          name: 'No movies found',
                          color: Colors.white,
                        ),
                      )
                    : GridView.builder(
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              mainAxisSpacing: 10,
                              crossAxisSpacing: 10,
                              childAspectRatio: 0.6,
                            ),
                        itemCount: Prox.searchResults.length,
                        itemBuilder: (context, index) {
                          final movie = Prox.searchResults[index];
                          return GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      DetailsScreen(movie: movie),
                                ),
                              );
                            },
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child:
                                      (movie.posterPath != null &&
                                          movie.posterPath!.isNotEmpty)
                                      ? Image.network(
                                          '${ApiConstants.imageBaseUrl}${movie.posterPath}',
                                          fit: BoxFit.cover,
                                          width: double.infinity,
                                        )
                                      : Container(
                                          color: Colors.grey,
                                          width: double.infinity,
                                        ),
                                ),
                                const SizedBox(height: 5),
                                AppText(
                                  name: movie.title ?? 'No title',
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                  textoverflow: TextOverflow.ellipsis,
                                  maxLines: 2,
                                ),
                                AppText(
                                  name: movie.releaseDate ?? '',
                                  fontsize: 12,
                                  color: Colors.grey,
                                ),
                              ],
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
