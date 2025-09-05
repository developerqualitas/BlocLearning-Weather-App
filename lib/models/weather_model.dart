import 'dart:ffi';

class WeatherModel {
  final String name;
  final Double lat;
  final Double lon;
  final String country;

  WeatherModel({
    required this.name,
    required this.lat,
    required this.lon,
    required this.country,
  });

  factory WeatherModel.fromJson(List<dynamic> json) {
    final Map<String, dynamic> data = json[0];

    return WeatherModel(
      name: data['name'],
      lat: data["lat"],
      lon: data["lon"],
      country: data['country'],
    );
  }

  @override
  String toString() {
    return 'WeatherModel{name: $name, lat: $lat, lon: $lon, country: $country}';
  }

  @override
  List<Object> get props => [name, lat, lon, country];
}
