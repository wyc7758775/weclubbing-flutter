import 'dart:convert';
import 'dart:math';

import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/http_controller.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/widgets.dart';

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

class _MerchantMapState extends State<MerchantMap>
    with SingleTickerProviderStateMixin {
  late Offset _lastOffset;
  double mapScalMax = 2.0;
  double mapScalMin = 1.0;
  final double _lastEndMapScale = 1.0;
  double _lastMapScale = 1.0;
  double _nowMapScale = 1.0;

  String jsonData = "";

  final scale = ValueNotifier<double>(1.0);
  final offset = ValueNotifier<Offset>(Offset.zero);
  final index = ValueNotifier<int>(-1);
  final pointMsgList = ValueNotifier<List<PointInfo>>([]);

  final animation = ValueNotifier<double>(0);

  List? dataList;

  double configScale = 1.0;
  double maxScale = 2;

  Offset lastOffset = Offset.zero;

  AnimationController? _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1000))
      ..addListener(() {
        if (_controller!.status == AnimationStatus.completed) {
          _controller!.reverse();
        } else if (_controller!.status == AnimationStatus.dismissed) {
          _controller!.forward();
        }
        animation.value = _controller!.value;
      });
    loadData();
  }

  Future<void> loadData({int? code}) async {
    MerchantMapController.getInstance().getMapDataById(
        code: code,
        success: (Map<String, dynamic> result) {
          dataList = result["features"] as List;
          pointMsgList.value = [];
          setConfig();
          setState(() {});
          _controller!.forward();
        });
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  void setConfig() {
    /// 东西经跨度 63°,南北跨度52
    configScale = (widget.width) / 63;

    ///最西端领土73°29'59.79”E，最北端领土53°33′N，124°20′E

    double left = double.infinity, right = 0, top = double.infinity, bottom = 0;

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

      for (final temp in coordinatesPathList) {
        for (final path in temp) {
          bottom = max(path.getBounds().bottom, bottom);
          top = min(path.getBounds().top, top);
          left = min(path.getBounds().left, left);
          right = max(path.getBounds().right, right);
        }
      }

      final properties = map["properties"] as Map;
      final name = properties["name"] as String;
      Point? centerPoint;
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

    // print("$left    $top    $right    $bottom");
  }

  @override
  Widget build(BuildContext context) {
    return dataList != null ? getMap() : Container();
  }

  //处理点击事件
  void _dealClickEvent(TapUpDetails details) {
    //寻找点击范围的城市

    final temp = pointMsgList.value;

    for (int i = 0; i < temp.length; i++) {
      final mapEntity = temp[i];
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
            index.value = i;
            loadData(code: mapEntity.adCode ?? 10000);
          } else {
            mapEntity.isSelected = false;
          }
        }
      }
    }

    pointMsgList.value = temp;
  }

  //处理地图移动、缩放事件
  void _dealScaleEvent(ScaleUpdateDetails details) {
    _nowMapScale = details.scale;

    if (_nowMapScale == 1.0) {
      double offsetX = details.localFocalPoint.dx - _lastOffset.dx;
      double offsetY = details.localFocalPoint.dy - _lastOffset.dy;
      //控制边界
      // if (offsetX <=
      //     -(widget.width * (_lastEndMapScale - 1) + offset.value.dx)) {
      //   offsetX = -(widget.width * (_lastEndMapScale - 1) + offset.value.dx);
      // } else if (offsetX >= -offset.value.dx) {
      //   offsetX = -offset.value.dx;
      // }
      //
      // if (offsetY <=
      //     -(widget.height * (_lastEndMapScale - 1) + offset.value.dy)) {
      //   offsetY = -(widget.height * (_lastEndMapScale - 1) + offset.value.dy);
      // } else if (offsetX >= -offset.value.dy) {
      //   offsetY = -offset.value.dy;
      // }

      offset.value =
          Offset(offset.value.dx + offsetX, offset.value.dy + offsetY);
      _lastOffset = details.localFocalPoint;
    } else {
      scale.value = (_nowMapScale * _lastEndMapScale).clamp(1.0, 4.0);
      double _shouldOffsetX = (scale.value - _lastMapScale) * widget.width / 2 -
          offset.value.dx * (scale.value - _lastMapScale);
      double _shouldOffsetY =
          (scale.value - _lastMapScale) * widget.height / 2 -
              offset.value.dy * (scale.value - _lastMapScale);

      offset.value = Offset(
          offset.value.dx + -_shouldOffsetX, offset.value.dy + _shouldOffsetY);

      _lastMapScale = scale.value;
    }
    // setState(() {});
  }

  void _dealScaleEndEvent() {
    // _lastEndMapScale = (_nowMapScale * _lastEndMapScale).clamp(1.0, 4.0);
    // if (scale.value == 1.0) {
    //   //精度矫正
    //   // _mapOffsetX = 0.0;
    //   // _mapOffsetY = 0.0;
    //   offset.value = Offset(0, 0);
    // }
    // setState(() {});
  }

  ///
  List<Point> transformation(List coordinates) {
    final List<Point> pointList = [];
    for (int i = 0; i < coordinates.length; i++) {
      final List temp = coordinates[i] as List;

      pointList.add(Point(temp[0] as double, temp[1] as double));
    }
    return pointList;
  }

  Point transformationPoint(double x, double y) {
    return Point(x, MediaQuery.of(context).size.width - y);
  }

  List<Point> transformations(List<Point> pointList) {
    List<Point> result = [];
    for (Point point in pointList) {
      double x = point.x.toDouble();
      // x -= center.value.dx;
      // x *= scale.value;
      // x += center.value.dx;

      double y = (point.y.toDouble()) * scale.value;
      result.add(Point(x, MediaQuery.of(context).size.width - y));
    }
    return result;
  }

  Widget getMap() {
    return ClipRect(
      child: GestureDetector(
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
            offset: offset,
            infolist: pointMsgList,
            scale: scale,
            index: index,
            animation: animation,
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
    required this.scale,
    required this.offset,
    required this.infolist,
    required this.index,
    required this.animation,
  }) : super(
            repaint:
                MapListenable([scale, index, offset, infolist, animation]));

  final ValueNotifier<double> scale;
  final ValueNotifier<Offset> offset;
  final ValueNotifier<int> index;
  final ValueNotifier<List<PointInfo>> infolist;
  final ValueNotifier<double> animation;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.translate(offset.value.dx, offset.value.dy);
    canvas.scale(scale.value);
    final Paint paint = Paint()
      ..color = Colors.grey
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    final Paint paintFill = Paint()
      ..color = Colors.red[900]!
      ..style = PaintingStyle.fill;

    final paintHeight = Paint()
      ..color = Colors.yellow
      ..style = PaintingStyle.fill;

    for (int i = 0; i < infolist.value.length; i++) {
      final temp = infolist.value[i];
      for (final temp in temp.pathList ?? <List<Path>>[]) {
        for (final path in temp) {
          if (i == index.value) {
            canvas.drawPath(path, paintHeight);
          }
          canvas.drawPath(path, paint);
        }
      }
      if (temp.center != null) {
        canvas.drawCircle(
            Offset(temp.center!.x.toDouble(), temp.center!.y.toDouble()),
            (1.5 - animation.value) * 3,
            paintFill);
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
      (oldDelegate.infolist != infolist) ||
      (oldDelegate.index != index) ||
      (oldDelegate.animation != animation);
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
      success(value);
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
