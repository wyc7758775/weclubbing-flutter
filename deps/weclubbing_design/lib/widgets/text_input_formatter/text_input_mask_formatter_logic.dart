part of 'text_input_formatter.dart';

/// 格式表达符号
/// 0 : 必填数字(0-9)，如[000]将允许输入三位数字：123
/// 9 : 可选数字(0-9)，如[00099]将允许输入最多五位数字，但至少三位
/// А : 必填字母(a-z 或者 A-Z)，如[AAA]将允许输入三个字母：abc
/// а : 可选字母(a-z 或者 A-Z)，如[ААааa]允许输入三到六个字母
/// Z : 必填符号(数字或字母)(0-9 或者 a-z 或者 A-Z)
/// z : 可选符号(数字或字母)(0-9 或者 a-z 或者 A-Z)
/// # : 必填符号(除换行符外的任意字符)
/// * : 可选符号(除换行符外的任意字符)
/// 格式表达符号必须包含在[]块中
final blocksRegExp = RegExp(r'\[[0*9*A*a*Z*z*\#*\**]+\]');

/// 获取格式表达字符的正则
RegExp _getMaskRegExp(String value) {
  switch (value) {
    case '0':
      return RegExp('[0-9]{1}');
    case '9':
      return RegExp('[0-9]?');
    case 'A':
      return RegExp('([a-z]|[A-Z]){1}');
    case 'a':
      return RegExp('([a-z]|[A-Z])?');
    case 'Z':
      return RegExp('([0-9]|[a-z]|[A-Z]){1}');
    case 'z':
      return RegExp('([0-9]|[a-z]|[A-Z])?');
    case '#':
      return RegExp('.{1}');
    default:
      return RegExp('.?');
  }
}

///
class DSTextInputMaskFormatterMatch {
  ///
  const DSTextInputMaskFormatterMatch({
    required this.start,
    required this.end,
  });

  /// 结束位置
  final int start;

  /// 开始位置
  final int end;
}

/// 格式表达类
class DSTextInputMaskFormatterMask {
  /// 构造
  DSTextInputMaskFormatterMask({
    required this.mask,
    required this.isMask,
  }) {
    if (isMask) {
      regExp = _getMaskRegExp(mask);
    } else {
      scanValue = mask;
    }
  }

  /// 字符值、表达式符号
  String mask;

  /// 是否格式表达
  bool isMask;

  /// 正则
  RegExp? regExp;

  /// 是否纯字符
  bool get isStatic => !isMask;

  /// 是否可选
  bool get isOptionalMask =>
      mask == '9' || mask == 'a' || mask == 'z' || mask == '*';

  /// 匹配首个下标，无匹配返回 -1
  DSTextInputMaskFormatterMatch? firstMatch(String input, int start) {
    if (isMask) {
      final _matchs = regExp!.allMatches(input, start);
      if (_matchs.isNotEmpty) {
        return DSTextInputMaskFormatterMatch(
          start: _matchs.first.start,
          end: _matchs.first.end,
        );
      }
    } else {
      final _start = input.indexOf(mask, start);
      if (_start > -1) {
        return DSTextInputMaskFormatterMatch(
          start: _start,
          end: _start + mask.length,
        );
      }
    }
  }

  /// 扫描后的值
  String? scanValue;
}

/// 文字输入格式化逻辑类
class DSTextInputMaskFormatterLogic {
  /// 构造
  DSTextInputMaskFormatterLogic(this.mask) {
    _parseMask(mask);
  }

  /// 格式表达式
  final String mask;

  /// 格式表达式数组
  List<DSTextInputMaskFormatterMask> get parsedMaskList => _parsedMaskList;
  final _parsedMaskList = <DSTextInputMaskFormatterMask>[];

  /// 重置scan value
  void _resetParsedMaskList(int index) {
    if (index == 0 || index == 1) {
      for (final _m in _parsedMaskList) {
        if (_m.isMask) {
          _m.scanValue = null;
        }
      }
    }
  }

  /// 是否含有格式表达式
  bool get _validMask => _parsedMaskList.isNotEmpty;

  /// 分段扫描的下标，0,1,2,3(0扫一段，1-3扫三段)
  int _scanIndex = 0;

