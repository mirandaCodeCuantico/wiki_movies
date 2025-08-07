import 'package:wiki_movies/presentation/views/views.dart';
import 'package:flutter/material.dart';
import 'package:wiki_movies/presentation/widgets/widgets.dart';


class HomeScreen extends StatelessWidget {

  static const name = 'home-screen';
  final int pageIndex;

  const HomeScreen({
    super.key, 
    required this.pageIndex
  });

  final viewRouter = const <Widget>[
    HomeView(),
    SizedBox(),
    FavoritesView()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(//*Sirve para preservar el estado de los widgets a los que vamos a cambiar por medio del router
        index: pageIndex,
        children: viewRouter,
      ),
      bottomNavigationBar: CustomBottomNavigationbar(currentIndex: pageIndex),
    );
  }
}