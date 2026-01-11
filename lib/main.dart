import 'package:flutter/material.dart';
import 'package:weather_app/ui/views/home_view.dart';
import 'package:weather_app/ui/views/search_view.dart';

void main() {
  runApp( WeatherApp());
}

class WeatherApp extends StatelessWidget {


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // home: HomeView(),
      initialRoute: HomeView.routName,
      routes: {
        HomeView.routName : (context) =>HomeView(),
        SearchView.routName :(context) => SearchView()
      },
    );
  }
}
