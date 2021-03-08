import 'package:logger/logger.dart';

import 'package:weclubbing/constants/env.dart';

///
class MLogger {
  /// 初始化
  MLogger(this.logger);

  /// logger 实例
  final Logger logger;

  /// verbose 消息
  void verbose(
    dynamic message, {
    dynamic? error,
    bool showInRelease = false,
    StackTrace? stackTrace,
  }) {
    if (Env.isRelease && !showInRelease) {
      return;
    }
    logger.v(message, error, stackTrace);
  }

  /// debug 消息
  void debug(
    dynamic message, {
    dynamic? error,
    bool showInRelease = false,
    StackTrace? stackTrace,
  }) {
    if (Env.isRelease && !showInRelease) {
      return;
    }
    logger.d(message, error, stackTrace);
  }

  /// info 消息
  void info(
    dynamic message, {
    dynamic? error,
    bool showInRelease = false,
    StackTrace? stackTrace,
  }) {
    if (Env.isRelease && !showInRelease) {
      return;
    }
    logger.i(message, error, stackTrace);
  }

  /// warn 消息
  void warn(
    dynamic message, {
    dynamic? error,
    bool showInRelease = false,
    StackTrace? stackTrace,
  }) {
    if (Env.isRelease && !showInRelease) {
      return;
    }
    logger.w(message, error, stackTrace);
  }

  /// error 消息
  void error(
    dynamic message, {
    dynamic? error,
    bool showInRelease = false,
    StackTrace? stackTrace,
  }) {
    if (Env.isRelease && !showInRelease) {
      return;
    }
    logger.e(message, error, stackTrace);
  }

  /// wtf 消息
  void wtf(
    dynamic message, {
    dynamic? error,
    bool showInRelease = false,
    StackTrace? stackTrace,
  }) {
    if (Env.isRelease && !showInRelease) {
      return;
    }
    logger.wtf(message, error, stackTrace);
  }
}
