class Wether {
  final String cityName;
  final double temperature;
  final String maincondition;

  Wether({
    required this.cityName,
    required this.temperature,
    required this.maincondition,
  });

  factory Wether.fromJson(Map<String, dynamic> json) {
    return Wether(
      cityName: json['name'],
      temperature: json['main']['temp'].toDouble(),
      maincondition: json['weather'][0]['main'],
    );
  }
}
