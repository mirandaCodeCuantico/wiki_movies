import 'package:flutter_dotenv/flutter_dotenv.dart';

//En esta clase se definen con nombres facilmente utilizables las variables de entorno
//para mayor facilidad al momento de utilizarla

class Environment {
  static String movieDBKey = dotenv.env['THE_MOVIEDB_KEY'] ?? 'No hay API KEY';
}