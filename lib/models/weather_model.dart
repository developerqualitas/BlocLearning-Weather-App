class WeatherModel {
  final String description;
  final String icon;
  final double temp;
  final double tempMax;
  final double tempMin;
  final String name;
  final String country;
  final DateTime lastUpdated;

  WeatherModel({
    required this.description,
    required this.icon,
    required this.temp,
    required this.tempMax,
    required this.tempMin,
    required this.name,
    required this.country,
    required this.lastUpdated,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    final weather = json['weather'][0];
    final main = json['main'];

    return WeatherModel(
      description: weather['description'],
      icon: weather['icon'],
      temp: main['temp'],
      tempMax: main['temp_max'],
      tempMin: main['temp_min'],
      name: '',
      country: '',
      lastUpdated: DateTime.now(),
    );
  }

  factory WeatherModel.initial() => WeatherModel(
    description: '',
    icon: '',
    temp: 100.0,
    tempMax: 100.0,
    tempMin: 100.0,
    name: '',
    country: '',
    lastUpdated: DateTime(2000),
  );

  WeatherModel copyWith({
    String? description,
    String? icon,
    double? temp,
    double? tempMax,
    double? tempMin,
    String? name,
    String? country,
    DateTime? lastUpdated,
  }) {
    return WeatherModel(
      description: description ?? this.description,
      icon: icon ?? this.icon,
      temp: temp ?? this.temp,
      tempMax: tempMax ?? this.tempMax,
      tempMin: tempMin ?? this.tempMin,
      name: name ?? this.name,
      country: country ?? this.country,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }

  @override
  String toString() {
    return 'WeatherModel{description: $description, icon: $icon, temp:$temp, tempMax: $tempMax, tempMin: $tempMin, name: $name, country: $country, lastUpdated: $lastUpdated}';
  }

  @override
  List<Object> get props => [
    description,
    icon,
    temp,
    tempMax,
    tempMin,
    name,
    country,
    lastUpdated,
  ];
}
