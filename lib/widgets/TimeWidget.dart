import 'package:flutter/material.dart';

class TimeWidget extends StatefulWidget {
  TimeWidget({super.key, required this.hours, required this.minutes});
  int hours;
  int minutes;

  @override
  State<StatefulWidget> createState() => TimeWidgetState();
}

class TimeWidgetState extends State<TimeWidget> {
  TextStyle buttonTextStyle = TextStyle(fontSize: 25, fontWeight: FontWeight.bold, color: Colors.white);

  int? internHour;
  int? internMinute;

  @override
  void initState() {
    internHour = widget.hours;
    internMinute = widget.minutes;
    super.initState();
  }

  void updateHours() {
    setState(() {

    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _playButton(),
          _pauseButton(),
          _clockWidget(internHour!, internMinute!),
          _backwardStep(),
          _forwardStep()
        ],
      ),
    );
  }

  Widget _playButton() {
    return IconButton(
        icon: Icon(Icons.play_arrow),
        iconSize: 50,
        color: Colors.green,
        onPressed: () {},
        tooltip: "Play",
    );
  }

  Widget _pauseButton() {
    return IconButton(
      icon: Icon(Icons.pause),
      iconSize: 50,
      color: Colors.red,
      onPressed: () {},
      tooltip: "Pause",
    );
  }

  Widget _forwardStep() {
    return IconButton(
      icon: Icon(Icons.keyboard_double_arrow_right),
      iconSize: 50,
      color: Colors.blue,
      onPressed: () {},
      tooltip: "Forward Step",
    );
  }

  Widget _backwardStep() {
    return IconButton(
      icon: Icon(Icons.keyboard_double_arrow_left),
      iconSize: 50,
      color: Colors.blue,
      onPressed: () {},
      tooltip: "Backward Step",
    );
  }

  Widget _clockWidget(int hours, int minutes) {
    TextStyle clockTextStyle = TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.white);


    return Container(
      width: 200,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(hours.toString().padLeft(2,"0"), style: clockTextStyle),
          Text(":", style: clockTextStyle),
          Text(minutes.toString().padLeft(2,"0"), style: clockTextStyle),
        ],
      ),
    );
  }

}