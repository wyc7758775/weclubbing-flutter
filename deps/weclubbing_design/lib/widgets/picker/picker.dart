import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../theme/theme_2.dart';

import '../button/button.dart';
import '../loading/loading.dart';
import '../overlay/overlay.dart';
import '../text/text.dart';

part 'picker_cascade.dart';

part 'picker_item.dart';

part 'picker_theme.dart';

///
enum DSPickerToolbarPosition {
  ///
  top,

  ///
  bottom,
}

/// 左遮罩
const Widget _leftSelectionOverlay = CupertinoPickerDefaultSelectionOverlay(
  capRightEdge: false,
);

/// 中遮罩
const Widget _centerSelectionOverlay = CupertinoPickerDefaultSelectionOverlay(
  capLeftEdge: false,
  capRightEdge: false,
);

/// 右遮罩
const Widget _rightSelectionOverlay = CupertinoPickerDefaultSelectionOverlay(
  capLeftEdge: false,
);

/// 回调
typedef DSPickerCallback = Function(
  List<String?> values,
  List<int> indexes,
);

/// 选择器
class DSPicker extends StatefulWidget {
  /// 弹框键
  static const String _pickerKey = '_pickerKey';

  /// 弹框
  static DSOverlayFutureFunc show({
    required List<List<DSPickerDataItem>> data,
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
    DSPickerCallback? onItemChange,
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
    late DSPickerCallback _onCancel;
    late DSPickerCallback _onConfirm;

    Widget _builder(DSOverlayFutureFunc cancel) {
      return DSPickerTheme.merge(
        data: pickerThemeData,
        child: DSPicker(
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
          onItemChange: onItemChange,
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
      groupKey: _pickerKey,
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
  const DSPicker({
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
    this.onItemChange,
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
  final List<List<DSPickerDataItem>> data;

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
  final DSPickerCallback? onItemChange;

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
  _DSPicker createState() => _DSPicker();
}

class _DSPicker extends State<DSPicker> {
  /// 控制器
  final List<FixedExtentScrollController> _scrollControllers = [];

  /// 滚动中
  List<bool> _scrollingStatuses = [];

  /// 对象数组，配置每一列显示的数据(多列)
  List<List<DSPickerDataItem>> _data = [];

  /// 选中的值数组
  List<String?> _values = [];

  /// 选中的值下标数组
  List<int> _indexes = [];

  /// 项是否有更改
  bool _isItemChanged = false;

  /// 更新状态
  void changeState({
    bool initState = false,
  }) {
    if (!initState) {
      _scrollingStatuses = [];
      _data = [];
      _values = [];
      _indexes = [];
    }
    final defaultIndexes = widget.defaultIndexes ?? [];
    List.generate(widget.level, (int index) {
      List<DSPickerDataItem> dataItems = [];
      int initialIndex = 0;
      String? value;
      if (widget.data.length >= index + 1) {
        dataItems = widget.data[index];
        if (defaultIndexes.length >= index + 1 &&
            widget.data[index].length >= defaultIndexes[index] + 1) {
          initialIndex = defaultIndexes[index];
          value = widget.data[index][initialIndex].value;
        }
      }
      _scrollingStatuses.add(false);
      _data.add(dataItems);
      _values.add(value);
      _indexes.add(initialIndex);
      if (_scrollControllers.length <= index) {
        _scrollControllers.add(
          FixedExtentScrollController(initialItem: initialIndex),
        );
      }
    });
    if (!initState) {
      WidgetsBinding.instance!.addPostFrameCallback((timeStamp) {
        final _dataLen = _data.length;
        for (var index = 0; index < _dataLen; index += 1) {
          if (_data[index].isNotEmpty) {
            _scrollControllers[index].position.notifyListeners();
            _scrollControllers[index].jumpToItem(_indexes[index]);
          }
        }
      });
    }
  }

  @override
  void initState() {
    changeState(initState: true);
    super.initState();
  }

  @override
  void didUpdateWidget(DSPicker oldWidget) {
    changeState();
    super.didUpdateWidget(oldWidget);
  }

  /// 释放控制器
  void disposeControllers(List<FixedExtentScrollController?> controllers) {
    if (controllers.isNotEmpty) {
      for (final controller in controllers) {
        controller?.dispose();
      }
    }
  }

  @override
  void dispose() {
    disposeControllers(_scrollControllers);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final _themeData = DSTheme.of(context);
    final _pickerThemeData = DSPickerTheme.of(context);
    return Stack(
      alignment: AlignmentDirectional.center,
      children: [
        Container(
          color: _pickerThemeData.pickerBackgroundColor,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.showToolbar &&
                  widget.toolbarPosition == DSPickerToolbarPosition.top)
                renderToolBar(_themeData, _pickerThemeData),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  _data.length,
                  (index) => buildPicker(
                    _data[index],
                    index,
                    _themeData,
                    _pickerThemeData,
                  ),
                ),
              ),
              if (widget.showToolbar &&
                  widget.toolbarPosition == DSPickerToolbarPosition.bottom)
                renderToolBar(_themeData, _pickerThemeData),
            ],
          ),
        ),
        renderLoading(_pickerThemeData),
      ],
    );
  }

  Widget renderLoading(DSPickerThemeData pickerThemeData) {
    if (!widget.loading) {
      return const SizedBox();
    }
    return Positioned(
      top: 0,
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        color: pickerThemeData.pickerLoadingMaskColor,
        child: DSLoadingTheme(
          data: DSLoadingThemeData(
            loadingColor: pickerThemeData.pickerLoadingIconColor,
            loadingSize: 24,
          ).merge(widget.loadingThemeData),
          child: const DSLoading(),
        ),
      ),
    );
  }

  Widget renderToolBar(
      DSThemeData themeData, DSPickerThemeData pickerThemeData) {
    final _cancelTextStyle = (themeData.textThemeData.body ?? const TextStyle())
        .copyWith(
            fontSize: pickerThemeData.pickerActionFontSize,
            color: pickerThemeData.pickerCancelActionColor)
        .merge(widget.cancelTextStyle);
    final _titleTextStyle =
        (themeData.textThemeData.title1 ?? const TextStyle())
            .copyWith(fontSize: pickerThemeData.pickerTitleFontSize)
            .merge(widget.titleTextStyle);
    final _confirmTextStyle =
        (themeData.textThemeData.body ?? const TextStyle())
            .copyWith(
                fontSize: pickerThemeData.pickerActionFontSize,
                color: pickerThemeData.pickerConfirmActionColor)
            .merge(widget.confirmTextStyle);
    return DSButtonTheme(
      data: DSButtonThemeData(
        buttonMediumSizePaddingHorizontal: pickerThemeData.pickerActionPadding,
        buttonNormalTypeColor: Colors.transparent,
        buttonNormalTypeBackgroundColor: Colors.transparent,
        buttonNormalTypeHighlightColor: Colors.transparent,
      ).merge(widget.buttonThemeData),
      child: SizedBox(
        height: pickerThemeData.pickerToolbarHeight,
        child: Row(
          children: [
            DSButton(
              text: widget.cancelText,
              textStyle: _cancelTextStyle,
              onPress: handleCancel,
            ),
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [DSText(data: widget.title, style: _titleTextStyle)],
              ),
            ),
            DSButton(
              text: widget.confirmText,
              textStyle: _confirmTextStyle,
              onPress: handleConfirm,
            ),
          ],
        ),
      ),
    );
  }

  // Widget buildPicker(List<DSPickerDataItem> items, int itemIndex) {
  //   late Widget selectionOverlay;
  //   if (itemIndex == 0) {
  //     selectionOverlay = _leftSelectionOverlay;
  //   } else if (_data.length == itemIndex + 1) {
  //     selectionOverlay = _rightSelectionOverlay;
  //   } else {
  //     selectionOverlay = _centerSelectionOverlay;
  //   }
  //   return SizedBox(
  //     width: double.infinity,
  //     height: widget.visibleItemCount * widget.itemHeight,
  //     child: NotificationListener<ScrollNotification>(
  //       onNotification: (ScrollNotification notification) {
  //         if (notification is ScrollStartNotification) {
  //           _scrollingStatuses[itemIndex] = true;
  //         } else if (notification is ScrollEndNotification) {
  //           _scrollingStatuses[itemIndex] = false;
  //           handleChanged();
  //         }
  //         return false;
  //       },
  //       child: CupertinoPicker(
  //         scrollController: _scrollControllers[itemIndex],
  //         itemExtent: widget.itemHeight,
  //         diameterRatio: 1.1,
  //         onSelectedItemChanged: (selectedIndex) =>
  //             handleItemChanged(items, itemIndex, selectedIndex),
  //         selectionOverlay: selectionOverlay,
  //         children: buildPickerItem(items),
  //       ),
  //     ),
  //   );
  // }
  //
  // List<Widget> buildPickerItem(List<DSPickerDataItem> items) {
  //   final List<Widget> widgets = [];
  //   for (int i = 0; i < items.length; i++) {
  //     final DSPickerDataItem item = items[i];
  //     widgets.add(
  //       SizedBox(
  //         width: double.infinity,
  //         height: widget.itemHeight,
  //         child: Row(
  //           mainAxisAlignment: MainAxisAlignment.center,
  //           children: [DSText(data: item.name)],
  //         ),
  //       ),
  //     );
  //   }
  //   return widgets;
  // }

  Widget buildPicker(List<DSPickerDataItem> items, int itemIndex,
      DSThemeData themeData, DSPickerThemeData pickerThemeData) {
    late Widget selectionOverlay;
    if (itemIndex == 0) {
      selectionOverlay = _leftSelectionOverlay;
    } else if (_data.length == itemIndex + 1) {
      selectionOverlay = _rightSelectionOverlay;
    } else {
      selectionOverlay = _centerSelectionOverlay;
    }
    final _textStyle = (themeData.textThemeData.title1 ?? const TextStyle())
        .copyWith(
            fontSize: pickerThemeData.pickerOptionFontSize,
            color: pickerThemeData.pickerOptionTextColor)
        .merge(widget.textStyle);
    return Expanded(
      child: SizedBox(
        height: widget.visibleItemCount * widget.itemHeight,
        child: NotificationListener<ScrollNotification>(
          onNotification: (ScrollNotification notification) {
            if (notification is ScrollStartNotification) {
              _scrollingStatuses[itemIndex] = true;
            } else if (notification is ScrollEndNotification) {
              _scrollingStatuses[itemIndex] = false;
              handleChanged();
            }
            return false;
          },
          child: CupertinoPicker.builder(
            scrollController: _scrollControllers[itemIndex],
            childCount: items.length,
            itemBuilder: (BuildContext context, int index) =>
                buildPickerItem(context, items, index, _textStyle),
            itemExtent: widget.itemHeight,
            // diameterRatio: 1,
            // squeeze: 2,
            selectionOverlay: selectionOverlay,
            onSelectedItemChanged: (selectedIndex) =>
                handleItemChanged(items, itemIndex, selectedIndex),
          ),
        ),
      ),
    );
  }

  Widget buildPickerItem(BuildContext context, List<DSPickerDataItem> items,
      int index, TextStyle textStyle) {
    final item = items[index];
    return SizedBox(
      width: double.infinity,
      height: widget.itemHeight,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [DSText(data: item.name, style: textStyle)],
      ),
    );
  }

  void handleItemChanged(
      List<DSPickerDataItem> items, int itemIndex, int selectedIndex) {
    _isItemChanged = true;
    _values[itemIndex] =
        items.length >= selectedIndex + 1 ? items[selectedIndex].value : null;
    _indexes[itemIndex] = selectedIndex;
    if (widget.onItemChange != null) {
      widget.onItemChange!(_values, _indexes);
    }
  }

  void handleChanged() {
    final isScrolling = _scrollingStatuses.contains(true);
    if (!isScrolling && _isItemChanged) {
      _isItemChanged = false;
      if (widget.onChange != null) {
        widget.onChange!(_values, _indexes);
      }
    }
  }

  void handleCancel() {
    if (widget.onCancel != null) {
      widget.onCancel!(_values, _indexes);
    }
  }

  void handleConfirm() {
    if (widget.onConfirm != null) {
      widget.onConfirm!(_values, _indexes);
    }
  }
}
