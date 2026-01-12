import 'package:flutter/material.dart';
import 'services/weather_service.dart';
import 'models/weather.dart';

void main() => runApp(const ProfessionalWeatherApp());

class ProfessionalWeatherApp extends StatelessWidget {
  const ProfessionalWeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(useMaterial3: true).copyWith(
        colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.lightBlueAccent, brightness: Brightness.dark),
      ),
      home: const WeatherScreen(),
    );
  }
}

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final _controller = TextEditingController();
  Weather? _weather;
  bool _isLoading = false;
  String? _error;

  void _search() async {
    final input = _controller.text.trim();
    if (input.isEmpty) return;

    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final weather = await WeatherService.getWeather(input);
      setState(() {
        _weather = weather;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString().replaceFirst('Exception: ', '');
        _isLoading = false;
      });
    }
  }

  IconData _getWeatherIcon(String condition) {
    switch (condition.toLowerCase()) {
      case 'clouds':
        return Icons.cloud;
      case 'rain':
        return Icons.beach_access;
      case 'clear':
        return Icons.wb_sunny;
      case 'thunderstorm':
        return Icons.flash_on;
      case 'drizzle':
        return Icons.umbrella;
      default:
        return Icons.wb_cloudy;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF2193b0), Color(0xFF6dd5ed)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              children: [
                const SizedBox(height: 20),

                // --- NEW APP LOGO SECTION ---
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.wb_twilight, color: Colors.white, size: 30),
                    ),
                    const SizedBox(width: 10),
                    const Text(
                      "SKYCAST",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                // ----------------------------

                const SizedBox(height: 30),

                TextField(
                  controller: _controller,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: "Search city...",
                    hintStyle: const TextStyle(color: Colors.white70),
                    filled: true,
                    fillColor: Colors.white.withOpacity(0.2),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide.none,
                    ),
                    prefixIcon: const Icon(Icons.search, color: Colors.white),
                  ),
                  onSubmitted: (_) => _search(),
                ),

                const Spacer(),

                if (_isLoading)
                  const CircularProgressIndicator(color: Colors.white)
                else if (_error != null)
                  Text(_error!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          color: Colors.orangeAccent, fontSize: 18))
                else if (_weather != null) ...[
                    Text(
                      _weather!.city.toUpperCase(),
                      style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w300,
                          letterSpacing: 4),
                    ),

                    const SizedBox(height: 20),

                    // Dynamic Weather Logo (The Main Hero Logo)
                    Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 20,
                            spreadRadius: 5,
                          )
                        ],
                      ),
                      child: Icon(
                        _getWeatherIcon(_weather!.description),
                        size: 140, // Increased size for logo effect
                        color: Colors.white,
                      ),
                    ),

                    const SizedBox(height: 20),

                    Text(
                      "${_weather!.temperature.round()}°",
                      style: const TextStyle(
                          fontSize: 90, fontWeight: FontWeight.bold),
                    ),

                    Text(
                      _weather!.description.toUpperCase(),
                      style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w300,
                          letterSpacing: 2),
                    ),
                  ]
                  else ...[
                      // Welcome Logo when no weather is searched yet
                      Icon(
                        Icons.cloud_queue,
                        size: 100,
                        color: Colors.white.withOpacity(0.5),
                      ),
                      const SizedBox(height: 10),
                      const Text("Search a city to begin"),
                    ],

                const Spacer(flex: 2),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
