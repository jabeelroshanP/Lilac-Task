import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lilac/View/SplashScreen/splash_screen.dart';
import 'package:lilac/controller/movie_list_controller.dart';
import 'package:provider/provider.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(providers: [
      ChangeNotifierProvider(create: (context) => MovieListController(),)
    ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: SplashScreen(),
      ),
    );
  }
}
