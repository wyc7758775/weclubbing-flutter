import 'dart:convert';
import 'dart:math';

import 'package:com_weclubbing_vicpalm/routes/goods/controllers/http_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

///
class MerchantMap extends StatefulWidget {
  ///
  const MerchantMap({Key? key, required this.width, required this.height})
      : super(key: key);

  /// 宽
  final double width;

  /// 高
  final double height;

  @override
  _MerchantMapState createState() => _MerchantMapState();
}

class _MerchantMapState extends State<MerchantMap> {
  //初始缩放系数
  double _initScaleX = 0.6;
  double _initScaleY = 0.6;

  // double _mapScale = 1.0;
  // double _mapOffsetX = 0;
  // double _mapOffsetY = 0;
  late Offset _lastOffset;
  double mapScalMax = 2.0;
  double mapScalMin = 1.0;
  double _lastEndMapScale = 1.0;
  double _lastMapScale = 1.0;
  double _nowMapScale = 1.0;

  String jsonData = "";

  final scale = ValueNotifier<double>(1.0);
  final offset = ValueNotifier<Offset>(Offset.zero);
  final center = ValueNotifier<Offset>(Offset.zero);
  final highlight = ValueNotifier<int>(-1);

  final pointList = ValueNotifier<List<List<List<List<Point>>>>>([]);
  final pointMsgList = ValueNotifier<List<PointInfo>>([]);

  // List<PointInfo> pointMsgList = [];

  List? dataList;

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
      final List<List<Path>> coordinatesPathList = [];
      for (int i = 0; i < coordinates.length; i++) {
        final List<List<Point>> itemPoint = [];
        final List<Path> secondPathList = [];
        final List child = coordinates[i] as List;
        if (child[0][0] is List) {
          for (int j = 0; j < child.length; j++) {
            final List item = child[j] as List;
            final pointList = transformation(item);
            itemPoint.add(pointList);

            /// 路径开始
            final Path path = Path();

            double x0 = pointList[0].x.toDouble() - offset.value.dx;
            double y0 =
                widget.width - pointList[0].y.toDouble() - offset.value.dy;

            path.moveTo(x0, y0);

            final List<Point> coordinates = [];
            for (int i = 0; i < pointList.length; i++) {
              final Point point = pointList[i];
              path.lineTo(point.x.toDouble() - offset.value.dx,
                  widget.height - point.y.toDouble() - offset.value.dy);

              coordinates.add(Point(point.x.toDouble() - offset.value.dx,
                  widget.height - point.y.toDouble() - offset.value.dy));
            }
            path.close();

            /// 路径结束
            secondPathList.add(path);
          }
        } else {
          final pointList = transformation(child);

          itemPoint.add(pointList);

          /// 路径开始
          final Path path = Path();

          double x0 = pointList[0].x.toDouble() - offset.value.dx;
          double y0 =
              widget.width - pointList[0].y.toDouble() - offset.value.dy;

          path.moveTo(x0, y0);

          final List<Point> coordinates = [];
          for (int i = 0; i < pointList.length; i++) {
            final Point point = pointList[i];
            path.lineTo(point.x.toDouble() - offset.value.dx,
                widget.height - point.y.toDouble() - offset.value.dy);

            coordinates.add(Point(point.x.toDouble() - offset.value.dx,
                widget.height - point.y.toDouble() - offset.value.dy));
          }
          path.close();

          /// 路径结束
          secondPathList.add(path);
        }

        coordinatesList.add(itemPoint);
        coordinatesPathList.add(secondPathList);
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
        pathList: coordinatesPathList,
      );

