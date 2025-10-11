import 'package:flutter/material.dart';
import 'package:hava_durumu_app/models/city.dart';

class WeatherScreen extends StatelessWidget {
  final City city;

  const WeatherScreen({super.key, required this.city});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF3B82F6), Color(0xFF6C63FF), Color(0xFF9C8CFC)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: Text(
            '${city.name} Hava Durumu',
            style: const TextStyle(color: Colors.white),
          ),
          centerTitle: true,
        ),
        body: Center(
          child: Text(
            'Burada ${city.name} için hava durumu gösterilecek.',
            style: const TextStyle(
              fontSize: 20,
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
