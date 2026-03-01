import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'usage_model.dart';

class UsageProvider extends ChangeNotifier {
  final Map<WaterActivity, double> _counts = {};
  bool newCistern = false;
  bool geyserOn = true;
  double showerMinutes = 10;
  double gardenMinutes = 0;

  UsageProvider() {
    for (var activity in WaterActivity.values) {
      _counts[activity] = 0;
    }
    _load();
  }

  double getCount(WaterActivity a) {
    return _counts[a] ?? 0;
  }

  void setCount(WaterActivity a, double value) {
    _counts[a] = value;
    notifyListeners();
  }

  void increment(WaterActivity a) {
    _counts[a] = (_counts[a] ?? 0) + 1;
    notifyListeners();
  }

  void decrement(WaterActivity a) {
    _counts[a] = (_counts[a] ?? 0) - 1;
    if (_counts[a]! < 0) _counts[a] = 0;
    notifyListeners();
  }

  double get totalLitres {
    double total = 0;
    _counts.forEach((a, count) {
      double litres = a.litresPerUse * count;
      if (a == WaterActivity.toiletFlush && newCistern) litres = 4.5 * count;
      if (a == WaterActivity.shower) litres = showerMinutes * 6; //6L per min
      if (a == WaterActivity.gardenHose) litres = gardenMinutes * 15;
      if (a == WaterActivity.geyser && !geyserOn) litres = 0;
      total += litres;
    });
    return total;
  }

  // persistence
  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    for (var a in WaterActivity.values) {
      _counts[a] = prefs.getDouble(a.toString()) ?? 0;
    }
    newCistern = prefs.getBool('newCistern') ?? false;
    geyserOn = prefs.getBool('geyserOn') ?? true;
    showerMinutes = prefs.getDouble('showerMinutes') ?? 10;
    gardenMinutes = prefs.getDouble('gardenMinutes') ?? 0;
    notifyListeners();
  }

  Future<void> save() async {
    final prefs = await SharedPreferences.getInstance();
    for (var a in WaterActivity.values) {
      prefs.setDouble(a.toString(), _counts[a] ?? 0);
    }
    prefs.setBool('newCistern', newCistern);
    prefs.setBool('geyserOn', geyserOn);
    prefs.setDouble('showerMinutes', showerMinutes);
    prefs.setDouble('gardenMinutes', gardenMinutes);
  }
}
