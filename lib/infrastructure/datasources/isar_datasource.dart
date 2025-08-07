import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'package:wiki_movies/domain/datasources/local_storage_datasource.dart';
import 'package:wiki_movies/domain/entities/movie.dart';

class IsarDatasource extends LocalStorageDatasource{

  late Future<Isar> db;

  IsarDatasource() {
    db = openDB();
  }

  Future<Isar> openDB() async {
    final dir = await getApplicationDocumentsDirectory(); //*Abre la ruta del directorio donde se guardan los archivos de la app
    if (Isar.instanceNames.isEmpty){
      return await Isar.open(
        [MovieSchema], //*Abre una nueva base de datos
        inspector: true, //*Permite ver y depurar la base de datos en tiempo real
        directory: dir.path, //*Indica donde se almacenara la base de datos
      );
    }
    return Future.value(Isar.getInstance()); //*Si ya hay una instancia abierta, la utiliza sin volver a crear otra
  }
  
  @override
  Future<bool> isMovieFavorite(int movieId) async {
    final isar = await db;
    final Movie? isFavoriteMovie = await isar.movies
      .filter() //*Inicia una consulta con filtro
      .idEqualTo(movieId) //*Compara si el id pasado a la fincion es el mismo 
      .findFirst(); //*Busca el primer resultado que coincida
    return isFavoriteMovie != null; //*Devuelbe un valor booleano, si es diferente de null, un True si no, un False
  }

  @override
  Future<List<Movie>> loadMovies({int limit = 10, offset = 0}) async {
    final isar = await db;
    return isar.movies.where() //*Where inicia una consulta
      .offset(offset) //*Salta los primeros registros
      .limit(limit) //*Define cuantos resultados va a traer
      .findAll(); //*Ejecuta la consulta y devuelve un resultado como una lista de objetos movie
  }

  @override
  Future<void> toogleFavorite(Movie movie) async {
    final isar = await db;

    final favoriteMovie = await isar.movies
      .filter()
      .idEqualTo(movie.id)
      .findFirst();
    
    /*if (favoriteMovie != null){
      //Borrar
      isar.writeTxnSync(() => isar.movies.deleteSync(favoriteMovie.isarId!));
    } else{
      //Insertar
      isar.writeTxnSync(() => isar.movies.putSync(movie));
    }*/
    isar.writeTxnSync(() =>
      favoriteMovie != null
        ? isar.movies.deleteSync(favoriteMovie.isarId!)
        : isar.movies.putSync(movie)
    );
  }
}