import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:math' as math;
import 'package:get/get.dart';

///
class MerchantMap extends StatefulWidget {
  ///
  const MerchantMap({Key? key, this.width, this.height}) : super(key: key);

  /// 宽
  final double? width;

  /// 高
  final double? height;

  @override
  _MerchantMapState createState() => _MerchantMapState();
}

class _MerchantMapState extends State<MerchantMap> {
  String jsonData = "";

  final offset = Offset.zero.obs;

  final scale = 1.0.obs;
  double _scale = 1.0;

  final point = Offset.zero.obs;

  Offset lastOffset = Offset.zero;

  double maxScale = 2;

  @override
  void initState() {
    super.initState();

    loadData();
  }

  Future<void> loadData() async {
    jsonData = await rootBundle.loadString("assets/json/data.json");
    setState(() {});
  }

  void setConfig() {
    /// 东西经跨度 63°,南北跨度52
    scale((widget.width ?? MediaQuery.of(context).size.width - 100) / 63);
    _scale = scale.value;

    ///最西端领土73°29'59.79”E，最北端领土53°33′N，124°20′E
    double x = 0, y = 0;
    x = 50 - scale * 74;
    y = (MediaQuery.of(context).size.width - scale * 52) / 2;
    offset(Offset(x, 0));
  }

  @override
  Widget build(BuildContext context) {
    setConfig();
    return jsonData.isNotEmpty ? getMap() : Container();
  }

  Widget getMap() {
    final data = json.decode(jsonData) as Map;
    final List temp = data["features"] as List;

    return ClipRect(
      child: GestureDetector(
        onScaleStart: (ScaleStartDetails e) {
          lastOffset = e.focalPoint;
        },
        onScaleUpdate: (ScaleUpdateDetails e) {
          scale(_scale * e.scale);

          final Offset temp = Offset(
              e.focalPoint.dx - lastOffset.dx, e.focalPoint.dy - lastOffset.dy);
          lastOffset = e.focalPoint;
          point(Offset(point.value.dx + temp.dx, point.value.dy + temp.dy));
          offset(Offset(offset.value.dx + temp.dx, offset.value.dy + temp.dy));
          print(offset);
        },
        onTapUp: (details) {
          point(details.localPosition);
          _scale = scale.value;
        },
        child: Obx(() {
          return CustomPaint(
            size: Size(
              MediaQuery.of(context).size.width,
              MediaQuery.of(context).size.width,
            ),
            painter: MapPaint(
              dataList: temp,
              point: point.value == Offset.zero ? null : point.value,
              scale: scale.value,
              x: offset.value.dx,
              y: offset.value.dy,
            ),
          );
        }),
      ),
    );
  }
}

///
class MapPaint extends CustomPainter {
  ///
  MapPaint({
    required this.dataList,
    this.point,
    required this.scale,
    required this.x,
    required this.y,
  });

  double scale;

  double x;
  double y;

  ///
  List dataList;

  Offset? point;

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = Colors.red
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    final Paint paintFill = Paint()
      ..color = Colors.red[900]!
      ..style = PaintingStyle.fill;

    final paintHeight = Paint()
      ..color = Colors.yellow
      ..style = PaintingStyle.fill;

    List<Path> pathList = [];

    int heightLight = -1;

    for (int j = 0; j < dataList.length; j++) {
      final map = dataList[j] as Map;
      final geometry = map["geometry"] as Map;
      List coordinates = geometry["coordinates"][0] as List;
      if (coordinates.length < 4) {
        coordinates = coordinates[0] as List;
      }

      Path path = Path();
      List temp1 = coordinates[0] as List;
      double x1 = (temp1[0] as num) * scale + x;
      double y1 = size.height - (temp1[1] as num) * scale + y;

      path.moveTo(x1, y1);

      List cList = <List>[];

      cList.add([x1, y1]);

      for (int i = 1; i < coordinates.length; i++) {
        List temp1 = coordinates[i] as List;

        double x1 = (temp1[0] as num) * scale + x;
        double y1 = size.height - (temp1[1] as num) * scale + y;

        path.lineTo(x1, y1);

        cList.add([x1, y1]);
      }

      path.lineTo(x1, y1);

      if (point != null && check(cList) && heightLight == -1) {
        heightLight = j;
      }

      pathList.add(path);
    }
    for (int i = 0; i < pathList.length; i++) {
      canvas.drawPath(pathList[i], paint);
      if (i != heightLight) {
        canvas.drawPath(pathList[i], paintFill);
      } else {
        canvas.drawPath(pathList[i], paintHeight);
      }
    }
  }

  bool check(List coordinates) {
    double x = point!.dx;
    double y = point!.dy;

    int nCross = 0;

    if (coordinates.length < 3) {
      return false;
    }

    for (int i = 0; i < coordinates.length; i++) {
      num x1 = 0, x2 = 0, y1 = 0, y2 = 0;

      List p1 = coordinates[i] as List;
      List p2 = coordinates[(i + 1) % coordinates.length] as List;

      x1 = p1[0] as num;
      y1 = p1[1] as num;
      x2 = p2[0] as num;
      y2 = p2[1] as num;

      if (y1 == y2) {
        continue;
      }
      if (y > math.max(y1, y2)) {
        continue;
      }
      if (y < math.min(y1, y2)) {
        continue;
      }
      final num dx = (y - y1) * (x2 - x1) / (y2 - y1) + x1;
      if (dx > x) {
        nCross++;
      }
    }
    if ((nCross % 2) != 0) {
      return true;
    } else {
      return false;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
