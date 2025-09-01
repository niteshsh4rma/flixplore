import 'package:flixplore/core/di/di.dart';
import 'package:flixplore/core/extensions/localization_extension.dart';
import 'package:flixplore/core/routing/app_routes.dart';
import 'package:flixplore/domain/entities/image_resolution.dart';
import 'package:flixplore/domain/use_cases/get_movie_detail_use_case.dart';
import 'package:flixplore/presentation/detail/bloc/detail_bloc.dart';
import 'package:flixplore/presentation/favorites/bloc/favorite_bloc.dart';
import 'package:flixplore/presentation/shared/widgets/movie_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';

class DetailScreen extends StatelessWidget {
  final int movieId;

  const DetailScreen({
    super.key,
    required this.movieId,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider<DetailBloc>(
      create: (context) => DetailBloc(
        movieId: movieId,
        getMovieDetailUseCase: Di.injector<GetMovieDetailUseCase>(),
      )..add(const GetDetailsEvent()),
      child: BlocBuilder<DetailBloc, DetailState>(
        builder: (context, state) {
          if (state is DetailLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is DetailLoaded) {
            return Scaffold(
              appBar: AppBar(
                leading: BackButton(
                  onPressed: () {
                    GoRouter.of(context).canPop()
                        ? GoRouter.of(context).pop()
                        : GoRouter.of(context).replaceNamed(
                            HomeRoute.name,
                          );
                  },
                ),
                title: Text(state.movie.title),
              ),
              floatingActionButton: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  FloatingActionButton(
                    heroTag: 'share_button',
                    onPressed: () {
                      SharePlus.instance.share(
                        ShareParams(
                          title: state.movie.title,
                          uri: Uri(
                            scheme: dotenv.get('APP_SCHEME'),
                            host: dotenv.get('APP_HOST'),
                            path: '/movie/${state.movie.id}',
                          ),
                          previewThumbnail: XFile(state.movie.getBackdropUrl(BackdropSize.w780) ?? ''),
                        ),
                      );
                    },
                    child: const Icon(
                      Icons.share,
                    ),
                  ),
                  const SizedBox(height: 12),
                  BlocConsumer<FavoriteBloc, FavoriteState>(
                    listener: (context, state) {
                      ScaffoldMessenger.of(context).removeCurrentSnackBar();
                      if (state is AddedToFavorites) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(context.loc.addedToFavorites),
                          ),
                        );
                      } else if (state is RemovedFromFavorites) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(context.loc.removedFromFavorites),
                          ),
                        );
                      }
                    },
                    builder: (context, favoriteState) {
                      if (favoriteState is FavoriteMoviesLoaded ||
                          favoriteState is AddedToFavorites ||
                          favoriteState is RemovedFromFavorites) {
                        final isAddedToFavorites = (favoriteState as FavoriteMoviesLoaded).movies.any(
                          (movie) => movie.id == state.movie.id,
                        );

                        return FloatingActionButton(
                          heroTag: 'favorite_button',
                          child: Icon(
                            Icons.favorite,
                            color: isAddedToFavorites ? Colors.red : null,
                          ),
                          onPressed: () {
                            context.read<FavoriteBloc>().add(
                              isAddedToFavorites ? RemoveFromFavorites(state.movie) : AddToFavorites(state.movie),
                            );
                          },
                        );
                      }

                      return const SizedBox.shrink();
                    },
                  ),
                ],
              ),
              body: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 400,
                      width: double.infinity,
                      child: Stack(
                        children: [
                          MovieImageWidget(
                            imageUrl: state.movie.getBackdropUrl(BackdropSize.w780),
                            height: 400,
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
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 12),
                      child: Text(
                        state.movie.title,
                        style: Theme.of(context).textTheme.displayLarge,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Text(
                        state.movie.overview ?? context.loc.noDescriptionAvailable,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
