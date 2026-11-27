// Problem: child is red. Fix it with a switch this time.
// Fix: Convert the if conditions to switch statement outside of return, use a Icon variable to catch the status change and use that to display
//
// switch (weather) {
//   case Weather.sunny:
//     ...
//   case Weather.cloudy:
//     ...
// }

import 'package:flutter/material.dart';

enum Weather { sunny, cloudy, rainy }

class WeatherIcon extends StatelessWidget {
  const WeatherIcon({super.key, required this.weather});

  final Weather weather;

  @override
  Widget build(BuildContext context) {
    Icon icons;

    switch (weather) {
      case Weather.sunny:
        icons = Icon(Icons.wb_sunny);
      break;
      case Weather.cloudy:
        icons = Icon(Icons.cloud);
      break;
      case Weather.rainy:
        icons = Icon(Icons.umbrella);
      break;
    }

    return Center(
      child: icons
    );
  }
}
