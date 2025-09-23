import 'dart:ffi';

class GeocodingModel {
  final String name;
  final Double lat;
  final Double lon;
  final String country;

  GeocodingModel({
    required this.name,
    required this.lat,
    required this.lon,
    required this.country,
  });

  factory GeocodingModel.fromJson(List<dynamic> json) {
    final Map<String, dynamic> data = json[0];

    return GeocodingModel(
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
