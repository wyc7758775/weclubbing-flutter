part of 'text_input_formatter.dart';

/// 文字输入格式化类
class DSTextInputMaskFormatter extends TextInputFormatter {
  /// 构造
  DSTextInputMaskFormatter({
    required String mask,
  })  : _mask = mask,
        _maskLogic = DSTextInputMaskFormatterLogic(mask);

  /// 格式表达式
  final String _mask;

  /// 格式表达式
  String get mask => _mask;

  /// 格式化逻辑
  final DSTextInputMaskFormatterLogic _maskLogic;

  /// 校验是否通过
  bool get valid {
    bool _valid = true;
    for (final _m in _maskLogic.parsedMaskList) {
      if (!_m.isOptionalMask && _m.scanValue == null) {
        _valid = false;
        break;
      }
    }
    return _valid;
  }

  /// 校验通过，返回带mask字符
  String? get maskValue {
    if (valid) {
      return _maskLogic.parsedMaskList.map((e) => e.scanValue ?? '').join();
    }
  }

  /// 校验通过，返回不带mask字符
  String? get unmaskValue {
    if (valid) {
      String _value = '';
      for (final _m in _maskLogic.parsedMaskList) {
        if (!_m.isStatic) {
          _value += _m.scanValue ?? '';
        }
      }
      return _value;
    }
  }

  /// 格式化入口
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    return _selectionAwareTextManipulation(
      newValue,
      (substring, index) {
        return _maskLogic.excute(substring, index);
      },
    );
  }
}

/// 文本操作，支持选中（一段或三段）
TextEditingValue _selectionAwareTextManipulation(
  TextEditingValue value,
  String Function(String substring, int index) substringManipulation,
) {
  // 选中开始位置
  final int selectionStartIndex = value.selection.start;
  // 选中结束位置
  final int selectionEndIndex = value.selection.end;
  // 新的文本
  String manipulatedText;
  TextSelection? manipulatedSelection;
  // 若无选中位置，直接处理（一段）
  if (selectionStartIndex < 0 || selectionEndIndex < 0) {
    manipulatedText = substringManipulation(value.text, 0);
  }
  // 若有选中位置，分段处理（三段）
  else {
    // 第一段，选中前的文本
    final String beforeSelection = substringManipulation(
      value.text.substring(0, selectionStartIndex),
      1,
    ); // 第二段，选中中的文本
    final String inSelection = substringManipulation(
      value.text.substring(selectionStartIndex, selectionEndIndex),
      2,
    ); // 第三段，选中后的文本
    final String afterSelection = substringManipulation(
      value.text.substring(selectionEndIndex),
      3,
    );
    // 处理完成后，集合三段
    manipulatedText = beforeSelection + inSelection + afterSelection;
    // 处理文本选中位置
    if (value.selection.baseOffset > value.selection.extentOffset) {
      manipulatedSelection = value.selection.copyWith(
        baseOffset: beforeSelection.length + inSelection.length,
        extentOffset: beforeSelection.length,
      );
    } else {
      manipulatedSelection = value.selection.copyWith(
        baseOffset: beforeSelection.length,
        extentOffset: beforeSelection.length + inSelection.length,
      );
    }
  }
  return TextEditingValue(
    text: manipulatedText,
    selection:
        manipulatedSelection ?? const TextSelection.collapsed(offset: -1),
    composing:
        manipulatedText == value.text ? value.composing : TextRange.empty,
  );
}
