import 'dart:convert';
import 'dart:math';
import 'dart:ui';

import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/merchant_map_info_entity.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/widgets.dart';

///
class MerchantMap extends StatefulWidget {
  ///
  const MerchantMap({
    Key? key,
    required this.width,
    required this.height,
    required this.dataList,
    required this.mainPoint,
    required this.province,
  }) : super(key: key);

  /// 宽
  final double width;

  /// 高
  final double height;

  /// 地图数据
  final List<MerchantMapItem> dataList;

  /// 起点
  final Point mainPoint;

  /// 省
  final String province;

  @override
  _MerchantMapState createState() => _MerchantMapState();
}

class _MerchantMapState extends State<MerchantMap>
    with SingleTickerProviderStateMixin {
  late Offset _lastOffset;
  double mapScaleMax = 3.0;
  double mapScaleMin = 1.0;
  final double _lastEndMapScale = 1.0;
  double _lastMapScale = 1.0;
  double _nowMapScale = 1.0;

  /// 高亮索引，地图用
  final index = ValueNotifier<int>(-1);

  /// 缩放
  final scale = ValueNotifier<double>(1.0);

  /// 平移
  final offset = ValueNotifier<Offset>(Offset.zero);

  /// 动画
  final animation = ValueNotifier<double>(0);

  /// 数据索引
  int dataIndex = -1;

  final level = "";

  List<PointInfo> pointMsgList = <PointInfo>[];

  final amapGeoList = <MerchantMapPoint>[];

  List? dataList;

  AnimationController? _controller;

  Point start = const Point(109.1911, 22.4912);

  late double sc;
  late double _left;
  late double _top;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 3000))
      ..addListener(() {
        animation.value = _controller!.value;
      });
    loadData();
  }

  /// 初始化地图数据，分层级   第一次读取全国数据，分层级，往后每次读数据，都只更新当前地图的缩放和位移
  void initMerchantMapData() {
    if (amapGeoList.isEmpty) {
      start = widget.mainPoint;
      start = transformationPoint(start.x.toDouble(), start.y.toDouble());
      start = Point(
          start.x.toDouble() * sc + _left, start.y.toDouble() * sc + _top);

      for (final temp in widget.dataList) {
        if (temp.merchantType == "mainStore") {
          //   start = Point(temp.lng ?? 0, temp.lat ?? 0);
          //   start = transformationPoint(start.x.toDouble(), start.y.toDouble());
          //   start = Point(
          //       start.x.toDouble() * sc + _left, start.y.toDouble() * sc + _top);

          /// 如果是主店，它作为起点，就不添加进数据列表了
          continue;
        }
        // if ((temp.addr ?? "").contains(widget.province.substring(0, 2))) {
        //   continue;
        // }
        if ((temp.amapGeo ?? "").isNotEmpty) {
          final map = json.decode(temp.amapGeo ?? "") as Map<String, dynamic>;
          final entity = MerchantTempEntity().fromJson(map);

          int index = -1;
          for (int i = 0; i < amapGeoList.length; i++) {
            final data = amapGeoList[i];
            // if (data.adCode == entity.provincedata?.adcode) {
            //   index = i;
            // }
            /// 发现有时候adCode，是""的，无奈之下，只好用name来比较
            if (data.name == entity.provincedata?.name) {
              index = i;
            }
          }
          if (index >= 0) {
            if (entity.citydata != null) {
              final city = entity.citydata!;
              Point p = Point(city.center?.lng ?? 0, city.center?.lat ?? 0);
              p = transformationPoint(p.x.toDouble(), p.y.toDouble());
              p = Point(
                  p.x.toDouble() * sc + _left, p.y.toDouble() * sc + _top);

              final point = MerchantMapPoint()
                ..adCode = city.adcode
                ..name = city.name
                ..lat = p.y.toDouble()
                ..lng = p.x.toDouble()
                ..adCode = city.adcode
                ..level = "city"
                ..sourceLat = city.center?.lat ?? 0
                ..sourceLng = city.center?.lng ?? 0;
              amapGeoList[index].children.add(point);
            }
          } else {
            final province = entity.provincedata!;
            Point p =
                Point(province.center?.lng ?? 0, province.center?.lat ?? 0);
            p = transformationPoint(p.x.toDouble(), p.y.toDouble());
            p = Point(p.x.toDouble() * sc + _left, p.y.toDouble() * sc + _top);
            final pointP = MerchantMapPoint()
              ..adCode = province.adcode
              ..name = province.name
              ..lat = p.y.toDouble()
              ..lng = p.x.toDouble()
              ..adCode = province.adcode
              ..level = "province";
            final city = entity.citydata!;
            final _lat = city.center?.lat ??
                entity.provincedata?.center?.lat ??
                entity.lnglat?.lat;
            final _lng = city.center?.lng ??
                entity.provincedata?.center?.lng ??
                entity.lnglat?.lng;
            Point cp = Point(_lng ?? 0, _lat ?? 0);
            cp = transformationPoint(cp.x.toDouble(), cp.y.toDouble());
            cp = Point(
                cp.x.toDouble() * sc + _left, cp.y.toDouble() * sc + _top);
            if (city.center == null) {}
            final point = MerchantMapPoint()
              ..adCode = city.adcode
              ..name = city.name
              ..lat = cp.y.toDouble()
              ..lng = cp.x.toDouble()
              ..adCode = city.adcode
              ..level = "city"
              ..sourceLat = _lat ?? 0
              ..sourceLng = _lng ?? 0;
            pointP.children.add(point);
            amapGeoList.add(pointP);
          }
        }
      }
    } else if (dataIndex != -1) {
      for (final temp in amapGeoList[dataIndex].children) {
        Point p = Point(temp.sourceLng ?? 0, temp.sourceLat ?? 0);
        p = transformationPoint(p.x.toDouble(), p.y.toDouble());
        p = Point(p.x.toDouble() * sc + _left, p.y.toDouble() * sc + _top);
        temp.sourceLat = p.y.toDouble();
        temp.sourceLng = p.x.toDouble();
      }
    }
  }

  Future<void> loadData({int? code}) async {
    MerchantMapController.getInstance().getMapDataById(
        code: code,
        success: (Map<String, dynamic> result) async {
          dataList = result["features"] as List;
          pointMsgList.clear();
          setConfig();
          index.value = -1;

          initMerchantMapData();

          setState(() {});
          _controller!.repeat();
        });
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  void setConfig() {
    ///最西端领土73°29'59.79”E，最北端领土53°33′N，124°20′E

    double left = double.infinity, right = 0, top = double.infinity, bottom = 0;

    final tempData = <PointInfo>[];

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
          }
        } else {
          final pointList = transformation(child);

          itemPoint.add(pointList);
        }

        coordinatesList.add(itemPoint);
        coordinatesPathList.add(secondPathList);
      }

      for (final temp in coordinatesList) {
        for (final t in temp) {
          for (final point in t) {
            bottom = max(point.y.toDouble(), bottom);
            top = min(point.y.toDouble(), top);
            left = min(point.x.toDouble(), left);
            right = max(point.x.toDouble(), right);
          }
        }
      }

      final properties = map["properties"] as Map;
      String name = properties["name"] as String;
      if (name.contains("广西")) {
        name = "广西省";
      } else if (name.contains("宁夏")) {
        name = "宁夏";
      } else if (name.contains("内蒙古")) {
        name = "内蒙古";
      } else if (name.contains("新疆")) {
        name = "新疆";
      } else if (name.contains("西藏")) {
        name = "西藏";
      }
      Point? centerPoint;
      final level = properties["level"].toString();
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
        level: level,
        pointList: coordinatesList,
      );

      tempData.add(info);
    }

    final temp = right - left;
    sc = widget.width / temp;
    _left = -sc * left;
    _top = -sc * top + (widget.height - (bottom - top) * sc) / 2;

    for (int i = 0; i < tempData.length; i++) {
      final entity = tempData[i];
      final List<List<Path>> coordinatesPathList = [];

      for (final first in entity.pointList ?? <List<List<Point>>>[]) {
        final List<Path> secondPathList = [];
        for (final second in first) {
          if (second.isNotEmpty) {
            Path path = Path();
            path.moveTo(second[0].x.toDouble() * sc + _left,
                second[0].y.toDouble() * sc + _top);

            for (int j = 0; j < second.length; j++) {
              final point = second[j];
              second[j] = Point(point.x * sc + _left, point.y * sc + _top);

              path.lineTo(second[j].x.toDouble(), second[j].y.toDouble());
            }

            path.close();

            secondPathList.add(path);
          }
        }
        coordinatesPathList.add(secondPathList);
      }

      if (entity.center != null) {
        entity.center =
            Point(entity.center!.x * sc + _left, entity.center!.y * sc + _top);
      }
      entity.pathList = coordinatesPathList;
    }

    pointMsgList = tempData;
  }

  @override
  Widget build(BuildContext context) {
    return dataList != null ? getMap() : Container();
  }

  //处理点击事件
  void _dealClickEvent(TapUpDetails details) {
    //寻找点击范围的城市

    final temp = pointMsgList;

    for (int i = 0; i < temp.length; i++) {
      final mapEntity = temp[i];
      for (final first in mapEntity.pathList ?? <List<Path>>[]) {
        for (final path in first) {
          if (path.contains(Offset(
              (details.localPosition.dx - offset.value.dx) / scale.value,
              (details.localPosition.dy - offset.value.dy) / scale.value))) {
            DSToast.show(
              text: mapEntity.name,
            );
            index.value = i;
            if (mapEntity.level == "province") {
              for (int j = 0; j < amapGeoList.length; j++) {
                if (amapGeoList[j].adCode == mapEntity.adCode.toString()) {
                  dataIndex = j;
                }
              }
            }
            if (dataIndex != -1) {
              loadData(code: mapEntity.adCode ?? 10000);
            }
          }
        }
      }
    }

    pointMsgList = temp;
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
      scale.value = (_nowMapScale * _lastEndMapScale).clamp(1.0, mapScaleMax);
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

      pointList
          .add(Point(temp[0] as double, (widget.height - (temp[1] as double))));
    }
    return pointList;
  }

  Point transformationPoint(double x, double y) {
    return Point(x, widget.height - y);
  }

  Widget getMap() {
    if (amapGeoList.isNotEmpty) {
      return Stack(
        children: [
          GestureDetector(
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
            child: Stack(
              children: [
                dataIndex == -1
                    ? ClipRect(
                        child: CustomPaint(
                          size: Size(
                            widget.width,
                            widget.height,
                          ),
                          painter: MapPaint(
                            offset: offset,
                            infoList: pointMsgList,
                            dataList: dataIndex >= 0
                                ? amapGeoList[dataIndex].children
                                : amapGeoList,
                            scale: scale,
                            index: index,
                            center: start,
                            level: 0,
                            province: widget.province,
                          ),
                        ),
                      )
                    : ClipRect(
                        child: CustomPaint(
                          size: Size(
                            widget.width,
                            widget.height,
                          ),
                          painter: MapPaints(
                            offset: offset,
                            infoList: pointMsgList,
                            dataList: amapGeoList[dataIndex].children,
                            scale: scale,
                            index: index,
                            center: start,
                            level: 1,
                          ),
                        ),
                      ),
                ClipRect(
                  child: RepaintBoundary(
                    child: CustomPaint(
                      size: Size(
                        widget.width,
                        widget.height,
                      ),
                      // painter:
                      //     TestPaint(animation, Listenable.merge([animation])),
                      painter: dataIndex == -1
                          ? AnimationPaint(
                              province: widget.province,
                              animation: animation,
                              dataList: amapGeoList,
                              scale: scale,
                              offset: offset,
                              center: start,
                            )
                          : null,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
              child: DSTouchable(
            onPress: () {
              _lastMapScale = 1.0;
              _nowMapScale = 1.0;

              index.value = -1;
              scale.value = 1;
              offset.value = Offset.zero;
              dataIndex = -1;
              loadData();
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: DSColors.primaryColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                "重置地图",
                style: TextStyle(color: DSColors.white, fontSize: 12),
              ),
            ),
          )),
        ],
      );
    } else {
      return Container();
    }
  }
}

///
class TestPaint extends CustomPainter {
  ///
  TestPaint(this.animation, this.repait) : super(repaint: repait);
  final ValueNotifier<double> animation;
  final Listenable repait;
  @override
  void paint(Canvas canvas, Size size) {
    // canvas.drawCircle(Offset(100, 100), 3, Paint()..color = Colors.red);

    // Path path = Path();
    //
    // Offset p1 = const Offset(100, 100);
    // // Offset p2 = const Offset(300, 100);
    // // Offset p3 = const Offset(500, 300);
    //
    // // List<Offset> points = [p1, p2, p3];
    //
    // double p0x = 200;
    // double p0y = 200;
    //
    // final point = p1;
    //
    // // for (final point in points) {
    // final p1x = p0x + (p0x - point.dx) * 0.75;
    // final p1y = p0y + (p0y - point.dy) * 0.25;
    //
    // path.moveTo(p0x, p0y);
    //
    // path.quadraticBezierTo(p1x, p1y, point.dx, point.dy);
    //
    // final paint = Paint()
    //   ..color = Colors.red[400]!
    //   ..style = PaintingStyle.stroke
    //   ..strokeWidth = 2;
    //
    // /// 画曲线
    // // canvas.drawPath(
    // //     path,
    // //     Paint()
    // //       ..color = Colors.red[400]!
    // //       ..style = PaintingStyle.stroke
    // //       ..strokeWidth = 2);
    //
    // PathMetrics pms = path.computeMetrics();
    //
    // Path plane = Path();
    // for (var pm in pms) {
    //   final tangent = pm.getTangentForOffset(pm.length * (animation.value));
    //   if (tangent != null) {
    //     plane.moveTo(0, 0);
    //     // plane.moveTo(tangent.position.dx, tangent.position.dy);
    //
    //     double a = 10;
    //     double b = 20;
    //
    //     plane.relativeLineTo(-a, -b);
    //     plane.relativeLineTo(b, 0);
    //     plane.relativeLineTo(-a, b);
    //
    //     plane.close();
    //     canvas.drawCircle(tangent.position, 3, Paint());
    //
    //     // canvas.translate(tangent.position.dx, tangent.position.dy);
    //     // canvas.rotate(3 * pi / 2 - tangent.angle);
    //     // canvas.drawPath(plane, paint);
    //     // canvas.rotate(-(3 * pi / 2 - tangent.angle));
    //     // canvas.translate(-tangent.position.dx, -tangent.position.dy);
    //   }
    // }
    // }
  }

  @override
  bool shouldRepaint(TestPaint oldDelegate) {
    return oldDelegate.repait != repait;
  }
}

/*
///
class TestPaint extends CustomPainter {
  ///
  TestPaint(this.animation) : super(repaint: MapListenable([animation]));

  ///
  final ValueNotifier<double> animation;

  @override
  void paint(Canvas canvas, Size size) async {
    // Path path = Path();
    //
    // Offset p1 = const Offset(100, 100);
    // Offset p2 = const Offset(300, 100);
    // Offset p3 = const Offset(500, 300);
    //
    // List<Offset> points = [p1, p2, p3];
    //
    // double p0x = 200;
    // double p0y = 200;
    //
    // for (final point in points) {
    //   final p1x = p0x + (p0x - point.dx) * 0.75;
    //   final p1y = p0y + (p0y - point.dy) * 0.25;
    //
    //   path.moveTo(p0x, p0y);
    //
    //   path.quadraticBezierTo(p1x, p1y, point.dx, point.dy);
    //
    //   final paint = Paint()
    //     ..color = Colors.red[400]!
    //     ..style = PaintingStyle.stroke
    //     ..strokeWidth = 2;
    //
    //   /// 画曲线
    //   canvas.drawPath(
    //       path,
    //       Paint()
    //         ..color = Colors.red[400]!
    //         ..style = PaintingStyle.stroke
    //         ..strokeWidth = 2);
    //
    //   PathMetrics pms = path.computeMetrics();
    //
    //   for (var pm in pms) {
    //     final tangent = pm.getTangentForOffset(pm.length * (animation.value));
    //     if (tangent != null) {
    //       Path plane = Path();
    //
    //       plane.moveTo(0, 0);
    //       // plane.moveTo(tangent.position.dx, tangent.position.dy);
    //
    //       double a = 10;
    //       double b = 20;
    //
    //       plane.relativeLineTo(-a, -b);
    //       plane.relativeLineTo(b, 0);
    //       plane.relativeLineTo(-a, b);
    //
    //       plane.close();
    //
    //       canvas.translate(tangent.position.dx, tangent.position.dy);
    //       canvas.rotate(3 * pi / 2 - tangent.angle);
    //       canvas.drawPath(plane, paint);
    //       canvas.rotate(-(3 * pi / 2 - tangent.angle));
    //       canvas.translate(-tangent.position.dx, -tangent.position.dy);
    //     }
    //   }
    // }
  }

  @override
  bool shouldRepaint(covariant TestPaint oldDelegate) {
    return oldDelegate.animation != animation;
  }
}

 */

///
class AnimationPaint extends CustomPainter {
  /// 动画
  final ValueNotifier<double> animation;

  /// 数据
  final List<MerchantMapPoint> dataList;

  /// 缩放
  final ValueNotifier<double> scale;

  /// 位移
  final ValueNotifier<Offset> offset;

  /// 中心
  final Point center;

  /// 起点省
  final String province;

  ///
  AnimationPaint({
    required this.animation,
    required this.dataList,
    required this.scale,
    required this.offset,
    required this.center,
    required this.province,
  }) : super(repaint: MapListenable([animation, scale, offset]));

  @override
  void paint(Canvas canvas, Size size) {
    canvas.translate(offset.value.dx, offset.value.dy);
    canvas.scale(scale.value);

    draw(canvas);
  }

  /// 绘画
  void draw(Canvas canvas) {
    final paint = Paint()
      ..color = Colors.red[400]!
      ..style = PaintingStyle.fill
      ..strokeWidth = 2;

    for (final temp in dataList) {
      if (province.isNotEmpty &&
          (temp.name ?? "").contains(province.substring(0, 2))) {
        continue;
      }
      double p0x = center.x.toDouble();
      double p0y = center.y.toDouble();

      // final temp = dataList[0];

      double p2x = temp.lng!;
      double p2y = temp.lat!;

      final p1x =
          center.x.toDouble() + (temp.lng! - center.x.toDouble()) * 0.25;
      final p1y =
          center.y.toDouble() + (temp.lat! - center.y.toDouble()) * 0.75;

      final t = animation.value;

      /// 这里是计算曲线上的x,y,下面的路径测绘更好
      // double x = pow(1 - t, 2) * p0x + 2 * t * (1 - t) * p1x + pow(t, 2) * p2x;
      //
      // double y = pow(1 - t, 2) * p0y + 2 * t * (1 - t) * p1y + pow(t, 2) * p2y;
      //
      // canvas.drawCircle(Offset(x, y), 3, paint);

      Path path = Path();

      path.moveTo(p0x, p0y);

      path.quadraticBezierTo(p1x, p1y, p2x, p2y);

      PathMetrics pms = path.computeMetrics();

      /// 画飞机
      for (var pm in pms) {
        /*
        final tangent = pm.getTangentForOffset(pm.length * (t));

        canvas.drawCircle(
            tangent!.position, 5, paint..style = PaintingStyle.fill);

         */

        final tangent = pm.getTangentForOffset(pm.length * (t));

        if (tangent != null) {
          Path plane = Path();

          // plane.moveTo(tangent.position.dx, tangent.position.dy);

          plane.moveTo(0, 0);

          // double a = 10;
          // double b = 20;

          double c = 0 * 3;
          double d = 1 * 3;
          double e = 2 * 3;
          double f = 3 * 3;
          double g = 4 * 3;
          double h = 5 * 3;

          /// 三角形
          // plane.relativeLineTo(-a, -b);
          // plane.relativeLineTo(b, 0);
          // plane.relativeLineTo(-a, b);

          /// 小飞机
          plane.relativeLineTo(-g, e);
          plane.relativeLineTo(e, e);
          plane.relativeLineTo(e, -g);
          plane.relativeLineTo(-d, g);
          plane.relativeLineTo(d, d);
          plane.relativeLineTo(c, -h);
          plane.relativeMoveTo(-g, f);
          plane.relativeLineTo(-d, e);
          plane.relativeLineTo(e, -d);
          plane.relativeMoveTo(-g, h);
          plane.relativeLineTo(f, -d);

          plane.close();

          canvas.translate(tangent.position.dx, tangent.position.dy);
          canvas.rotate(1 * pi / 2 - tangent.angle - 0.8);
          canvas.drawPath(plane, paint..style = PaintingStyle.fill);
          canvas.rotate(-(1 * pi / 2 - tangent.angle - 0.8));
          canvas.translate(-tangent.position.dx, -tangent.position.dy);
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant AnimationPaint oldDelegate) =>
      (oldDelegate.scale != scale) ||
      (oldDelegate.offset != offset) ||
      (oldDelegate.animation != animation);
}

///
class MapPaint extends CustomPainter {
  ///
  MapPaint({
    required this.scale,
    required this.offset,
    required this.infoList,
    required this.index,
    required this.center,
    required this.dataList,
    required this.level,
    required this.province,
  }) : super(repaint: MapListenable([scale, index, offset]));

  /// 缩放
  final ValueNotifier<double> scale;

  /// 位移
  final ValueNotifier<Offset> offset;

  /// 高亮索引
  final ValueNotifier<int> index;

  /// 地图层级
  final int level;

  /// 数据
  final List<PointInfo> infoList;

  /// 数据
  final List<MerchantMapPoint> dataList;

  /// 中心
  final Point center;

  /// 起点省
  final String province;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.translate(offset.value.dx, offset.value.dy);
    canvas.scale(scale.value);
    final Paint paint = Paint()
      ..color = DSColors.primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2 * (1 / scale.value);

    final Paint paintFill = Paint()
      ..color = Colors.blue[900]!
      ..style = PaintingStyle.fill;

    final paintHeight = Paint()
      ..color = Colors.yellow
      ..style = PaintingStyle.fill;

    final Paint paintStock = Paint()
      ..color = Colors.yellow
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;

    for (int i = 0; i < infoList.length; i++) {
      final temp = infoList[i];
      for (final temp in temp.pathList ?? <List<Path>>[]) {
        for (final path in temp) {
          if (i == index.value) {
            /// 画高亮
            canvas.drawPath(path, paintHeight);
          }

          /// 画地图
          canvas.drawPath(path, paint);
          canvas.drawPath(path, paintFill);
        }
      }
    }

    for (final temp in infoList) {
      if (temp.center != null) {
        final textPainter = TextPainter(
          text: TextSpan(
            text: temp.name,
            style: const TextStyle(color: Colors.white, fontSize: 10),
          ),
          textAlign: TextAlign.center,
          textDirection: TextDirection.ltr,
        );

        textPainter.layout();
        textPainter.paint(
            canvas,
            Offset(temp.center!.x.toDouble() - textPainter.width / 2,
                temp.center!.y.toDouble() - textPainter.height / 2));
      }
    }

    /// 起点
    canvas.drawCircle(
        Offset(center.x.toDouble(), center.y.toDouble()), 3, paintHeight);

    canvas.drawCircle(
        Offset(center.x.toDouble(), center.y.toDouble()), 5, paintStock);

    const circle = 1;
    for (final temp in dataList) {
      if (province.isNotEmpty &&
          (temp.name ?? "").contains(province.substring(0, 2))) {
        continue;
      }
      canvas.drawCircle(
          Offset(temp.lng!, temp.lat!),
          3 * (1 / scale.value) +
              (circle - 1 / temp.children.length == 0
                  ? 1
                  : temp.children.length),
          paintHeight);

      canvas.drawCircle(
          Offset(temp.lng!, temp.lat!),
          5 * (1 / scale.value) +
              (circle - 1 / temp.children.length == 0
                  ? 1
                  : temp.children.length),
          paintStock);

      /// 第一层才需要画线
      if (level == 0) {
        Path path = Path();

        double p0x = center.x.toDouble();
        double p0y = center.y.toDouble();

        double p2x = temp.lng!;
        double p2y = temp.lat!;

        final p1x =
            center.x.toDouble() + (temp.lng! - center.x.toDouble()) * 0.25;
        final p1y =
            center.y.toDouble() + (temp.lat! - center.y.toDouble()) * 0.75;

        path.moveTo(p0x, p0y);

        path.quadraticBezierTo(p1x, p1y, p2x, p2y);

        /// 画曲线
        canvas.drawPath(path, paintStock);
      }
    }
  }

  @override
  bool shouldRepaint(covariant MapPaint oldDelegate) =>
      (oldDelegate.scale != scale) ||
      (oldDelegate.offset != offset) ||
      (oldDelegate.index != index);
}

///
class MapPaints extends CustomPainter {
  ///
  MapPaints({
    required this.scale,
    required this.offset,
    required this.infoList,
    required this.index,
    required this.center,
    required this.dataList,
    required this.level,
  }) : super(repaint: MapListenable([scale, index, offset]));

  /// 缩放
  final ValueNotifier<double> scale;

  /// 位移
  final ValueNotifier<Offset> offset;

  /// 高亮索引
  final ValueNotifier<int> index;

  /// 地图层级
  final int level;

  /// 数据
  final List<PointInfo> infoList;

  /// 数据
  final List<MerchantMapPoint> dataList;

  /// 中心
  final Point center;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.translate(offset.value.dx, offset.value.dy);
    canvas.scale(scale.value);
    final Paint paint = Paint()
      ..color = DSColors.primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2 * (1 / scale.value);

    final Paint paintFill = Paint()
      ..color = Colors.blue[900]!
      ..style = PaintingStyle.fill;

    final paintHeight = Paint()
      ..color = Colors.yellow
      ..style = PaintingStyle.fill;

    final Paint paintStock = Paint()
      ..color = Colors.yellow
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;

    for (int i = 0; i < infoList.length; i++) {
      final temp = infoList[i];
      for (final temp in temp.pathList ?? <List<Path>>[]) {
        for (final path in temp) {
          if (i == index.value) {
            /// 画高亮
            canvas.drawPath(path, paintHeight);
          }

          /// 画地图
          canvas.drawPath(path, paint);
          canvas.drawPath(path, paintFill);
        }
      }
    }

    for (final temp in infoList) {
      if (temp.center != null) {
        final textPainter = TextPainter(
          text: TextSpan(
            text: temp.name,
            style: const TextStyle(color: Colors.white, fontSize: 10),
          ),
          textAlign: TextAlign.center,
          textDirection: TextDirection.ltr,
        );

        textPainter.layout();
        textPainter.paint(
            canvas,
            Offset(temp.center!.x.toDouble() - textPainter.width / 2,
                temp.center!.y.toDouble() - textPainter.height / 2));
      }
    }

    /// 起点
    canvas.drawCircle(
        Offset(center.x.toDouble(), center.y.toDouble()), 3, paintHeight);

    canvas.drawCircle(
        Offset(center.x.toDouble(), center.y.toDouble()), 5, paintStock);

    const circle = 1;
    for (final temp in dataList) {
      canvas.drawCircle(
          Offset(temp.lng!, temp.lat!),
          3 * (1 / scale.value) +
              (circle - 1 / temp.children.length == 0
                  ? 1
                  : temp.children.length),
          paintHeight);

      canvas.drawCircle(
          Offset(temp.lng!, temp.lat!),
          5 * (1 / scale.value) +
              (circle - 1 / temp.children.length == 0
                  ? 1
                  : temp.children.length),
          paintStock);

      /// 第一层才需要画线
      if (level == 0) {
        Path path = Path();

        double p0x = center.x.toDouble();
        double p0y = center.y.toDouble();

        double p2x = temp.lng!;
        double p2y = temp.lat!;

        final p1x =
            center.x.toDouble() + (temp.lng! - center.x.toDouble()) * 0.25;
        final p1y =
            center.y.toDouble() + (temp.lat! - center.y.toDouble()) * 0.75;

        path.moveTo(p0x, p0y);

        path.quadraticBezierTo(p1x, p1y, p2x, p2y);

        /// 画曲线
        canvas.drawPath(path, paintStock);
      }
    }
  }

  @override
  bool shouldRepaint(covariant MapPaint oldDelegate) =>
      (oldDelegate.scale != scale) ||
      (oldDelegate.offset != offset) ||
      (oldDelegate.index != index);
}

///
class MapListenable extends Listenable {
  ///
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
  static MerchantMapController getInstance() {
    controller ??= MerchantMapController();
    return controller!;
  }

  ///
  Future<void> getMapDataById(
      {int? code, required Function(Map<String, dynamic>) success}) async {
    final String url =
        "https://geo.datav.aliyun.com/areas_v3/bound/geojson?code=${code ?? 100000}_full";
    // HttpControl().requit<Map<String, dynamic>>(url).then((value) {
    //   success(value);
    // });
    final value = await ApiClient().get<Map<String, dynamic>>(url);
    success(value.data ?? <String, dynamic>{});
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
    this.pointList,
    this.level,
  });

  /// 名称
  late String name;

  /// 层级
  String? level;

  /// 地图中心
  Point? center;

  /// 地图编码
  int? adCode;

  /// 父级地图编码
  int? parentCode;

  /// 路径列表
  List<List<Path>>? pathList;

  /// 点列表
  List<List<List<Point>>>? pointList;
}
