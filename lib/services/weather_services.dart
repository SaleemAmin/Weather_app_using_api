import 'dart:convert';
import 'dart:math';

import 'package:http/http.dart' as http;
import 'package:weather_api/model/weather_model.dart';

class WeatherServices{

  final String apiKey='5249fa88ba5042154c598acaa96150a7';


  fetchWeather(String cityName) async {
    final url = Uri.parse(
        'https://api.openweathermap.org/data/2.5/weather?q=$cityName&appid=$apiKey&units=metric'
    );

    //  final url= Uri.parse('https://api.openweathermap.org/data/2.5/weather?q=cityName&appid=$apiKey');
   // final url= Uri.parse('https://api.openweathermap.org/data/2.5/weather?q=bahawalnagar&appid=$apiKey');

    final response= await http.get(url);

    if(response.statusCode==200){
      return Weather.fromJson(jsonDecode(response.body));
      print('fffffffffffffff ${response.body}');
    }else {
      throw Exception('Failed to load the data');
      print('fffffffffffffff ${response.body}');


    }

    
  }
  
}