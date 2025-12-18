import 'package:flutter/material.dart';
import 'package:whether_app/api_services.dart';
import 'package:whether_app/model/weather_model.dart';
import 'dart:async';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  final TextEditingController _cityController=TextEditingController();
  // final Weather weather = Weather();
  Weather? _weather;
  void getWeather() async{
    try{
      final weather=await ApiServices().fatchWeather(_cityController.text);
      setState(() {
        _weather=weather;

      });
    }catch(e){
      print(e.toString());
    }
  }
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title:
        Text("Weather App"),
      backgroundColor: Colors.teal,),
      body: Center(
        child: Column(
          children: [
           TextField(
             controller: _cityController,
             decoration: InputDecoration(
               hintText: "Enter the city Name"
             ),
           ),
            SizedBox(
              height: 20,
            ),
            ElevatedButton(onPressed: getWeather, child: Text("Get Whether")),
            SizedBox(
              height: 50,
            ),
            _weather == null
                ? const SizedBox() // or Text("Enter a city")
                : Column(
              children: [
                Text(_weather!.cityName.toString(), style: TextStyle(fontSize: 25)),
                Text(_weather!.description.toString(), style: TextStyle(fontSize: 25)),
                Text(_weather!.humidity.toString(), style: TextStyle(fontSize: 25)),
                Text(_weather!.temperature.toString(), style: TextStyle(fontSize: 25)),
                Text(_weather!.windSpeed.toString(), style: TextStyle(fontSize: 25)),
                Text(_weather!.sunrise.toString(), style: TextStyle(fontSize: 25)),
                Text(_weather!.sunset.toString(), style: TextStyle(fontSize: 25)),
              ],
            )

          ],
        ),
      ),
    );
  
  }
}
