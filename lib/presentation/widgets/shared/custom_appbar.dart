import 'package:wiki_movies/domain/entities/movie.dart';
import 'package:wiki_movies/presentation/delegates/search_movie_delegate.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../providers/search/search_movies_provider.dart';

class CustomAppbar extends ConsumerWidget {
  const CustomAppbar({super.key});

  @override
  Widget build(BuildContext context, ref) {

    final colors = Theme.of(context).colorScheme;
    final titleStyle = Theme.of(context).textTheme.titleMedium;

    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: SizedBox(
          width: double.infinity,
          child: Row(
            children: [
              Icon(Icons.movie_filter_sharp, color: colors.primary),
              const SizedBox(width: 4),
              Text('Cinemapedia', style: titleStyle),
              const Spacer(),
              IconButton(
                onPressed: () {
                  final searchMovies = ref.read(searchMoviesProvider);
                  final searchQuery = ref.read(searchQueryProvider);

                  showSearch<Movie?>(
                    query: searchQuery,
                    context: context, 
                    delegate: SearchMovieDelegate(
                      initialMovies: searchMovies,
                      searchMovies: ref.read(searchMoviesProvider.notifier).searchMovieByQuery
                    )
                  ).then((movie) {
                    if(movie == null) return;
                    if(context.mounted){
                      context.push('/movie/${movie.id}');
                    }
                    //context.push('/movie/${movie.id}');
                    //Navigator.of(context).pop();
                  });
                }, 
                icon: const Icon(Icons.search_outlined)
              )
            ],
          ),
        ),
      )
    );
  }
}