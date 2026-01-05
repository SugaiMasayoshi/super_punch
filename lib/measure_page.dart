import 'dart:async';

import 'package:dchs_motion_sensors/dchs_motion_sensors.dart';
import 'package:flutter/material.dart';
import 'package:super_punch/result_page.dart';
import 'package:vector_math/vector_math_64.dart' hide Colors;

class MeasurePage extends StatefulWidget {
  const MeasurePage({super.key});

  @override
  State<MeasurePage> createState() => _MeasurePageState();
}

class _MeasurePageState extends State<MeasurePage> {
  double _maxUserAccelerometerMag = 0;
  StreamSubscription<UserAccelerometerEvent>? _userAccelerometerSub;

  @override
  void initState() {
    super.initState();
    motionSensors.userAccelerometerUpdateInterval =
        Duration.microsecondsPerSecond ~/ 200;
    _userAccelerometerSub = motionSensors.userAccelerometer.listen((
      UserAccelerometerEvent event,
    ) {
      final vector = Vector3(event.x, event.y, event.z);
      final magnitude = vector.length;

      if (magnitude > _maxUserAccelerometerMag) {
        _maxUserAccelerometerMag = magnitude;
      }
    });
  }

  @override
  void dispose() {
    super.dispose();
    _userAccelerometerSub?.cancel();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            const Spacer(flex: 6),
            const Text(
              '計測中...',
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
            const Spacer(flex: 1),
            FloatingActionButton.large(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) {
                      return ResultPage(
                        maxAcceleration: _maxUserAccelerometerMag,
                      );
                    },
                  ),
                );
              },
              child: const Icon(Icons.arrow_forward_outlined, size: 48),
            ),
            const Spacer(flex: 5),
          ],
        ),
      ),
    );
  }
}
