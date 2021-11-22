import 'package:flutter/services.dart';
import 'package:sensors_plus/sensors_plus.dart';

/// 设备旋转方向监听器
Stream<DeviceOrientation> deviceOrientationListener = accelerometerEvents
    .map<DeviceOrientation>(_accelerometerEventToDeviceOrientation)
    .distinct();

/// 当前设备旋转方向，默认竖屏
DeviceOrientation get currentDeviceOrientation => _lastKnownOrientation;
DeviceOrientation _lastKnownOrientation = DeviceOrientation.portraitUp;

/// 设备旋转方向回调
DeviceOrientation _accelerometerEventToDeviceOrientation(
    AccelerometerEvent event) {
  final absoluteX = event.x.abs();
  final absoluteY = event.y.abs();
  final absoluteZ = event.z.abs();

  if (absoluteZ > absoluteX && absoluteZ > absoluteY) {
    return _lastKnownOrientation;
  }

  late DeviceOrientation orientation;
  if (absoluteX > absoluteY) {
    orientation = event.x > 0
        ? DeviceOrientation.landscapeRight
        : DeviceOrientation.landscapeLeft;
  } else {
    orientation = event.y > 0
        ? DeviceOrientation.portraitUp
        : DeviceOrientation.portraitDown;
  }

  _lastKnownOrientation = orientation;
  return orientation;
}
