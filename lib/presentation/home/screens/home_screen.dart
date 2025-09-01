import 'package:flixplore/core/extensions/localization_extension.dart';
import 'package:flixplore/presentation/home/bloc/home_bloc.dart';
import 'package:flixplore/presentation/home/widgets/hero_widget.dart';
import 'package:flixplore/presentation/shared/widgets/movie_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, state) {
        if (state is HomeLoading) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        } else if (state is HomeLoaded) {
          return SingleChildScrollView(
            child: Column(
              children: [
                HeroWidget(
                  movie: state.playingMovies.first,
                ),
                Container(
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  height: 170,
                  width: double.infinity,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 8),
                        child: Text(
                          context.loc.nowPlaying,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Expanded(
                        child: ListView.separated(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (context, index) {
                            final movie = state.playingMovies.elementAt(index);
                            return MovieCard(movie: movie);
                          },
                          separatorBuilder: (context, index) {
                            return const SizedBox(width: 8);
                          },
                          itemCount: state.playingMovies.length,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  height: 170,
                  width: double.infinity,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 8),
                        child: Text(
                          context.loc.trending,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Expanded(
                        child: ListView.separated(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (context, index) {
                            final movie = state.popularMovies.elementAt(index);
                            return MovieCard(movie: movie);
                          },
                          separatorBuilder: (context, index) {
                            return const SizedBox(width: 8);
                          },
                          itemCount: state.popularMovies.length,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        } else {
          return const SizedBox.shrink();
        }
      },
    );
  }
}
