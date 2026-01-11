import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:weather_app/models/weather_model.dart';

import '../../services/weather_services.dart';

class SearchView extends StatelessWidget {
  static const String routName ='search_view';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(
          color: Colors.white
        ),
        backgroundColor: Colors.orange,
        title: Text('Search a City' ,style: TextStyle(
          color: Colors.white
        ),),
      ),
      body: Padding(
        padding:  EdgeInsets.symmetric(vertical: 120,horizontal: 15),
        child: TextField(
          onSubmitted: (value)async {
            WeatherModel weatherModel = await WeatherServices(Dio()).getCurrentWeather(cityName: value.trim().toUpperCase());
          },
          decoration: InputDecoration(
            contentPadding: EdgeInsets.symmetric(vertical: 20,horizontal: 20),
            labelText: 'Search',
            suffixIcon: Icon(Icons.search),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.orange)
            ),
            enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: Colors.orange)
            ),
            hintText: 'Enter a City'
          ),
        ),
      ),
    );
  }
}
