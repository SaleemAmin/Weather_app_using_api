import 'package:flutter/material.dart';
import 'package:weather_api/screens/home_screen.dart';

void main() {
  runApp(MaterialApp(

    debugShowCheckedModeBanner: false,
title: "Weather App",
  theme: ThemeData(primarySwatch: Colors.blue),
home: HomeScreen(),

  )


  );
}

