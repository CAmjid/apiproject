import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:netflixapp/controller/get_controller.dart';
import 'package:netflixapp/constant/utlis.dart';
import 'package:netflixapp/view/widget/app_text.dart';

class CastList extends StatelessWidget {
  final int movieId;

  const CastList({super.key, required this.movieId});

  @override
  Widget build(BuildContext context) {
    return Consumer<GetController>(
      builder: (context, controller, _) {
        if (controller.movieCast.isEmpty) {
          return const SizedBox(
            height: 160,
            child: Center(child: CircularProgressIndicator()),
          );
        }

        final castList = controller.movieCast;

        return SizedBox(
          height: 160,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: castList.length,
            itemBuilder: (context, index) {
              final cast = castList[index];
              final imageUrl = cast.profilePath == null
                  ? null
                  : ApiConstants.imageBaseUrl + cast.profilePath!;

              return Padding(
                padding: const EdgeInsets.only(right: 12),
                child: Column(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(40),
                      child: SizedBox(
                        height: 80,
                        width: 80,
                        child: imageUrl == null
                            ? const ColoredBox(
                                color: Colors.grey,
                                child: Icon(Icons.person, color: Colors.white),
                              )
                            : Image.network(
                                imageUrl,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) {
                                  return const Icon(
                                    Icons.person,
                                    color: Colors.white,
                                  );
                                },
                              ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    SizedBox(
                      width: 90,
                      child: AppText(
                        name: cast.name ?? '',
                        maxLines: 1,
                        textoverflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        color: Colors.white,
                        fontsize: 12,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }
}
