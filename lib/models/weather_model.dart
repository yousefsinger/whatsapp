class WeatherModel {
  final String cityName;
  final String dateNow;
  final String? image;
  final double temp;
  final double maxTemp;
  final double minTemp;
  final String description;

  WeatherModel({
    required this.dateNow,
    this.image,
    required this.temp,
    required this.maxTemp,
    required this.minTemp,
    required this.description,
    required this.cityName});

  factory WeatherModel.fromJson(json){
    return WeatherModel(
      image: json['forecast']['forecastday'][0]['day']['condition']['icon'],
      dateNow:json['current']['last_updated'] ,
      temp: json['forecast']['forecastday'][0]['day']['avgtemp_c'],
      maxTemp: json['forecast']['forecastday'][0]['day']['maxtemp_c'],
      minTemp: json['forecast']['forecastday'][0]['day']['mintemp_c'],
      description: json['forecast']['forecastday'][0]['day']['condition']['text'],
      cityName:json['location']['name'],);
  }
}
