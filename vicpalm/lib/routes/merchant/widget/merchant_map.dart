import 'dart:convert';
import 'dart:math';

import 'package:com_weclubbing_vicpalm/routes/goods/controllers/http_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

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

  final scale = ValueNotifier<double>(1.0);
  final offset = ValueNotifier<Offset>(Offset.zero);
  final center = ValueNotifier<Offset>(Offset.zero);
  final highlight = ValueNotifier<int>(-1);

  final pointList = ValueNotifier<List<List<List<List<Point>>>>>([]);

  List? dataList;

  List<PointInfo> pointMsgList = [];

  double _scale = 1.0;
  double configScale = 1.0;
  double maxScale = 2;

  Offset lastOffset = Offset.zero;

  @override
  void initState() {
    super.initState();

    loadData();
  }

  Future<void> loadData({int? code}) async {
    MerchantMapController.getInstance().getMapDataById(
        code: code,
        success: (Map<String, dynamic> result) {
          dataList = result["features"] as List;
          setConfig();
          setState(() {});
        });
  }

  void setConfig() {
    /// 东西经跨度 63°,南北跨度52
    configScale =
        (widget.width ?? MediaQuery.of(context).size.width - 100) / 63;
    _scale = scale.value;

    ///最西端领土73°29'59.79”E，最北端领土53°33′N，124°20′E
    double x = 0, y = 0;
    x = MediaQuery.of(context).size.width / 2;
    y = MediaQuery.of(context).size.width / 2;
    center.value = Offset(x, y);

    pointList.value = [];

    for (int j = 0; j < dataList!.length; j++) {
      final map = dataList![j] as Map;
      final geometry = map["geometry"] as Map;
      final List coordinates = geometry["coordinates"] as List;
      final List<List<List<Point>>> coordinatesList = [];
      for (int i = 0; i < coordinates.length; i++) {
        final List<List<Point>> itemPoint = [];
        final List child = coordinates[i] as List;
        if (child[0][0] is List) {
          for (int j = 0; j < child.length; j++) {
            final List item = child[j] as List;
            itemPoint.add(transformation(item));
          }
        } else {
          itemPoint.add(transformation(child));
        }
        coordinatesList.add(itemPoint);
      }

      pointList.value.add(coordinatesList);

      final properties = map["properties"] as Map;
      final name = properties["name"] as String;
      Point centerPoint = Point(0, 0);
      if (properties["center"] != null) {
        final center = properties["center"] as List;
        centerPoint = transformationPoint(
            (center[0] as num).toDouble(), (center[1] as num).toDouble());
      }
      final adCode = name.isNotEmpty ? (properties["adcode"] as int) : 0;
      final parentCode = properties["parent"] == null
          ? 100000
          : (properties["parent"] as Map)["adcode"] as int;

      final PointInfo info = PointInfo(
        name: name,
        center: centerPoint,
        parentCode: parentCode,
        adCode: adCode,
      );

      pointMsgList.add(info);
    }
  }

  @override
  Widget build(BuildContext context) {
    return dataList != null ? getMap() : Container();
  }

  ///
  List<Point> transformation(List coordinates) {
    const double tempX = 105.0;
    const double tempY = 80.0;

    double screenX = MediaQuery.of(context).size.width / 2;
    double screenY = MediaQuery.of(context).size.width / 2;

    final List<Point> pointList = [];
    for (int i = 0; i < coordinates.length; i++) {
      final List temp = coordinates[i] as List;

      double a = screenX - tempX;
      double b = screenY - tempY;
      double x = (temp[0] as num) + a;
      double y = (temp[1] as num) + b;

      x = (x - screenX) * configScale + screenX;
      y = (y - screenY) * configScale + screenY * 2;

      pointList.add(Point(x, y));
    }
    return pointList;
  }

  Point transformationPoint(double x, double y) {
    const double tempX = 105.0;
    const double tempY = 80.0;

    double screenX = MediaQuery.of(context).size.width / 2;
    double screenY = MediaQuery.of(context).size.width / 2;

    double a = screenX - tempX;
    double b = screenY - tempY;
    double dx = x + a;
    double dy = y + b;

    dx = (dx - screenX) * configScale + screenX;
    dy = (dy - screenY) * configScale + screenY * 2;

    return Point(x, y);
  }

  /// 检测点击是否在地图上
  void checkClick(Offset point) {
    int highlightIndex = -1;
    for (int i = 0; i < pointList.value.length; i++) {
      for (final item in pointList.value[i]) {
        for (final fenceList in item) {
          final List<Point> temp = transformations(fenceList);
          if (checkPointInFence(point, temp)) {
            highlightIndex = i;
            break;
          }
        }
      }
    }
    highlight.value = highlightIndex;
    loadData(code: pointMsgList[highlightIndex].adCode);
  }

  List<Point> transformations(List<Point> pointList) {
    List<Point> result = [];
    for (Point point in pointList) {
      double x = point.x.toDouble();
      x -= center.value.dx;
      x *= scale.value;
      x += center.value.dx;

      double y = (point.y.toDouble() - center.value.dy) * scale.value +
          center.value.dy;
      result.add(Point(x, MediaQuery.of(context).size.width - y));
    }
    return result;
  }

  bool checkPointInFence(Offset point, List<Point> fenceList) {
    final double x = point.dx + offset.value.dx;
    final double y = point.dy + offset.value.dy;

    int nCross = 0;

    if (fenceList.length < 3) {
      return false;
    }

    for (int i = 0; i < fenceList.length; i++) {
      num x1 = 0, x2 = 0, y1 = 0, y2 = 0;

      final p1 = fenceList[i];
      final p2 = fenceList[(i + 1) % fenceList.length];

      x1 = p1.x;
      y1 = p1.y;
      x2 = p2.x;
      y2 = p2.y;

      if (y1 == y2) {
        continue;
      }
      if (y > max(y1, y2)) {
        continue;
      }
      if (y < min(y1, y2)) {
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

  Widget getMap() {
    return ClipRect(
      child: GestureDetector(
        onScaleStart: (ScaleStartDetails e) {
          lastOffset = e.focalPoint;
          center.value = e.focalPoint;
        },
        onScaleUpdate: (ScaleUpdateDetails e) {
          if (e.pointerCount == 2) {
            scale.value = _scale * e.scale;
          }

          Offset temp = Offset.zero;
          if (e.pointerCount == 1) {
            temp = Offset(e.focalPoint.dx - lastOffset.dx,
                e.focalPoint.dy - lastOffset.dy);
            offset.value =
                Offset(offset.value.dx - temp.dx, offset.value.dy - temp.dy);

            print(offset);

            lastOffset = e.focalPoint;
          }
        },
        onDoubleTapDown: (e) {
          center.value = e.localPosition;
        },
        onDoubleTap: () {
          scale.value += 0.4;
          _scale = scale.value;
        },
        onScaleEnd: (ScaleEndDetails e) {
          _scale = scale.value;
        },
        onTapUp: (details) {
          checkClick(details.localPosition);
        },
        child: CustomPaint(
          size: Size(
            MediaQuery.of(context).size.width,
            MediaQuery.of(context).size.width,
          ),
          painter: MapPaint(
            dataList: pointList,
            scale: scale,
            offset: offset,
            center: center,
            highlight: highlight,
          ),
        ),
      ),
    );
  }
}

///
class MapPaint extends CustomPainter {
  ///
  MapPaint({
    required this.dataList,
    required this.scale,
    required this.offset,
    required this.center,
    required this.highlight,
  }) : super(
            repaint:
                MapListenable([scale, offset, center, highlight, dataList]));

  final ValueNotifier<double> scale;
  final ValueNotifier<Offset> offset;
  final ValueNotifier<Offset> center;
  final ValueNotifier<int> highlight;
  final ValueNotifier<List<List<List<List<Point>>>>> dataList;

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

    final List<List<List<Path>>> pathList = [];

    for (int i = 0; i < dataList.value.length; i++) {
      List<List<Path>> first = [];

      for (int j = 0; j < dataList.value[i].length; j++) {
        List<Path> second = [];

        for (int n = 0; n < dataList.value[i][j].length; n++) {
          final Path path = Path();
          final List<Point> pointList = transformation(dataList.value[i][j][n]);

          double x0 = pointList[0].x.toDouble() - offset.value.dx;
          double y0 = size.height - pointList[0].y.toDouble() - offset.value.dy;

          path.moveTo(x0, y0);

          final List<Point> coordinates = [];
          for (int i = 0; i < pointList.length; i++) {
            final Point point = pointList[i];
            path.lineTo(point.x.toDouble() - offset.value.dx,
                size.height - point.y.toDouble() - offset.value.dy);

            coordinates.add(Point(point.x.toDouble() - offset.value.dx,
                size.height - point.y.toDouble() - offset.value.dy));
          }
          path.lineTo(x0, y0);

          second.add(path);
        }
        first.add(second);
      }
      pathList.add(first);
    }

    for (int i = 0; i < pathList.length; i++) {
      Paint p = paintFill;
      if (i == highlight.value) {
        p = paintHeight;
      }
      for (int j = 0; j < pathList[i].length; j++) {
        for (int n = 0; n < pathList[i][j].length; n++) {
          Path path = pathList[i][j][n];
          canvas.drawPath(path, paint);
          canvas.drawPath(path, p);
        }
      }
    }
  }

  List<Point> transformation(List<Point> pointList) {
    List<Point> result = [];
    for (Point point in pointList) {
      double x = point.x.toDouble();
      x -= center.value.dx;
      x *= scale.value;
      x += center.value.dx;

      double y = (point.y.toDouble() - center.value.dy) * scale.value +
          center.value.dy;
      result.add(Point(x, y));
    }
    return result;
  }

  @override
  bool shouldRepaint(covariant MapPaint oldDelegate) =>
      (oldDelegate.scale != scale) ||
      (oldDelegate.offset != offset) ||
      (oldDelegate.center != center) ||
      (oldDelegate.highlight != highlight);
}

///
class MapListenable extends Listenable {
  final List<Listenable> listenables;

  ///
  MapListenable(this.listenables);

  @override
  void addListener(VoidCallback listener) {
    for (final Listenable listenable in listenables) {
      listenable.addListener(listener);
    }
  }

  @override
  void removeListener(VoidCallback listener) {
    for (final Listenable listenable in listenables) {
      listenable.removeListener(listener);
    }
  }
}

///
class MerchantMapController {
  ///
  static MerchantMapController? controller;

  ///
  // ignore: public_member_api_docs, prefer_constructors_over_static_methods
  static MerchantMapController getInstance() {
    controller ??= MerchantMapController();
    return controller!;
  }

  ///
  void getMapDataById(
      {int? code, required Function(Map<String, dynamic>) success}) {
    final String url =
        "https://geo.datav.aliyun.com/areas_v3/bound/geojson?code=${code ?? 100000}_full";
    HttpControl.getInstance().requit<Map<String, dynamic>>(url).then((value) {
      success(value!);
    });
  }
}

///
class PointInfo {
  ///
  PointInfo({required this.name, this.center, this.adCode, this.parentCode});

  /// 名称
  late String name;

  /// 地图中心
  Point? center;

  /// 地图编码
  int? adCode;

  /// 父级地图编码
  int? parentCode;
}
