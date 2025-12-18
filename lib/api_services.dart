import 'dart:convert';

import 'package:whether_app/model/weather_model.dart';
import 'package:http/http.dart' as http;

class ApiServices{
  final String apiKey="eff1bfe19bb0ae4220d072e89da90057";
  Future<Weather?> fatchWeather(String cityName) async{
    final url=Uri.parse("https://api.openweathermap.org/data/2.5/weather?q=$cityName&appid=$apiKey");
    final response=await http.get(url);
    if(response.statusCode==200){
      return Weather.fromJson(jsonDecode(response.body));
    }else{
      throw Exception("failed to load whether data");
    }
  }
}