      pointMsgList.value.add(info);
    }
  }

  @override
  Widget build(BuildContext context) {
    return dataList != null ? getMap() : Container();
  }

  //处理点击事件
  void _dealClickEvent(TapUpDetails details) {
    //寻找点击范围的城市
    pointMsgList.value.forEach((mapEntity) {
      for (final first in mapEntity.pathList ?? <List<Path>>[]) {
        for (final path in first) {
          if (path.contains(Offset(
              (details.localPosition.dx - offset.value.dx) / scale.value,
              (details.localPosition.dy - offset.value.dy) / scale.value))) {
            mapEntity.isSelected = true;
            // Fluttertoast.showToast(msg: mapEntity.name);
            DSToast.show(
              text: mapEntity.name,
            );
          } else {
            mapEntity.isSelected = false;
          }
        }
      }
    });
    setState(() {});
  }

  //处理地图移动、缩放事件
  void _dealScaleEvent(ScaleUpdateDetails details) {
    _nowMapScale = details.scale;

    if (_nowMapScale == 1.0) {
      //未缩放时，只处理位移
      double offsetX = details.localFocalPoint.dx - _lastOffset.dx;
      double offsetY = details.localFocalPoint.dy - _lastOffset.dy;
      //控制边界
      if (offsetX <=
          -(widget.width * (_lastEndMapScale - 1) + offset.value.dx)) {
        offsetX = -(widget.width * (_lastEndMapScale - 1) + offset.value.dx);
      } else if (offsetX >= -offset.value.dx) {
        offsetX = -offset.value.dx;
      }

      if (offsetY <=
          -(widget.height * (_lastEndMapScale - 1) + offset.value.dy)) {
        offsetY = -(widget.height * (_lastEndMapScale - 1) + offset.value.dy);
      } else if (offsetX >= -offset.value.dy) {
        offsetY = -offset.value.dy;
      }

      offset.value =
          Offset(offset.value.dx + offsetX, offset.value.dy + offsetY);
      _lastOffset = details.localFocalPoint;
    } else {
      scale.value = (_nowMapScale * _lastEndMapScale).clamp(1.0, 2.0);
      double _shouldOffsetX = (scale.value - _lastMapScale) * widget.width / 2 -
          offset.value.dx * (scale.value - _lastMapScale);
      double _shouldOffsetY =
          (scale.value - _lastMapScale) * widget.height / 2 -
              offset.value.dy * (scale.value - _lastMapScale);

      offset.value = Offset(
          offset.value.dx + -_shouldOffsetX, offset.value.dy + _shouldOffsetY);

      _lastMapScale = scale.value;
    }
    setState(() {});
  }

  void _dealScaleEndEvent() {
    _lastEndMapScale = (_nowMapScale * _lastEndMapScale).clamp(1.0, 2.0);
    if (scale.value == 1.0) {
      //精度矫正
      // _mapOffsetX = 0.0;
      // _mapOffsetY = 0.0;
      offset.value = Offset(0, 0);
    }
    setState(() {});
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
    loadData(code: pointMsgList.value[highlightIndex].adCode);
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
        /*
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

         */

        onTapUp: (value) {
          _dealClickEvent(value);
        },
        onScaleStart: (value) {
          _lastOffset = value.localFocalPoint;
        },
        onScaleUpdate: (value) {
          _dealScaleEvent(value);
        },
        onScaleEnd: (value) {
          _dealScaleEndEvent();
        },
        child: CustomPaint(
          size: Size(
            MediaQuery.of(context).size.width,
            MediaQuery.of(context).size.width,
          ),
          painter: MapPaint(
            dataList: pointList,
            offset: offset,
            center: center,
            highlight: highlight,
            infolist: pointMsgList,
            scale: scale,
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
    required this.infolist,
  }) : super(
            repaint: MapListenable(
                [scale, offset, center, highlight, dataList, infolist]));

  final ValueNotifier<double> scale;
  final ValueNotifier<Offset> offset;
  final ValueNotifier<Offset> center;
  final ValueNotifier<int> highlight;
  final ValueNotifier<List<List<List<List<Point>>>>> dataList;
  final ValueNotifier<List<PointInfo>> infolist;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.translate(offset.value.dx, offset.value.dy);
    canvas.scale(scale.value);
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

    for (final first in infolist.value) {
      for (final temp in first.pathList ?? <List<Path>>[]) {
        for (final path in temp) {
          if (first.isSelected) {
            canvas.drawPath(path, paintHeight);
          } else {
            canvas.drawPath(path, paintFill);
            canvas.drawPath(path, paint);
          }
          // canvas.drawPath(path, p);
        }
      }
    }
  }

  /*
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

   */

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

  static MerchantMapController getInstance() {
    controller ??= MerchantMapController();
    return controller!;
  }

  ///
  void getMapDataById(
      {int? code, required Function(Map<String, dynamic>) success}) {
    final String url =
        "https://geo.datav.aliyun.com/areas_v3/bound/geojson?code=${code ?? 100000}_full";
    HttpControl().requit<Map<String, dynamic>>(url).then((value) {
      success(value!);
    });
  }
}

///
class PointInfo {
  ///
  PointInfo({
    required this.name,
    this.center,
    this.adCode,
    this.parentCode,
    this.pathList,
    this.isSelected = false,
  });

  /// 名称
  late String name;

  /// 地图中心
  Point? center;

  /// 地图编码
  int? adCode;

  /// 父级地图编码
  int? parentCode;

  List<List<Path>>? pathList;

  bool isSelected;
}
