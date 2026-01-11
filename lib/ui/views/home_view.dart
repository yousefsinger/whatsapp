import 'package:flutter/material.dart';
import 'package:weather_app/ui/views/search_view.dart';
import 'package:weather_app/widgets/no_weather_body.dart';

class HomeView extends StatelessWidget {
  static const String routName ='home_view';
  const HomeView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text('Weather App',style: TextStyle(
          color: Colors.white
        ),),
        actions: [
          IconButton(onPressed: (){
            Navigator.of(context).pushNamed(SearchView.routName);
          }, icon: Icon(Icons.search,color: Colors.white,))
        ],
      ),
      body: const NoWeatherBody(),
    );
  }
}
