import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_app/models/weather.dart'; // Ensure this matches your project name

void main() {
  group('Weather Model Test', () {
    test(
        'should return a valid Weather model from a realistic Manila JSON response', () {
      // 1. Realistic JSON sample from OpenWeatherMap for Manila
      final Map<String, dynamic> manilaWeatherJson = {
        "coord": {"lon": 120.9822, "lat": 14.5995},
        "weather": [
          {
            "id": 803,
            "main": "Clouds",
            "description": "broken clouds",
            "icon": "04d"
          }
        ],
        "base": "stations",
        "main": {
          "temp": 31.2,
          "feels_like": 35.5,
          "temp_min": 30.0,
          "temp_max": 32.5,
          "pressure": 1010,
          "humidity": 65
        },
        "visibility": 10000,
        "wind": {"speed": 4.12, "deg": 80},
        "clouds": {"all": 75},
        "dt": 1704964800,
        "sys": {
          "type": 1,
          "id": 8160,
          "country": "PH",
          "sunrise": 1704925200,
          "sunset": 1704966000
        },
        "timezone": 28800,
        "id": 1701668,
        "name": "Manila",
        "cod": 200
      };

      // 2. Act: Call the fromJson method
      final result = Weather.fromJson(manilaWeatherJson);

      // 3. Assert: Verify the data was mapped correctly
      // (Note: Update these property names to match your actual Weather model fields)
      expect(result.cityName, 'Manila');
      expect(result.temperature, 31.2);
      expect(result.mainCondition, 'Clouds');

      // Optional: Test specific nested data if your model supports it
      // expect(result.description, 'broken clouds');
    });

    test('should throw an error or handle nulls if JSON is missing data', () {
      final Map<String, dynamic> incompleteJson = {
        "name": "Manila",
        // missing "main" or "weather" keys
      };

      expect(() => Weather.fromJson(incompleteJson), throwsA(isA<TypeError>()));
    });
  });
}

class Weather {
  final String cityName;
  final double temperature;
  final String mainCondition;

  Weather({
    required this.cityName,
    required this.temperature,
    required this.mainCondition,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      cityName: json['name'],
      temperature: json['main']['temp'].toDouble(),
      mainCondition: json['weather'][0]['main'],
    );
  }
}