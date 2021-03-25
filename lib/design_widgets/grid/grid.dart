import 'package:flutter/material.dart';

import 'package:weclubbing/design_widgets/design_widgets.dart';

/// 宫格
class DSGrid extends StatelessWidget {
  /// 构造
  const DSGrid({
    Key? key,
    this.itemHeight = 72,
    this.columnNum = 4,
    this.gutter = 0,
    this.border = true,
    this.square = false,
    this.theme,
    this.styles,
    required this.children,
  })   : assert(columnNum > 0),
        assert(children.length != 0),
        super(key: key);

  /// 宫格 item 高
  final double itemHeight;

  /// 列数
  final int columnNum;

  /// 格子之间的间距
  final double gutter;

  /// 是否显示边框
  final bool border;

  /// 是否将格子固定为正方形
  final bool square;

  /// 自定义主题
  final DSGridTheme? theme;

  /// 自定义样式
  final DSGridStyles? styles;

  /// 子项
  final List<DSGridItem> children;

  /// 当前组件样式(Null Safety)
  DSGridStyles get _styles => styles ?? DSGridStyles(theme: theme);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
      final double gridWidth = constraints.maxWidth;
      final rows = (children.length / columnNum).ceil();
      final rowHeight = gridWidth / columnNum;
      final totalHeight = rowHeight * rows;

      DSViewStyles styles = _styles.getContainerStyles(
        border: border && gutter == 0,
      );
      if (square) {
        styles = styles.copyWith(
          height: totalHeight,
          maxHeight: totalHeight,
        );
      }
      return DSView(
        styles: styles,
        children: getRows(rowHeight),
      );
    });
  }

  /// 行列表
  List<Widget> getRows(double rowHeight) {
    DSViewStyles styles = _styles.getRowContainerStyles(
      height: itemHeight,
      gutter: gutter,
    );
    if (square) {
      styles = styles.copyWith(height: rowHeight - gutter);
    }
    final List<DSRow> rows = [];
    List<DSGridItem> rowItems = [];
    final length = children.length;
    for (int index = 0; index < length; index++) {
      rowItems.add(children[index]);
      if (rowItems.length == columnNum) {
        _setItemProps(rowItems, rowHeight);
        rows.add(
          DSRow(
            styles: styles,
            children: [...rowItems],
          ),
        );
        if (rows.length < columnNum) {
          rows.add(
            DSRow(
              styles: DSViewStyles(
                width: double.infinity,
                height: gutter,
              ),
              children: const [],
            ),
          );
        }
        rowItems = [];
      }
    }
    if (rowItems.isNotEmpty) {
      final leftNum = columnNum - rowItems.length;
      rowItems.addAll(List.generate(
        leftNum,
        (index) {
          final item = DSGridItem();
          return item;
        },
      ));
      _setItemProps(rowItems, rowHeight);
      rows.add(
        DSRow(
          styles: styles,
          children: [...rowItems],
        ),
      );
      rowItems = [];
    }
    return rows;
  }

  /// 设置 item 属性
  void _setItemProps(List<DSGridItem> rows, double rowHeight) {
    for (final item in rows) {
      item.itemHeight = square ? rowHeight - gutter : itemHeight;
      item.hasBorder = border;
      item.gutter = gutter;
    }
  }
}
