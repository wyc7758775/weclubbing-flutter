part of 'picker.dart';

/// 选择器
class DSPickerCascade extends StatefulWidget {
  /// 弹框键
  static const String _pickerCascadeKey = '_pickerCascadeKey';

  /// 弹框
  static DSOverlayFutureFunc show({
    required List<DSPickerCascadeDataItem> data,
    int level = 1,
    String? title,
    String confirmText = "确认",
    String cancelText = "取消",
    bool showToolbar = true,
    DSPickerToolbarPosition toolbarPosition = DSPickerToolbarPosition.top,
    bool loading = false,
    double itemHeight = 48.0,
    int visibleItemCount = 5,
    List<int>? defaultIndexes,
    DSPickerCallback? onCancel,
    DSPickerCallback? onConfirm,
    DSPickerCallback? onChange,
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
    Color maskColor = const Color(0x80000000),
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
    late DSPickerCallback _onCancel;
    late DSPickerCallback _onConfirm;

    Widget _builder(DSOverlayFutureFunc cancel) {
      return DSPickerTheme.merge(
        data: pickerThemeData,
        child: DSPickerCascade(
          data: data,
          level: level,
          title: title,
          confirmText: confirmText,
          cancelText: cancelText,
          showToolbar: showToolbar,
          toolbarPosition: toolbarPosition,
          loading: loading,
          itemHeight: itemHeight,
          visibleItemCount: visibleItemCount,
          defaultIndexes: defaultIndexes,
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
      groupKey: _pickerCascadeKey,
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
    _onCancel = (v, i) async {
      await cancel();
      if (onCancel != null) {
        onCancel(v, i);
      }
    };
    _onConfirm = (v, i) async {
      await cancel();
      if (onConfirm != null) {
        onConfirm(v, i);
      }
    };
    return cancel;
  }

  /// 构造
  const DSPickerCascade({
    Key? key,
    required this.data,
    this.level = 1,
    this.title,
    this.confirmText = "确认",
    this.cancelText = "取消",
    this.showToolbar = false,
    this.toolbarPosition = DSPickerToolbarPosition.top,
    this.loading = false,
    this.itemHeight = 48.0,
    this.visibleItemCount = 5,
    this.defaultIndexes,
    this.onConfirm,
    this.onCancel,
    this.onChange,
    this.textStyle,
    this.titleTextStyle,
    this.cancelTextStyle,
    this.confirmTextStyle,
    this.buttonThemeData,
    this.loadingThemeData,
  })  : assert(level >= 1),
        assert(data.length >= level),
        assert(itemHeight > 0),
        assert(visibleItemCount > 0),
        super(key: key);

  /// 对象数组，配置每一列显示的数据(多列)
  final List<DSPickerCascadeDataItem> data;

  /// 列数
  final int level;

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

  /// 默认选中的数组下标
  final List<int>? defaultIndexes;

  /// 点击取消按钮时触发
  final DSPickerCallback? onCancel;

  /// 点击完成按钮时触发
  final DSPickerCallback? onConfirm;

  /// 选项改变时触发
  final DSPickerCallback? onChange;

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

  @override
  _DSPickerCascade createState() => _DSPickerCascade();
}

class _DSPickerCascade extends State<DSPickerCascade> {
  /// 对象数组，配置每一列显示的数据(多列)
  List<List<DSPickerDataItem>> _data = [];

  /// 选中的值下标数组
  List<int> _indexes = [];

  /// 更新状态
  void changeState({
    bool initState = false,
  }) {
    List<DSPickerCascadeDataItem> nextData = [...widget.data];
    final defaultIndexes = [
      ...(initState ? widget.defaultIndexes : _indexes) ?? []
    ];
    if (!initState) {
      _data = [];
      _indexes = [];
    }
    List.generate(widget.level, (int index) {
      List<DSPickerDataItem> dataItems = [];
      int initialIndex = 0;
      if (nextData.isNotEmpty) {
        if (defaultIndexes.length >= index + 1) {
          initialIndex = defaultIndexes[index];
        }
        if (nextData.length > initialIndex) {
          dataItems = [...nextData];
          nextData = nextData[initialIndex].children ?? [];
        }
      }
      _data.add(dataItems);
      _indexes.add(initialIndex);
    });
    if (!initState) {
      setState(() {});
    }
  }

  @override
  void initState() {
    changeState(initState: true);
    super.initState();
  }

  @override
  void didUpdateWidget(DSPickerCascade oldWidget) {
    _indexes = widget.defaultIndexes ?? [];
    changeState();
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) {
    return DSPicker(
      data: _data,
      level: widget.level,
      title: widget.title,
      confirmText: widget.confirmText,
      cancelText: widget.cancelText,
      showToolbar: widget.showToolbar,
      toolbarPosition: widget.toolbarPosition,
      loading: widget.loading,
      itemHeight: widget.itemHeight,
      visibleItemCount: widget.visibleItemCount,
      defaultIndexes: _indexes,
      onConfirm: widget.onConfirm,
      onCancel: widget.onCancel,
      onChange: handleChanged,
    );
  }

  void handleChanged(
    List<String?> values,
    List<int> indexes,
  ) {
    changeIndexes(indexes);
    changeState();
    if (widget.onChange != null) {
      widget.onChange!(values, indexes);
    }
  }

  void changeIndexes(List<int> indexes) {
    final length = indexes.length;
    bool changed = false;
    for (var index = 0; index < length; index += 1) {
      if (!changed) {
        if (indexes[index] != _indexes[index]) {
          changed = true;
        }
      } else {
        indexes[index] = 0;
      }
    }
    _indexes = indexes;
  }
}
