import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../theme/theme_2.dart';

import '../button/button.dart';
import '../loading/loading.dart';
import '../overlay/overlay.dart';
import '../picker/picker.dart';

/// 时间选择类型
enum DSDatetimePickerType {
  /// 年月日
  date,

  /// 时分
  time,

  /// 年月日时分
  dateTime,

  /// 年月日时
  dateHour,

  /// 年月
  yearMonth,

  /// 月天
  monthDay,
}

/// 回调
typedef DSDatetimePickerCallback = Function(DateTime value);

/// 时间选择
class DSDatetimePicker extends StatefulWidget {
  /// 弹框键
  static const String _datetimePickerKey = '_datetimePickerKey';

  /// 弹框
  static DSOverlayFutureFunc show({
    DSDatetimePickerType type = DSDatetimePickerType.dateTime,
    String? title,
    String confirmText = "确认",
    String cancelText = "取消",
    bool showToolbar = true,
    DSPickerToolbarPosition toolbarPosition = DSPickerToolbarPosition.top,
    bool loading = false,
    double itemHeight = 48.0,
    int visibleItemCount = 5,
    DateTime? defaultDate,
    DateTime? minDate,
    DateTime? maxDate,
    DSDatetimePickerCallback? onCancel,
    DSDatetimePickerCallback? onConfirm,
    DSDatetimePickerCallback? onItemChange,
    DSDatetimePickerCallback? onChange,
    TextStyle? textStyle,
    TextStyle? titleTextStyle,
    TextStyle? cancelTextStyle,
    TextStyle? confirmTextStyle,
    DSButtonThemeData? buttonThemeData,
    DSLoadingThemeData? loadingThemeData,
    DSPickerThemeData? pickerThemeData,

    /// 请看 [DSOverlay.showAnimationWidget]
    Duration animationDuration = DSThemeAnimationDuration,
    Duration animationReverseDuration = DSThemeAnimationDuration,
    DSOverlayAnimation maskAnimation = DSOverlayFadeAnimation,
    DSOverlayAnimation contentAnimation = DSOverlaySlideUpDownAnimation,

    /// 请看[DSOverlay.showEnhancedWidget]
    DSOverlayBackButtonBehavior backButtonBehavior =
        DSOverlayBackButtonBehavior.close,
    Duration? duration,
    Color maskColor = const Color(0xB3000000),
    bool allowClick = false,
    bool clickClose = true,
    bool crossPage = false,
    bool onlyOne = true,
    bool enableKeyboardSafeArea = false,
    bool ignoreContentClick = false,
    DSOverlayFutureFunc? onShowStart,
    DSOverlayFutureFunc? onShow,
    DSOverlayFutureFunc? onShowEnd,
    DSOverlayFutureFunc? onCloseStart,
    DSOverlayFutureFunc? onClose,
    DSOverlayFutureFunc? onCloseEnd,
  }) {
    late DSDatetimePickerCallback _onCancel;
    late DSDatetimePickerCallback _onConfirm;

    Widget _builder(DSOverlayFutureFunc cancel) {
      return DSPickerTheme.merge(
        data: pickerThemeData,
        child: DSDatetimePicker(
          type: type,
          title: title,
          confirmText: confirmText,
          cancelText: cancelText,
          showToolbar: showToolbar,
          toolbarPosition: toolbarPosition,
          loading: loading,
          itemHeight: itemHeight,
          visibleItemCount: visibleItemCount,
          defaultDate: defaultDate,
          minDate: minDate,
          maxDate: maxDate,
          onCancel: _onCancel,
          onConfirm: _onConfirm,
          onChange: onChange,
          textStyle: textStyle,
          titleTextStyle: titleTextStyle,
          cancelTextStyle: cancelTextStyle,
          confirmTextStyle: confirmTextStyle,
          buttonThemeData: buttonThemeData,
          loadingThemeData: loadingThemeData,
        ),
      );
    }

    Widget _contentAnimation(
      AnimationController controller,
      DSOverlayFutureFunc cancelFunc,
      Widget child,
    ) {
      final _child = Builder(
        builder: (context) {
          return Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                color: DSPickerTheme.of(context).pickerBackgroundColor,
                child: SafeArea(
                  left: false,
                  top: false,
                  right: false,
                  bottom: true,
                  child: child,
                ),
              ),
            ],
          );
        },
      );
      return contentAnimation(controller, cancelFunc, _child);
    }

    final cancel = DSOverlay.showAnimationWidget(
      /// 请看 [DSOverlay.showAnimationWidget]
      builder: _builder,
      animationDuration: animationDuration,
      animationReverseDuration: animationReverseDuration,
      maskAnimation: maskAnimation,
      contentAnimation: _contentAnimation,

      /// 请看[DSOverlay.showEnhancedWidget]
      groupKey: _datetimePickerKey,
      backButtonBehavior: backButtonBehavior,
      duration: duration,
      maskColor: maskColor,
      allowClick: allowClick,
      clickClose: clickClose,
      crossPage: crossPage,
      onlyOne: onlyOne,
      enableKeyboardSafeArea: enableKeyboardSafeArea,
      ignoreContentClick: ignoreContentClick,
      onShowStart: onShowStart,
      onShow: onShow,
      onShowEnd: onShowEnd,
      onCloseStart: onCloseStart,
      onClose: onClose,
      onCloseEnd: onCloseEnd,
    );
    _onCancel = (v) async {
      await cancel();
      if (onCancel != null) {
        onCancel(v);
      }
    };
    _onConfirm = (v) async {
      await cancel();
      if (onConfirm != null) {
        onConfirm(v);
      }
    };
    return cancel;
  }

  /// 构造
  const DSDatetimePicker({
    Key? key,
    this.type = DSDatetimePickerType.dateTime,
    this.title,
    this.confirmText = "确认",
    this.cancelText = "取消",
    this.showToolbar = false,
    this.toolbarPosition = DSPickerToolbarPosition.top,
    this.loading = false,
    this.itemHeight = 48.0,
    this.visibleItemCount = 5,
    this.defaultDate,
    this.minDate,
    this.maxDate,
    this.onConfirm,
    this.onCancel,
    this.onChange,
    this.textStyle,
    this.titleTextStyle,
    this.cancelTextStyle,
    this.confirmTextStyle,
    this.buttonThemeData,
    this.loadingThemeData,
    this.pickerThemeData,
  })  : assert(itemHeight > 0),
        assert(visibleItemCount > 0),
        super(key: key);

  /// 时间选择类型
  final DSDatetimePickerType type;

  /// 顶部栏标题
  final String? title;

  /// 确认按钮文字
  final String confirmText;

  /// 取消按钮文字
  final String cancelText;

  /// 是否显示顶部栏
  final bool showToolbar;

  /// 顶部栏位置，可选值为bottom
  final DSPickerToolbarPosition toolbarPosition;

  /// 是否显示加载状态
  final bool loading;

  /// 选项高度
  final double itemHeight;

  /// 可见的选项个数
  final int visibleItemCount;

  /// 默认选中的日期
  final DateTime? defaultDate;

  /// 最小选中的日期
  final DateTime? minDate;

  /// 最大选中的日期
  final DateTime? maxDate;

  /// 点击取消按钮时触发
  final DSDatetimePickerCallback? onCancel;

  /// 点击完成按钮时触发
  final DSDatetimePickerCallback? onConfirm;

  /// 选项改变时触发
  final DSDatetimePickerCallback? onChange;

  /// 选项文本样式
  final TextStyle? textStyle;

  /// 标题文本样式
  final TextStyle? titleTextStyle;

  /// 取消按钮文本样式
  final TextStyle? cancelTextStyle;

  /// 确认按钮文本样式
  final TextStyle? confirmTextStyle;

  /// 按钮主题
  final DSButtonThemeData? buttonThemeData;

  /// 加载主题
  final DSLoadingThemeData? loadingThemeData;

  /// 自定义主题
  final DSPickerThemeData? pickerThemeData;

  @override
  _DSDatetimePicker createState() => _DSDatetimePicker();
}

