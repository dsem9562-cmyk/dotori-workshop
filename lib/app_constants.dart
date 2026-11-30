import 'package:flutter/material.dart';

const ivory = Color(0xFFFBF9F3);
const brown = Color(0xFF432E20);
const olive = Color(0xFF70783E);
const line = Color(0xFFE2DACC);
const soft = Color(0xFFEFEFDF);

ThemeData dotoriTheme() => ThemeData(
  useMaterial3: true,
  scaffoldBackgroundColor: ivory,
  colorScheme: ColorScheme.fromSeed(seedColor: olive, primary: olive, surface: ivory),
  textTheme: const TextTheme(
    bodyMedium: TextStyle(color: brown, fontSize: 14, height: 1.6),
    titleLarge: TextStyle(color: brown, fontSize: 23, fontWeight: FontWeight.w700),
  ),
  appBarTheme: const AppBarTheme(backgroundColor: ivory, foregroundColor: brown, centerTitle: false, elevation: 0),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: Colors.white,
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: line)),
    enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: line)),
    contentPadding: const EdgeInsets.all(14),
  ),
);


const generalPrice = 15000;
const customPrice = 20000;
const diyPrice = 30000;
const shippingFee = 2000;
const inkPrice = 2000;
const stampDiameterMm = 45;
