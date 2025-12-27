import 'package:flutter/material.dart';

class CarSelectionModel {
  final String title;
  final String subTitle;
  final IconData icon;
  final String fare;

  CarSelectionModel({
    required this.title,
    required this.subTitle,
    required this.icon,
    required this.fare,
  });
}
