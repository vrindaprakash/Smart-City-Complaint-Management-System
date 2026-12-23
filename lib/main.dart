import 'package:flutter/material.dart';
import 'screens/auth/login_screen.dart';

void main() {
runApp(const SmartCityApp());
}

class SmartCityApp extends StatelessWidget {
const SmartCityApp({super.key});

@override
Widget build(BuildContext context) {
return MaterialApp(
debugShowCheckedModeBanner: false,
title: 'SmartCity',
theme: ThemeData(
useMaterial3: true,
fontFamily: 'Arial',
),
home: const LoginScreen(),
);
}
}
