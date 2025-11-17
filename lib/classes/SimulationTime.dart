import 'dart:async';
import 'package:flutter/foundation.dart';

class SimulationClass {
  late int hours;
  late int minutes;
  late int stepSize;
  late int stepRate;

  bool isRunning = false;


  SimulationClass(int hours, int minutes, int stepSize, int stepRate) {
    this.hours = hours;
    this.minutes = minutes;
    this.stepSize = stepSize;
    this.stepRate = stepRate;
  }

  void start() {
    isRunning = true;
  }

  void pause() {
    isRunning = false;
  }

  void resume() {
    isRunning = true;
  }

  void incrementTime() {
    minutes += stepSize;
  }

  void decrementTime() {
    minutes -= stepSize;
  }

  void setTime(int hours, int minutes) {
    this.hours = hours;
    this.minutes = minutes;
  }

}

class TimeService extends ChangeNotifier {

  int seconds = 0;
  late Timer _timer;

  TimeService() {
  _timer = Timer.periodic(Duration(seconds: 1), (_) {
    seconds++;
    _updateBackend();
    });
  }
  void _updateBackend() {

  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

}