class _DSDatetimePicker extends State<DSDatetimePicker> {
  /// 选中的时间
  DateTime _date = DateTime.now();

  /// 最小的时间
  DateTime _minDate = DateTime.now().subtract(const Duration(days: 365));

  /// 最大的时间
  DateTime _maxDate = DateTime.now().add(const Duration(days: 365));

  /// 选中时间与最小时间是否处于同一年
  bool get _isSameYearOfMinDate => _minDate.year == _date.year;

  /// 选中时间与最大时间是否处于同一年
  bool get _isSameYearOfMaxDate => _maxDate.year == _date.year;

  /// 选中时间与最小时间是否处于同一月
  bool get _isSameMonthOfMinDate =>
      _isSameYearOfMinDate && _minDate.month == _date.month;

  /// 选中时间与最大时间是否处于同一月
  bool get _isSameMonthOfMaxDate =>
      _isSameYearOfMaxDate && _maxDate.month == _date.month;

  /// 选中时间与最小时间是否处于同一天
  bool get _isSameDayOfMinDate =>
      _isSameMonthOfMinDate && _minDate.day == _date.day;

  /// 选中时间与最大时间是否处于同一天
  bool get _isSameDayOfMaxDate =>
      _isSameMonthOfMaxDate && _maxDate.day == _date.day;

