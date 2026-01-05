import 'package:flutter/material.dart';

class ResultPage extends StatelessWidget {
  const ResultPage({super.key, required this.maxAcceleration});

  final double maxAcceleration;

  static const double _gravity = 9.80665;

  static const List<_PunchRank> _punchRanks = [
    _PunchRank(thresholdG: 75, name: '神速パンチ'),
    _PunchRank(thresholdG: 60, name: '超速パンチ'),
    _PunchRank(thresholdG: 45, name: '達人パンチ'),
    _PunchRank(thresholdG: 35, name: '強力パンチ'),
    _PunchRank(thresholdG: 25, name: '怒りのパンチ'),
    _PunchRank(thresholdG: 20, name: '普通パンチ'),
    _PunchRank(thresholdG: 15, name: '練習パンチ'),
    _PunchRank(thresholdG: 10, name: 'へなちょこパンチ'),
    _PunchRank(thresholdG: 5, name: '猫パンチ'),
    _PunchRank(thresholdG: 0, name: 'そよ風パンチ'),
  ];

  String _resolvePunchName(double gValue) {
    for (final rank in _punchRanks) {
      if (gValue >= rank.thresholdG) return rank.name;
    }
    return _punchRanks.last.name;
  }

  @override
  Widget build(BuildContext context) {
    final double gValue = maxAcceleration / _gravity;
    final String punchName = _resolvePunchName(gValue);

    return Scaffold(
      body: Center(
        child: Column(
          children: [
            const Spacer(flex: 6),
            const Text(
              '測定結果',
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
            Text(
              punchName,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Text(
              '最大加速度: ${gValue.toStringAsFixed(1)} G',
              style: const TextStyle(fontSize: 22),
            ),
            const Spacer(flex: 1),
            FloatingActionButton.large(
              onPressed: () {
                Navigator.of(context).popUntil((route) => route.isFirst);
              },
              child: const Icon(Icons.arrow_back, size: 48),
            ),
            const Spacer(flex: 5),
          ],
        ),
      ),
    );
  }
}

class _PunchRank {
  const _PunchRank({required this.thresholdG, required this.name});
  final double thresholdG; // このG以上で適用
  final String name;
}
