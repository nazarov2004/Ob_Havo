import 'package:wether_project/models/wether_model.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:geolocator/geolocator.dart';

class WetherServic {
  static const BASE_URL = "https://api.openweathermap.org/data/2.5/weather";
  final String apiKey;

  WetherServic(this.apiKey);

  /// Fetch weather data by coordinates
  Future<Wether> fetchWetherByLocation(double lat, double lon) async {
    final url = Uri.parse(
      '$BASE_URL?lat=$lat&lon=$lon&appid=$apiKey&units=metric',
    );

    final response = await http.get(url);

    // 🔍 Debug loglar
    print("REQUEST URL: $url");
    print("STATUS CODE: ${response.statusCode}");
    print("RESPONSE BODY: ${response.body}");

    if (response.statusCode == 200) {
      final jsonResponse = json.decode(response.body);
      return Wether.fromJson(jsonResponse);
    } else {
      throw Exception(
        'Failed to load weather data: ${response.statusCode} ${response.body}',
      );
    }
  }

  /// Get current location (lat, lon)
  Future<Position> getCurrentPosition() async {
    // get permission from user
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    // fetch current location
    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    return position;
  }
}
