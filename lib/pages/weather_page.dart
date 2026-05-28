import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:weather/widgets/info_card.dart';
import '../services/weather_sevice.dart';
import '../models/weather_model.dart';

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  
  Weather? _weather;
  bool _isLoading = false;

  Future <void> _getWeather(String city) async {
    setState(() => _isLoading = true);
    try {
      final service = WeatherService(
        apiKey: "994f7d24db0537a54f5bcf6c16c4ff88"
        );
      final weather = await service.fetchWeather(city);
      setState(() => _weather = weather);
    } catch (e) {
      setState(()
        => _weather = null);
    } finally {
      setState(() => _isLoading = false);
    }
  }

  String getAnimation () {
    final main = _weather?.mainCondition.toLowerCase()??"";
    switch (main) {
      case "clouds":
        return "assets/icons/cloudy.json";
      case "rain":
        return "assets/icons/rainy.json";
      case "clear":
        return "assets/icons/sunny.json";
      case "thunderstorm":
        return "assets/icons/storm.json";
      case "snow":
        return "assets/icons/snowy.json";
      case "fog":
        return "assets/icons/foggy.json";
      default:
        return "assets/icons/sunny.json";
    }
  }

  LinearGradient getBackgroundGradient() {
    final condition = _weather?.mainCondition.toLowerCase();
    switch (condition) {
      case "clear":
        return const LinearGradient(
          colors: [Color(0xFF2193b0), Color(0xFF6dd5ed)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        );
      case "clouds":
        return LinearGradient(
          colors: [Colors.blueGrey.shade300, Colors.blueGrey.shade100],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        );
      case "rain":
        return LinearGradient(
          colors: [Colors.indigo.shade800, Colors.blueGrey.shade600],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        );
      case "thunderstorm":
        return const LinearGradient(
          colors: [Color(0xFF373B44), Color(0xFF4286f4)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        );
      case "snow":
        return const LinearGradient(
          colors: [Colors.white, Colors.blueAccent],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        );
      case "mist":
      case "fog":
      case "haze":
        return LinearGradient(
          colors: [Colors.grey.shade400, Colors.grey.shade200],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        );
      default:
        return const LinearGradient(
          colors: [Colors.grey, Colors.white],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        );
    }
  }

  @override
    Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: Container(
        decoration: BoxDecoration(
          gradient: getBackgroundGradient(),
        ),
        child: Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  //search bar
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.2),
                          blurRadius: 8,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: TextField(
                      onSubmitted: (value) {
                        if (value.isNotEmpty) {
                          _getWeather(value);
                        }
                      },
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w500,
                        fontSize: 16,

                      ),
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.search, color: Colors.grey),
                        hintText: "Search City...",
                        hintStyle: GoogleFonts.poppins(
                          color: Colors.grey.shade400),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.only(top: 11)
                      ),
                    ),
                  ),
                  SizedBox(height: 60),
                  //City Name
                  Text(
                    _weather?.cityName ?? "Location Not Found",
                    style: GoogleFonts.poppins(
                      fontSize: 40,
                      height: 1.2,
                      wordSpacing: 0.25,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 20),
                  SizedBox(
                    height: 220,
                    width: 220,
                    child: Lottie.asset(getAnimation()),
                  ),
                  SizedBox(height: 15),
                  Text(
                    "${_weather?.temperature.round() ?? ""}°",
                    style: GoogleFonts.poppins(
                      fontSize: 60,
                      height: 1,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    _weather?.mainCondition ?? "--",
                    style: GoogleFonts.poppins(
                      fontSize: 30,
                      color: Colors.grey.shade600,
                      height: 1.2,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InfoCard(
                        icon: Icons.water_drop,
                        iconColor: Colors.blue,
                        textValue: _weather != null
                          ? "${_weather!.humidity}%"
                          : "--",
                        textLabel: "Humidity",
                        valueFontSize: 14,
                        labelFontSize: 14,
                      ),
                      InfoCard(
                        icon: Icons.air,
                        iconColor: Colors.green,
                        textValue: _weather != null
                          ? "${_weather!.windSpeed}km/h"
                          : "--",
                        textLabel: "Wind",
                        valueFontSize: 14,
                        labelFontSize: 14,
                      ),
                      InfoCard(
                        icon: Icons.thermostat,
                        iconColor: Colors.red,
                        textValue: _weather != null
                          ? "${_weather!.feelsLike}"
                          : "--",
                        textLabel: "Feels Like",
                        valueFontSize: 14,
                        labelFontSize: 14,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}