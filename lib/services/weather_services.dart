import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:weather_app/models/weather_model.dart';

class WeatherServices {
  final Dio dio;
  final baseUrl = 'https://api.weatherapi.com/v1';
  final apiKey = '932b4c3237a345ea93f05518252911';

  WeatherServices(this.dio);

  Future<WeatherModel> getCurrentWeather({required String cityName}) async {
    try {
      Response response =
          await dio.get('$baseUrl/forecast.json?key=$apiKey&q=$cityName');
      WeatherModel weatherModel = WeatherModel.fromJson(response.data);
      return weatherModel;
    } on DioException catch (e) {
      final errmessage =
          e.response?.data['error']['message'] ?? 'oppppps error';
      throw Exception(errmessage);
    }
    catch(e){
      log(e.toString());
      throw Exception('opppps error');
    }
  }
}
