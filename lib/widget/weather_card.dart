import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';

import '../model/weather_model.dart';

class WeatherCard extends StatelessWidget {
  final Weather weather;
  const WeatherCard({super.key, required this.weather});

  String formatTime(int timestamp) {
    final date = DateTime.fromMillisecondsSinceEpoch(timestamp * 1000);
    return DateFormat('hh:mm a').format(date);
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          margin: EdgeInsets.all(16),
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Color.fromARGB(113, 255, 255, 255),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              //Lottie.asset
              _getWeatherAnimation(weather.description.toLowerCase()),


              // (
              //   weather.description.contains('rain')
              //       ? 'assets/rain.json'
              //       : weather.description.contains('clear')
              //       ? 'assets/sunny.json'
              //       //     :  weather.description.contains('clear')
              //       : 'assets/sunny.json',
              //
              //   height: 150,
              //   width: 150,
              // ),

              Text(
                weather.cityName,
                style: Theme.of(context).textTheme.headlineSmall,
              ),

              SizedBox(height: 10),

              //idhr degree nishn ga a
              Text(
                '${weather.temperature.toStringAsFixed(1)}°C',
                style: Theme.of(
                  context,
                ).textTheme.displaySmall?.copyWith(fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 10),

              Text(
                weather.description,
                style: Theme.of(context).textTheme.titleMedium,
              ),

              SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text(
                    'Humidity: ${weather.humidity}%',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),

                  Text(
                    'WindSpeed: ${weather.windSpeed} m/s ',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,

              ),

              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      Icon(Icons.wb_sunny_outlined, color: Colors.orange),
                      Text(
                        'Sunrise',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),

                      Text(
                        formatTime(weather.sunrise),
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),

                  Column(
                    children: [
                      Icon(Icons.nights_stay_outlined, color: Colors.purple),
                      Text(
                        'Sunset',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),

                      Text(
                        formatTime(weather.sunset),
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
  // Helper method to get the right animation with error handling
  Widget _getWeatherAnimation(String description) {
    try {
      if (description.contains('rain')) {
        return Lottie.asset('assets/rain.json',
            height: 150, width: 150,
            errorBuilder: (context, error, stackTrace) {
              return _buildPlaceholderIcon(Icons.water_drop, Colors.blue);
            }
            );
      } else if (description.contains('clear')) {
        return Lottie.asset('assets/sunny.json',
            height: 150, width: 150,
            errorBuilder: (context, error, stackTrace) {
              return _buildPlaceholderIcon(Icons.wb_sunny, Colors.orange);
            });
      } else if (description.contains('cloud')) {
        return Lottie.asset('assets/cloudy.json',
            height: 150, width: 150,
            errorBuilder: (context, error, stackTrace) {
              return _buildPlaceholderIcon(Icons.cloud, Colors.grey);
            });
      } else if (description.contains('snow')) {
        return Lottie.asset('assets/snowfall.json',
            height: 150, width: 150,
            errorBuilder: (context, error, stackTrace) {
              return _buildPlaceholderIcon(Icons.ac_unit, Colors.white);
            });
      } else {
        return Lottie.asset('assets/sunny.json',
            height: 150, width: 150,
            errorBuilder: (context, error, stackTrace) {
              return _buildPlaceholderIcon(Icons.wb_sunny, Colors.orange);
            });
      }
    } catch (e) {
      return _buildPlaceholderIcon(Icons.wb_sunny, Colors.orange);
    }
  }

  // Fallback widget if Lottie animation fails to load
  Widget _buildPlaceholderIcon(IconData icon, Color color) {
    return Icon(icon, size: 80, color: color);
  }
}


  // ✅ ADD THIS HELPER METHOD FOR WEATHER ANIMATIONS
//   Widget _getWeatherAnimation(String description) {
//     if (description.contains('rain')) {
//       return Lottie.asset('assets/rain.json', height: 150, width: 150);
//     } else if (description.contains('clear')) {
//       return Lottie.asset('assets/sunny.json', height: 150, width: 150);
//     } else if (description.contains('cloud')) {
//       return Lottie.asset('assets/cloudy.json', height: 150, width: 150);
//     } else if (description.contains('snow')) {
//       return Lottie.asset('assets/snowfall.json', height: 150, width: 150);
//     } else {
//       return Lottie.asset('assets/sunny.json', height: 150, width: 150);
//     }
//   }
// }


