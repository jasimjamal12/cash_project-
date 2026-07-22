import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;


class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final String apiKey = "f6ec40db4bce960c9e460953b6887368";
  final TextEditingController cityController =
  TextEditingController(text: "Lahore");

  String cityName = "Lahore";
  String temp = "--";
  String feelsLike = "--";
  String description = "Search for a city";
  String humidity = "--";
  String windSpeed = "--";
  String iconCode = "";
  bool isLoading = false;

  Future<void> getWeather(String city) async {
    final query = city.trim();
    if (query.isEmpty) return;

    setState(() {
      isLoading = true;
    });

    final url = Uri.parse(
      "https://api.openweathermap.org/data/2.5/weather?q=${Uri.encodeComponent(query)}&appid=$apiKey&units=metric",
    );

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);

        if (mounted) {
          setState(() {
            cityName = data["name"]?.toString() ?? query;
            if (data["main"] != null) {
              temp = "${(data["main"]["temp"] as num).round()}°";
              feelsLike = "${(data["main"]["feels_like"] as num).round()}°C";
              humidity = "${data["main"]["humidity"]}%";
            }
            if (data["weather"] != null &&
                (data["weather"] as List).isNotEmpty) {
              description =
                  data["weather"][0]["description"]?.toString() ?? "";
              iconCode = data["weather"][0]["icon"]?.toString() ?? "";
            }
            if (data["wind"] != null) {
              windSpeed = "${data["wind"]["speed"]} m/s";
            }
          });
        }
      } else {
        if (mounted) {
          _showSnackBar("City not found! Please try again.");
        }
      }
    } catch (e) {
      if (mounted) {
        _showSnackBar("Connection error. Please check your internet.");
      }
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.redAccent,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getWeather(cityController.text);
    });
  }

  @override
  void dispose() {
    cityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1C2E),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
          child: Column(
            children: [
              // Search Input Bar
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                decoration: BoxDecoration(
                  color: Colors.white10,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: TextField(
                  controller: cityController,
                  style: const TextStyle(color: Colors.white),
                  textInputAction: TextInputAction.search,
                  onSubmitted: (value) => getWeather(value),
                  decoration: InputDecoration(
                    hintText: "Search city...",
                    hintStyle: const TextStyle(color: Colors.white54),
                    border: InputBorder.none,
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.search, color: Colors.white70),
                      onPressed: () => getWeather(cityController.text),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Main Display Area
              Expanded(
                child: isLoading
                    ? const Center(
                  child: CircularProgressIndicator(color: Colors.white),
                )
                    : SingleChildScrollView(
                  child: Column(
                    children: [
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.location_on,
                            color: Colors.lightBlueAccent,
                            size: 28,
                          ),
                          const SizedBox(width: 8),
                          Flexible(
                            child: Text(
                              cityName,
                              style: const TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      if (iconCode.isNotEmpty)
                        Image.network(
                          "https://openweathermap.org/img/wn/$iconCode@4x.png",
                          height: 130,
                          errorBuilder: (_, __, ___) => const Icon(
                            Icons.wb_sunny,
                            size: 80,
                            color: Colors.amber,
                          ),
                        ),
                      Text(
                        temp,
                        style: const TextStyle(
                          fontSize: 72,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        description.toUpperCase(),
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.lightBlueAccent,
                          letterSpacing: 1.2,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 30),

                      // Weather Cards
                      Row(
                        children: [
                          Expanded(
                            child: _buildCard(
                              "Feels Like",
                              feelsLike,
                              Icons.thermostat,
                              Colors.orangeAccent,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: _buildCard(
                              "Humidity",
                              humidity,
                              Icons.water_drop,
                              Colors.cyanAccent,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: _buildCard(
                              "Wind",
                              windSpeed,
                              Icons.air,
                              Colors.tealAccent,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCard(
      String title, String value, IconData icon, Color iconColor) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white10,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          Icon(icon, color: iconColor, size: 26),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(fontSize: 11, color: Colors.white54),
          ),
          const SizedBox(height: 4),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}