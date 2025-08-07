import 'package:wiki_movies/presentation/screens/screens.dart';

import 'package:go_router/go_router.dart';

final appRouter = GoRouter(
  initialLocation: '/home/0',
  routes: [
    //*RUTAS PADRE E HIJAS
    GoRoute(
      path: '/home/:page',
      name: HomeScreen.name,
      builder: (context, state){
        final pageIndex = int.parse(state.pathParameters['page'] ?? '0');
        return HomeScreen(pageIndex: pageIndex);
      },
      routes: [
        GoRoute(
          path: 'movie/:id',
          name: MovieScreen.name,
          builder: (context, state) {
            final movieId = state.pathParameters['id'] ?? 'No-id';
            return MovieScreen(movieId:movieId);
          },
        ), 
      ]
    ),
    GoRoute(
      path: '/',
      redirect: (_, __) => '/home/0'
    ) ,
  ]
);