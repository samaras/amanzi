import 'package:flutter/material.dart';

enum WaterActivity {
  drinkingGlass,
  coffeeMaker,
  laundry,
  toiletFlush,
  shower,
  bath,
  geyser,
  cooking,
  gardenHose,
  carWash,
  dishwasher,
}

extension WaterActivityProps on WaterActivity {
  String get name {
    switch (this) {
      case WaterActivity.drinkingGlass:
        return 'Drinking glass';
      case WaterActivity.coffeeMaker:
        return 'Coffee/tea';
      case WaterActivity.laundry:
        return 'Laundry';
      case WaterActivity.toiletFlush:
        return 'Toilet flush';
      case WaterActivity.shower:
        return 'Shower';
      case WaterActivity.bath:
        return 'Bath';
      case WaterActivity.geyser:
        return 'Geyser';
      case WaterActivity.cooking:
        return 'Cooking';
      case WaterActivity.gardenHose:
        return 'Garden hose';
      case WaterActivity.carWash:
        return 'Car wash';
      case WaterActivity.dishwasher:
        return 'Dishwasher';
    }
  }

  IconData get icon {
    switch (this) {
      case WaterActivity.drinkingGlass:
        return Icons.local_drink;
      case WaterActivity.coffeeMaker:
        return Icons.coffee;
      case WaterActivity.laundry:
        return Icons.local_laundry_service;
      case WaterActivity.toiletFlush:
        return Icons.wc;
      case WaterActivity.shower:
        return Icons.shower;
      case WaterActivity.bath:
        return Icons.bathtub;
      case WaterActivity.geyser:
        return Icons.ac_unit;
      case WaterActivity.cooking:
        return Icons.restaurant;
      case WaterActivity.gardenHose:
        return Icons.grass;
      case WaterActivity.carWash:
        return Icons.car_repair;
      case WaterActivity.dishwasher:
        return Icons.kitchen;
    }
  }

  double get litresPerUse {
    switch (this) {
      case WaterActivity.drinkingGlass:
        return 0.25;
      case WaterActivity.coffeeMaker:
        return 0.6;
      case WaterActivity.laundry:
        return 50;
      case WaterActivity.toiletFlush:
        return 9; // will adjust if new cistern
      case WaterActivity.shower:
        return 60;
      case WaterActivity.bath:
        return 150;
      case WaterActivity.geyser:
        return 50;
      case WaterActivity.cooking:
        return 8;
      case WaterActivity.gardenHose:
        return 15; // per minute: multiply later
      case WaterActivity.carWash:
        return 200;
      case WaterActivity.dishwasher:
        return 15;
    }
  }

  String get description {
    switch (this) {
      case WaterActivity.drinkingGlass:
        return 'Single glass of water';
      case WaterActivity.coffeeMaker:
        return 'One cup of coffee or tea';
      case WaterActivity.laundry:
        return 'One laundry load';
      case WaterActivity.toiletFlush:
        return 'Old cistern (9L)';
      case WaterActivity.shower:
        return 'Approx. 10 minutes';
      case WaterActivity.bath:
        return 'Full bath';
      case WaterActivity.geyser:
        return 'Daily usage estimate';
      case WaterActivity.cooking:
        return 'Cooking and washing';
      case WaterActivity.gardenHose:
        return 'Per minute';
      case WaterActivity.carWash:
        return 'One car wash';
      case WaterActivity.dishwasher:
        return 'One dishwasher run';
    }
  }
}