  /// 设置分段扫描的下标
  void _setScanIndex(int index) {
    if (index == 0 || index == 1) {
      _scanIndex = 0;
    } else {
      _scanIndex += 1;
    }
  }

  /// 上一次传入的字符
  String _oldText = '';

  /// 设置上一次传入的字符
  void _setOldText(String text, int index) {
    if (index == 0 || index == 1) {
      // 重置上一次传入的字符
      _oldText = text;
    } else {
      _oldText += text;
    }
  }

  /// 格式化(0扫一段，1-3扫三段)
  String excute(String text, int index) {
    // 重置 scan value
    _resetParsedMaskList(index);
    // 无表达式或者传入文字为空，原路返回
    if (!_validMask || text.isEmpty) {
      _setOldText(text, index);
      return text;
    }
    _setScanIndex(index);
    // 是否增长
    final _grow = text.length > _oldText.length;
    // 新传入的字符长度
    final _textLen = text.length;
    final _maskLen = _parsedMaskList.length;
    // 需要返回的字符
    String newText = '';
    // 扫描下标
    int _scanStart = 0;
    // 循环扫描，匹配表达式
    for (; _scanIndex < _maskLen; _scanIndex++) {
      final _m = _parsedMaskList[_scanIndex];
      final _firstMatch = _m.firstMatch(text, _scanStart);
      // 若匹配
      if (_firstMatch != null) {
        // 重置扫描下标为匹配的结束下标
        _scanStart = _firstMatch.end;
        // 1、静态字符匹配，直接添加
        if (_m.isStatic) {
          // TODO 考虑是否增长或减短
          newText += _m.scanValue ?? _m.mask;
          continue;
        }
        // 2、表达式匹配
        else {
          // 裁剪字符
          _m.scanValue = text.substring(_firstMatch.start, _firstMatch.end);
          newText += _m.scanValue!;
        }
      }
      // 不匹配，若为静态字符
      else if (_m.isStatic) {
        // 输入增长，直接添加
        if (_grow) {
          newText += _m.scanValue ?? _m.mask;
        }
        // TODO 考虑减短
        continue;
      }
      // 不匹配，若为表达式，则中断
      else if (_m.isMask) {
        // && !_m.isOptionalMask
        break;
      }
      // 若超出扫描范围，则中断
      if (_scanStart >= _textLen) {
        break;
      }
    }
    _setOldText(newText, index);
    return newText;
  }

  /// 解析格式表达式
  void _parseMask(String mask) {
    // 清除
    _parsedMaskList.clear();

    /// 格式表达式长度
    final _maskLen = mask.length;
    // 匹配格式表达式
    final _matchs = blocksRegExp.allMatches(mask);
    // 匹配格式表达式长度
    final _matchsLen = _matchs.length;
    // 上一个匹配格式表达式的结束位置
    int _prevEnd = 0;
    // 循环匹配格式表达式
    for (var i = 0; i < _matchsLen; i++) {
      final m = _matchs.elementAt(i);
      final _isLast = i == _matchsLen - 1;
      // 匹配格式表达式字符
      final _matchMask = m[0];
      // 有效判断
      if (_matchMask != null) {
        // 开始位置
        final _start = m.start;
        // 结束位置
        final _end = m.end;
        // 切出前一段纯字符
        if (_start > _prevEnd) {
          _parsedMaskList.add(
            DSTextInputMaskFormatterMask(
              mask: mask.substring(_prevEnd, _start),
              isMask: false,
            ),
          );
        }
        // 切出当前的匹配格式表达式字符
        if (_start >= _prevEnd) {
          final _mask = mask.substring(_start, _end);
          // 去除[]块
          final _maskList =
              _mask.replaceAll('[', '').replaceAll(']', '').split('');
          _parsedMaskList.addAll(
            _maskList.map(
              (e) => DSTextInputMaskFormatterMask(
                mask: e,
                isMask: true,
              ),
            ),
          );
        }
        // 重置上一个匹配格式表达式的结束位置
        _prevEnd = _end;
        // 若是最后一个匹配表达式，切出后面的匹配格式表达式字符
        if (_isLast && _maskLen > _end) {
          _parsedMaskList.add(
            DSTextInputMaskFormatterMask(
              mask: mask.substring(_prevEnd, _maskLen),
              isMask: false,
            ),
          );
        }
      }
    }
  }
}
