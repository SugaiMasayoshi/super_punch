import 'package:flutter/material.dart';
import 'package:super_punch/measure_page.dart';
import 'package:super_punch/result_page.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Builder(
        builder: (context) {
          return Scaffold(
            body: Center(
              child: Column(
                children: [
                  Spacer(flex: 6),
                  Text(
                    'パンチ測定',
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                  ),
                  Spacer(flex: 1),
                  FloatingActionButton.large(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) {
                            return const MeasurePage();
                          },
                        ),
                      );
                    },
                    child: Icon(Icons.sports_mma, size: 48),
                  ),
                  Spacer(flex: 5),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
