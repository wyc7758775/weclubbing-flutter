import 'package:logger/logger.dart' as log;

import 'package:com_weclubbing_vicpalm/constants/env.dart';

///
class Logger {
  /// 单例
  factory Logger() {
    _singleton ??= Logger._();
    return _singleton!;
  }

  /// 单例
  static Logger? _singleton;

  /// 单例
  static final log.Logger _logger = log.Logger(
    printer: log.PrettyPrinter(
      stackTraceBeginIndex: 0,
      methodCount: 5,
      errorMethodCount: 10,
      lineLength: 200,
      colors: true,
      printEmojis: true,
      printTime: false,
      excludeBox: const {},
      noBoxingByDefault: false,
    ),
  );

  /// 构造
  Logger._();

  /// verbose 消息
  void verbose(
    dynamic message, {
    dynamic error,
    StackTrace? stackTrace,
    bool showInRelease = false,
  }) {
    if (Env.isRelease && !showInRelease) {
      return;
    }
    _logger.v(message, error, stackTrace);
  }

  /// debug 消息
  void debug(
    dynamic message, {
    dynamic error,
    StackTrace? stackTrace,
    bool showInRelease = false,
  }) {
    if (Env.isRelease && !showInRelease) {
      return;
    }
    _logger.d(message, error, stackTrace);
  }

  /// info 消息
  void info(
    dynamic message, {
    dynamic error,
    StackTrace? stackTrace,
    bool showInRelease = false,
  }) {
    if (Env.isRelease && !showInRelease) {
      return;
    }
    _logger.i(message, error, stackTrace);
  }

  /// warn 消息
  void warn(
    dynamic message, {
    dynamic error,
    StackTrace? stackTrace,
    bool showInRelease = false,
  }) {
    if (Env.isRelease && !showInRelease) {
      return;
    }
    _logger.w(message, error, stackTrace);
  }

  /// error 消息
  void error(
    dynamic message, {
    dynamic error,
    StackTrace? stackTrace,
    bool showInRelease = false,
  }) {
    if (Env.isRelease && !showInRelease) {
      return;
    }
    _logger.e(message, error, stackTrace);
  }
}
