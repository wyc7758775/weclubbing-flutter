import 'package:flutter/material.dart';
import 'package:weclubbing_design/helpers/extend_theme.dart';
import 'package:weclubbing_design/widgets/swipe/swipe_container_styles.dart';
import 'package:weclubbing_design/widgets/swipe/swipe_indicator_styles.dart';
import 'package:weclubbing_design/widgets/swipe/swipe_theme.dart';

/// slider样式
class DSSwipeStyles extends ExtendTheme<DSSwipeTheme> {
  /// 构造
  DSSwipeStyles({
    this.containerStyles,
    this.indicatorStyles,
  });

  /// 外层样式
  DSSwipeContainerStyles? containerStyles;

  /// 指示器样式
  DSSwipeIndicatorStyles? indicatorStyles;
}
