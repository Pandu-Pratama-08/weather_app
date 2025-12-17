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

  @override
    Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SafeArea(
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
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.search, color: Colors.grey),
                        hintText: "Search City...",
                        hintStyle: GoogleFonts.poppins(color: Colors.grey.shade400),
                        border: InputBorder.none,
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
                    child: Lottie.asset("assets/icons/snowy.json"),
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