import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:wether_project/models/wether_model.dart';
import 'package:wether_project/services/wether_servic.dart';
import 'package:geolocator/geolocator.dart';

class WetherPage extends StatefulWidget {
  const WetherPage({super.key});

  @override
  State<WetherPage> createState() => _WetherPageState();
}

class _WetherPageState extends State<WetherPage> {
  //api key
  final _wetherServic = WetherServic('cd421fa95930391a9ce5905ba9fc3095');
  Wether? _wether;

  //fetch wether data

  _fetchWether() async {
    try {
      // get current position
      Position position = await _wetherServic.getCurrentPosition();

      // fetch weather by coordinates
      Wether wether = await _wetherServic.fetchWetherByLocation(
        position.latitude,
        position.longitude,
      );

      setState(() {
        _wether = wether;
      });
    } catch (e) {
      print('Error fetching weather data: $e');
    }
  }

  //weather animation

  String getweatheranimation(String? maincondition) {
    if (maincondition == null) {
      return "assets/sunny.json";
    }

    switch (maincondition.toLowerCase()) {
      case 'clouds':
      case 'mist':
      case 'haze':
      case "fog":
      case "dust":
        return "assets/cloudy.json";

      case 'rain':
      case 'drizzle':
      case 'shower rain':
        return "assets/rainy.json";
      case 'thunderstorm':
        return "assets/thundery.json";

      case 'clear':
        return "assets/sunny.json";
      default:
        return "assets/sunny.json";
    }
  }

  @override
  void initState() {
    super.initState();
    _fetchWether();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 72, 75, 70),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            //city name
            Text(
              _wether?.cityName ?? "Loading...",
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),

            //animation
            Lottie.asset(
              getweatheranimation(_wether?.maincondition),
              width: 300,
              height: 300,
              fit: BoxFit.fill,
            ),

            //temperature
            Text(
              "${_wether?.temperature.round()} °C",
              style: TextStyle(
                fontSize: 25,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),

            //weather condition
            Text(
              _wether?.maincondition ?? "",
              style: TextStyle(fontSize: 18, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