  /// 选中时间与最小时间是否处于同一时
  bool get _isSameHourOfMinDate =>
      _isSameDayOfMinDate && _minDate.hour == _date.hour;

  /// 选中时间与最大时间是否处于同一时
  bool get _isSameHourOfMaxDate =>
      _isSameDayOfMaxDate && _maxDate.hour == _date.hour;

  /// 年集合
  List<DSPickerDataItem> get _years {
    final List<DSPickerDataItem> value = [];
    final minYear = _minDate.year;
    final subYears = _maxDate.year - minYear + 1;
    List.generate(subYears, (int index) {
      final year = (minYear + index).toString();
      value.add(DSPickerDataItem(
        name: year,
        value: year,
      ));
    });
    return value;
  }

  /// 月集合
  List<DSPickerDataItem> get _months {
    final List<DSPickerDataItem> value = [];
    final int minMonth = _isSameYearOfMinDate ? _minDate.month : 1;
    final int maxMonth = _isSameYearOfMaxDate ? _maxDate.month : 12;
    final subMonths = maxMonth - minMonth + 1;
    List.generate(subMonths, (int index) {
      final month = (minMonth + index).toString();
      value.add(DSPickerDataItem(
        name: month,
        value: month,
      ));
    });
    return value;
  }

  /// 日集合
  List<DSPickerDataItem> get _days {
    final List<DSPickerDataItem> value = [];
    final int minDay = _isSameMonthOfMinDate ? _minDate.day : 1;
    final int maxDay = _isSameMonthOfMaxDate
        ? _maxDate.day
        : _daysInMonth(_date.year, _date.month);
    final subDays = maxDay - minDay + 1;
    List.generate(subDays, (int index) {
      final day = (minDay + index).toString();
      value.add(DSPickerDataItem(
        name: day,
        value: day,
      ));
    });
    return value;
  }

  /// 时集合
  List<DSPickerDataItem> get _hours {
    final List<DSPickerDataItem> value = [];
    final int minHour = _isSameDayOfMinDate ? _minDate.hour : 0;
    final int maxHour = _isSameDayOfMaxDate ? _maxDate.hour : 23;
    final subHours = maxHour - minHour + 1;
    List.generate(subHours, (int index) {
      final hour = (minHour + index).toString();
      value.add(DSPickerDataItem(
        name: hour,
        value: hour,
      ));
    });
    return value;
  }

  /// 分集合
  List<DSPickerDataItem> get _minutes {
    final List<DSPickerDataItem> value = [];
    final int minMinute = _isSameHourOfMinDate ? _minDate.minute : 0;
    final int maxMinute = _isSameHourOfMaxDate ? _maxDate.minute : 59;
    final subMinutes = maxMinute - minMinute + 1;
    List.generate(subMinutes, (int index) {
      final minute = (minMinute + index).toString();
      value.add(DSPickerDataItem(
        name: minute,
        value: minute,
      ));
    });
    return value;
  }

  /// 更新状态
  void changeState({
    bool initState = false,
  }) {
    if (initState) {
      if (widget.defaultDate != null) {
        _date = widget.defaultDate!;
      }
      if (widget.minDate != null) {
        _minDate = widget.minDate!;
      }
      if (widget.maxDate != null) {
        _maxDate = widget.maxDate!;
      }
      assert(_date.isAfter(_minDate) || _date == _minDate, "默认时间必须在最小时间之后");
      assert(_date.isBefore(_maxDate) || _date == _maxDate, "默认时间必须在最大时间之前");
      assert(_minDate.isBefore(_maxDate), "最小时间必须在最大时间之前");
    } else {
      if (_date.isBefore(_minDate)) {
        _date = _minDate;
      }
      if (_date.isAfter(_maxDate)) {
        _date = _maxDate;
      }
      setState(() {});
    }
  }

  @override
  void initState() {
    changeState(initState: true);
    super.initState();
  }

