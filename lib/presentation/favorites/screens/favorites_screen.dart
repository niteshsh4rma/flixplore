import 'package:flixplore/core/extensions/localization_extension.dart';
import 'package:flixplore/core/routing/app_routes.dart';
import 'package:flixplore/domain/entities/image_resolution.dart';
import 'package:flixplore/presentation/favorites/bloc/favorite_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:go_router/go_router.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.loc.favorites),
      ),
      body: BlocBuilder<FavoriteBloc, FavoriteState>(
        builder: (context, state) {
          if (state is FavoriteMoviesLoaded) {
            return ListView.separated(
              shrinkWrap: true,
              itemBuilder: (context, index) {
                final movie = state.movies[index];
                return ListTile(
                  leading: CachedNetworkImage(
                    imageUrl: movie.getPosterUrl(PosterSize.w154) ?? '',
                  ),
                  title: Text(
                    movie.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Text(
                    movie.overview ?? '',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  onTap: () {
                    GoRouter.of(context).pushNamed(
                      DetailsRoute.name,
                      pathParameters: {'id': movie.id.toString()},
                    );
                  },
                );
              },
              separatorBuilder: (_, _) => const Divider(),
              itemCount: state.movies.length,
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
