import 'package:wiki_movies/domain/entities/movie.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../movies/movies_repository_provider.dart';

final searchQueryProvider = StateProvider<String>((ref) => ''); 

final searchMoviesProvider = StateNotifierProvider<SearchMoviesNotifier, List<Movie>>((ref){

  final movieRepostory = ref.read(movieRepositoryProvider);
  return SearchMoviesNotifier(
    searchMovies: movieRepostory.searchMovies,
    ref: ref
  );
});

typedef SearchMoviesCallBack = Future<List<Movie>> Function(String query);

class SearchMoviesNotifier extends StateNotifier<List<Movie>>{
  
  final SearchMoviesCallBack searchMovies;
  final Ref ref;

  SearchMoviesNotifier({
    required this.searchMovies,
    required this.ref,
  }): super([]);

  Future<List<Movie>> searchMovieByQuery(String query) async{
    final List<Movie> movies = await searchMovies(query);
    ref.read(searchQueryProvider.notifier).state = query;

    state = movies;
    return movies;
  }
}

