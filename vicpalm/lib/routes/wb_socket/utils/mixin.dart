import 'dart:convert';
import 'dart:typed_data';

import 'package:buffer/buffer.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';

///
mixin WBSocketUtilMixin {
  /// 地址
  final socketConnectUrl =
      'test.vicpalm.com'; // kReleaseMode ? 'lpush.vicpalm.com'
  /// 端口
  final socketConnectPort = 9090;

  /// 心跳代码
  final pingCode = 1;

  /// 推送代码
  final pushCode = 2;

  /// 登录代码
  final signInCode = 3;

  /// 心跳数据
  List<int> get pingBytes =>
      packageData(pingCode) ?? Uint8List.fromList([0, 4, 0, 0, 0, pingCode]);

  /// 是否心跳
  bool isPing(List<int> bytes) {
    return bytes.length > 5 && bytes[5] == pingCode;
  }

  /// 是否推送
  bool isPush(List<int> bytes) {
    return bytes.length > 5 && bytes[5] == pushCode;
  }

  /// 是否登录
  bool isSignIn(List<int> bytes) {
    return bytes.length > 5 && bytes[5] == signInCode;
  }

  /// 解析数据
  Map<String, dynamic>? parseData(List<int> data) {
    try {
      final _reader = ByteDataReader();
      int _len = 0;
      _reader.add(data);
      _len = _reader.readUint16(Endian.big) - 4;
      _reader.readInt32(Endian.big);
      final _bytes = _reader.read(_len);
      if (_bytes.isNotEmpty) {
        final _jsonString = utf8.decode(_bytes);
        return json.decode(_jsonString) as Map<String, dynamic>?;
      }
    } catch (error, stackTrace) {
      Logger().error(
        'socket parse data error',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// 打包数据
  List<int>? packageData(int code, {Map<String, dynamic>? data}) {
    try {
      final _writer = ByteDataWriter();
      final _json = json.encode(data);
      final _jsonBytes = utf8.encode(_json);
      final _len = _jsonBytes.length + 4;
      _writer.writeUint16(_len, Endian.big);
      _writer.writeInt32(code, Endian.big);
      _writer.write(_jsonBytes);
      return _writer.toBytes();
    } catch (error, stackTrace) {
      Logger().error(
        'socket package data error',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }
}
