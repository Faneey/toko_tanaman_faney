/*
  Nama: Zilfany
  NRP: 992024007
  Studi Kasus: Tanaman
  Tanggal Ujian: 22 September 2024
*/

import 'package:flutter/material.dart';
import 'package:uts_praktikum/home.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'UTS',
      theme: ThemeData(
        primarySwatch: Colors.blueGrey,
      ),
      home: SplashScreen());
  }
}