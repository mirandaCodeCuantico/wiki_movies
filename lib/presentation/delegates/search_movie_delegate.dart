import 'dart:async';

import 'package:animate_do/animate_do.dart';
import 'package:wiki_movies/domain/entities/movie.dart';
import 'package:wiki_movies/presentation/widgets/shared/rating_star.dart';
import 'package:flutter/material.dart';

typedef SearchMovieCallback = Future<List<Movie>> Function(String query);

class SearchMovieDelegate extends SearchDelegate<Movie?>{

  final SearchMovieCallback searchMovies;
  List<Movie> initialMovies;

  StreamController<List<Movie>> debounceMovies = StreamController.broadcast();
  StreamController<bool> isLoadingStream = StreamController.broadcast();

  Timer? _debounceTimer;
  

  SearchMovieDelegate({
    required this.searchMovies,
    required this.initialMovies 
  }); 

  void clearStreams(){
    debounceMovies.close();
    _debounceTimer?.cancel();
  }

  //*Esta funcion evita que se realicen muchas peticiones http
  //*cuando el usuario esta escribiendo no envia la peticion, pero si el usuario
  //*deja de escribir durante 500ms se envia la peticion.  
  void _onQueryChanged(String query){
    isLoadingStream.add(true);
    if(_debounceTimer?.isActive ?? false) _debounceTimer?.cancel();

    _debounceTimer = Timer(const Duration(milliseconds: 500), () async{
      /*if(query.isEmpty){
        debounceMovies.add([]);
        return;
      }*/
      final movies = await searchMovies(query);
      debounceMovies.add(movies);
      initialMovies = movies;
      isLoadingStream.add(false);
    });
  }

  Widget buildRessultsAndSuggestions(){
    return StreamBuilder(
      initialData: initialMovies,
      stream: debounceMovies.stream,
      builder: (context, snapshot) {
        final movies = snapshot.data ?? [];
        return ListView.builder(
          itemCount: movies.length,
          itemBuilder: (context, index) { 
            //final movie = movies[index];
            return _MovieItem(
              movie: movies[index],
              onMovieSelected: (context, movie){
                //clearStreams();
                close(context, movie);
              }
            );
          },
        );
      },      
    );
  }

  @override get searchFieldLabel => "Buscar peliculas";
  
  @override
  List<Widget>? buildActions(BuildContext context) {
    return[

      StreamBuilder(
        initialData: false,
        stream: isLoadingStream.stream, 
        builder: (context, snapshot){
          if(snapshot.data ?? false) {
            return SpinPerfect(
              duration: const Duration(seconds: 3),
              spins: 10,
              infinite: true,
              child: IconButton(
                onPressed: () => query = "", 
                icon: const Icon(Icons.refresh_rounded)
              ),
            );
          }
          return FadeIn(
            animate: query.isNotEmpty,
            child: IconButton(
              onPressed: () => query = "", 
              icon: const Icon(Icons.clear)
            ),
          );
        },
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      onPressed: () => {
        //clearStreams(),
        close(context, null), 
      },
      icon: const Icon(Icons.arrow_back)
    );
  } 

  @override
  Widget buildResults(BuildContext context) {
    return buildRessultsAndSuggestions();
  }

  @override
  Widget buildSuggestions(BuildContext context){
    _onQueryChanged(query);
    return buildRessultsAndSuggestions();
  }
}


class _MovieItem extends StatelessWidget {

  final Movie movie;
  final Function onMovieSelected;
  
  const _MovieItem({
    required this.movie, 
    required this.onMovieSelected
  });

  @override
  Widget build(BuildContext context) {

    //final colors = Theme.of(context).colorScheme;
    final textStyle = Theme.of(context).textTheme;
    final size = MediaQuery.of(context).size;


    return GestureDetector(
      onTap: () => onMovieSelected(context, movie),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: Row(
          children: [
            //*Image
            SizedBox(
              width: size.width * 0.2,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(movie.posterPath, fit: BoxFit.cover),
              ),
            ),
            const SizedBox(width: 10),
            //*Description
            SizedBox(
              width: (size.width - 40) * 0.7,
              
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //*Title
                  Text(movie.title, style: textStyle.titleLarge),
                  //*Overview
                  //Text(movie.overview, maxLines: 5, overflow: TextOverflow.ellipsis,)
                  (movie.overview.length > 100)
                    ? Text('${movie.overview.substring(0, 100)}...')
                    : Text(movie.overview), 
                  //*Rating Star  
                  RatingStar(voteAverage: movie.voteAverage)
                ],
              )
            )
          ],
        )
      ),
    );
  }
}