  @override
  void didUpdateWidget(DSDatetimePicker oldWidget) {
    changeState();
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) {
    final years = _years;
    final months = _months;
    final days = _days;
    final hours = _hours;
    final minutes = _minutes;
    final List<List<DSPickerDataItem>> _data = [];
    final List<int> _indexes = [];
    switch (widget.type) {
      // 年月日
      case DSDatetimePickerType.date:
        _data.addAll([years, months, days]);
        _indexes.addAll([
          _indexOf(years, _date.year.toString()),
          _indexOf(months, _date.month.toString()),
          _indexOf(days, _date.day.toString()),
        ]);
        break;
      // 时分
      case DSDatetimePickerType.time:
        _data.addAll([hours, minutes]);
        _indexes.addAll([_date.hour, _date.minute]);
        break;
      // 年月日时分
      case DSDatetimePickerType.dateTime:
        _data.addAll([years, months, days, hours, minutes]);
        _indexes.addAll([
          _indexOf(years, _date.year.toString()),
          _indexOf(months, _date.month.toString()),
          _indexOf(days, _date.day.toString()),
          _indexOf(hours, _date.hour.toString()),
          _indexOf(minutes, _date.minute.toString()),
        ]);
        break;
      // 年月日时
      case DSDatetimePickerType.dateHour:
        _data.addAll([years, months, days, hours]);
        _indexes.addAll([
          _indexOf(years, _date.year.toString()),
          _indexOf(months, _date.month.toString()),
          _indexOf(days, _date.day.toString()),
          _indexOf(hours, _date.hour.toString()),
        ]);
        break;
      // 年月
      case DSDatetimePickerType.yearMonth:
        _data.addAll([years, months]);
        _indexes.addAll([
          _indexOf(years, _date.year.toString()),
          _indexOf(months, _date.month.toString()),
        ]);
        break;
      // 月天
      case DSDatetimePickerType.monthDay:
        _data.addAll([months, days]);
        _indexes.addAll([
          _indexOf(months, _date.month.toString()),
          _indexOf(days, _date.day.toString()),
        ]);
        break;
    }
    return DSPicker(
      data: _data,
      level: _data.length,
      title: widget.title,
      confirmText: widget.confirmText,
      cancelText: widget.cancelText,
      showToolbar: widget.showToolbar,
      toolbarPosition: widget.toolbarPosition,
      loading: widget.loading,
      itemHeight: widget.itemHeight,
      visibleItemCount: widget.visibleItemCount,
      defaultIndexes: _indexes,
      onConfirm: handleConfirm,
      onCancel: handleCancel,
      onChange: handleChange,
      textStyle: widget.textStyle,
      titleTextStyle: widget.titleTextStyle,
      cancelTextStyle: widget.cancelTextStyle,
      confirmTextStyle: widget.confirmTextStyle,
      buttonThemeData: widget.buttonThemeData,
      loadingThemeData: widget.loadingThemeData,
    );
  }

  /// 年月所包含天数
  int _daysInMonth(int year, int month) => DateTime(year, month + 1, 0).day;

  /// 取下标
  int _indexOf(List<DSPickerDataItem> values, String valueString) {
    final index = values.indexWhere(
      (DSPickerDataItem e) => e.name == valueString,
    );
    return index >= 0 ? index : 0;
  }

  void handleChange(
    List<String?> values,
    List<int> indexes,
  ) {
    int year = _date.year;
    int month = _date.month;
    int day = _date.day;
    int hour = _date.hour;
    int minute = _date.minute;
    switch (widget.type) {
      // 年月日
      case DSDatetimePickerType.date:
        year = int.parse(values[0]!);
        month = int.parse(values[1]!);
        day = int.parse(values[2]!);
        break;
      // 时分
      case DSDatetimePickerType.time:
        hour = int.parse(values[0]!);
        minute = int.parse(values[1]!);
        break;
      // 年月日时分
      case DSDatetimePickerType.dateTime:
        year = int.parse(values[0]!);
        month = int.parse(values[1]!);
        day = int.parse(values[2]!);
        hour = int.parse(values[3]!);
        minute = int.parse(values[4]!);
        break;
      // 年月日时
      case DSDatetimePickerType.dateHour:
        year = int.parse(values[0]!);
        month = int.parse(values[1]!);
        day = int.parse(values[2]!);
        hour = int.parse(values[3]!);
        break;
      // 年月
      case DSDatetimePickerType.yearMonth:
        year = int.parse(values[0]!);
        month = int.parse(values[1]!);
        break;
      // 月天
      case DSDatetimePickerType.monthDay:
        month = int.parse(values[0]!);
        day = int.parse(values[1]!);
        break;
    }
    final isChanged = _date.year != year ||
        _date.month != month ||
        _date.day != day ||
        _date.hour != hour ||
        _date.minute != minute;
    if (isChanged) {
      if (_daysInMonth(year, month) < day) {
        day = _daysInMonth(year, month);
      }
      _date = DateTime(year, month, day, hour, minute);
      changeState();
      if (widget.onChange != null) {
        widget.onChange!(_date);
      }
    }
  }

  void handleConfirm(
    List<String?> values,
    List<int> indexes,
  ) {
    if (widget.onConfirm != null) {
      widget.onConfirm!(_date);
    }
  }

  void handleCancel(
    List<String?> values,
    List<int> indexes,
  ) {
    if (widget.onCancel != null) {
      widget.onCancel!(_date);
    }
  }
}
