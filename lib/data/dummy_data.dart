import 'package:fl_chart/fl_chart.dart';

class DummyData {
  // ECG points mimicking a single cardiac cycle
  // [0,0],[1,0],[2,0.1],[3,0.3],[4,1.8],[5,0.2],[6,-0.4],[7,0.1],[8,0.5],[9,0.4],[10,0],[11,0]
  static const List<double> ecgCycleValues = [
    0.0, 0.0, 0.0, 0.1, 0.3, 1.8, 0.2, -0.4, 0.1, 0.5, 0.4, 0.0, 0.0, 0.0,
    0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0,
  ];

  static final List<FlSpot> initialEcgData = List.generate(
    40,
    (index) => FlSpot(index.toDouble(), ecgCycleValues[index % ecgCycleValues.length]),
  );

  static const List<double> bpSystolic = [
    160, 165, 168, 172, 170, 175, 178, 176, 174, 172, 175, 178, 176, 178, 178, 178
  ];

  static const List<double> bpDiastolic = [
    110, 112, 115, 118, 120, 122, 125, 128, 126, 124, 126, 130, 128, 132, 133, 133
  ];

  static const List<double> tempValues = [
    36.1, 36.2, 36.3, 36.5, 36.6, 36.6, 36.5, 36.4, 36.3, 36.2
  ];

  static final List<FlSpot> tempCurveData = List.generate(
    tempValues.length,
    (i) => FlSpot(i.toDouble(), tempValues[i]),
  );
}
