import 'package:flutter/material.dart';

class CarModel {
  final String name;
  final String brand;
  final String category;
  final int pricePerDay;
  final String location;
  final int seats;
  final int power;
  final String acceleration;
  final String transmission;
  final String fuelType;
  final String imageUrl;
  final Color carColor;
  final IconData categoryIcon;
  final List<String> features;

  const CarModel({
    required this.name,
    required this.brand,
    required this.category,
    required this.pricePerDay,
    required this.location,
    required this.seats,
    required this.power,
    required this.acceleration,
    required this.transmission,
    required this.fuelType,
    required this.imageUrl,
    required this.carColor,
    required this.categoryIcon,
    required this.features,
  });
}
