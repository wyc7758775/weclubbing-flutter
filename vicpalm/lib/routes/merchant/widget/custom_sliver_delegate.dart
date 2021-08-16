import 'package:flutter/material.dart';

///
class CustomSliverDelegate extends SliverPersistentHeaderDelegate {
  ///
  final Widget child;

  ///
  final double minHeight;

  ///
  final double maxHeight;

  ///
  CustomSliverDelegate(
      {required this.child, required this.minHeight, required this.maxHeight});

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return child;
  }

  @override
  double get maxExtent => maxHeight;

  @override
  double get minExtent => minHeight;

  @override
  bool shouldRebuild(SliverPersistentHeaderDelegate oldDelegate) {
    return true;
  }
}
