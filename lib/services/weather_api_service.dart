import 'dart:convert';

import 'package:bl_weather_app/constants/constant.dart';
import 'package:bl_weather_app/exceptions/weather_exception.dart';
import 'package:bl_weather_app/models/geocoding_model.dart';
import 'package:bl_weather_app/models/weather_model.dart';
import 'package:bl_weather_app/services/http_error_handler.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

class WeatherApiService {
  final http.Client httpClient;

  WeatherApiService({required this.httpClient});

  Future<GeocodingModel> getGeoCoding(String city) async {
    final Uri uri = Uri(
      scheme: 'https',
      host: apiHostKey,
      path: '/geo/1.0/direct',
      queryParameters: {
        'q': city,
        'limit': limitKey,
        'appid': dotenv.env['appId'],
      },
    );

    try {
      final response = await httpClient.get(uri);
      if (response.statusCode != 200) {
        throw httpErrorHandler(response);
      } else {
        final responseBody = jsonDecode(response.body);
        if (responseBody.isEmpty) {
          throw WeatherException("can not get location of $city");
        } else {
          final data = GeocodingModel.fromJson(responseBody);
          return data;
        }
      }
    } catch (e) {
      rethrow;
    }


  }

  Future<WeatherModel> getWeather(GeocodingModel geocodingModel){
    final Uri uri = Uri(
      scheme: 'https',
      host: apiHostKey,
      path: '/data/2.5/weather',
      queryParameters: {
        'lat': "${geocodingModel.lat}",
        'lon' : "${geocodingModel.lon}",
         'units' : unitKey,
        'appid': dotenv.env['appId'],
      },
    );
    try{
       final 
    }catch(e){};
  }
}
