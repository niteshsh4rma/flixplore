import 'package:flixplore/core/extensions/localization_extension.dart';
import 'package:flixplore/core/routing/app_routes.dart';
import 'package:flixplore/domain/entities/image_resolution.dart';
import 'package:flixplore/domain/entities/movie_entity.dart';
import 'package:flixplore/presentation/shared/widgets/movie_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HeroWidget extends StatelessWidget {
  const HeroWidget({super.key, required this.movie});

  final MovieEntity movie;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 500,
      width: double.infinity,
      child: Stack(
        children: [
          MovieImageWidget(
            imageUrl: movie.getBackdropUrl(BackdropSize.w780),
            height: 500,
            width: double.infinity,
            fit: BoxFit.fill,
          ),
          const SizedBox.expand(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black87,
                    Colors.transparent,
                    Colors.black,
                  ],
                  stops: [
                    0.0,
                    0.4,
                    1.0,
                  ],
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  movie.title,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () {
                    GoRouter.of(context).pushNamed(
                      DetailsRoute.name,
                      pathParameters: {'id': movie.id.toString()},
                    );
                  },
                  label: Text(context.loc.watchNow),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
