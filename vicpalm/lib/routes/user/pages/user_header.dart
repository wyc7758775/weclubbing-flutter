import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get/get.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import '../controllers/user_grid_controller.dart';

/// 工作台若隐若现的头部
class UserHeader extends SliverPersistentHeaderDelegate {
  /// 控制器
  // final _userWrapController = Get.put(UserWrapController());

  /// 最小高度
  final double minHeight;

  /// 最大高度
  final double maxHeight;

  /// child

  // final Widget child;

  ///
  UserHeader({
    required this.minHeight,
    required this.maxHeight,
  });
  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    // final double opacity = shrinkOffset / (maxHeight - 50) >= 1
    //     ? 1
    //     : shrinkOffset / (maxHeight - 50);
    return Container(
      color: Colors.red,
      alignment: Alignment.center,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DSText(data: '狗不理包子'.trim()),
          DSText(data: '设置'.trim()),
        ],
      ),
    );
  }

  @override
  double get maxExtent => maxHeight;

  @override
  double get minExtent => minHeight;

  @override
  bool shouldRebuild(SliverPersistentHeaderDelegate oldDelegate) => true;

  @override
  PersistentHeaderShowOnScreenConfiguration get showOnScreenConfiguration =>
      const PersistentHeaderShowOnScreenConfiguration(
          minShowOnScreenExtent: 400, maxShowOnScreenExtent: double.infinity);
}

// class UserHeader extends StatelessWidget {
//   /// 控制器
//   final _userWrapController = Get.put(UserWrapController());

//   @override
//   Widget build(BuildContext context) {
//     return Obx(() {
//       final double opacity = _userWrapController.currentOffset > 200 ? 1 : 0;
//       // print(_userWrapController.currentOffset);

//       return Positioned(
//         // top: MediaQuery.of(context).padding.top,
//         top: 0,
//         child: Opacity(
//           opacity: opacity,
//           child: Container(
//             height: 100,
//             width: 300,
//             color: DSColors.white,
//             padding: const EdgeInsets.symmetric(horizontal: 16),
//             child: Row(
//               children: [
//                 DSText(data: '狗不理包子'.trim()),
//                 DSText(data: '设置'.trim()),
//               ],
//             ),
//           ),
//         ),
//       );
//     });

//     // final double opacity = _userWrapController.currentOffset > 200 ? 1 : 0;
//     // // print(_userWrapController.currentOffset);
//     // return Positioned(
//     //   // top: MediaQuery.of(context).padding.top,
//     //   top: 0,
//     //   child: Opacity(
//     //     opacity: opacity,
//     //     child: Container(
//     //       height: 100,
//     //       width: 300,
//     //       color: DSColors.white,
//     //       padding: const EdgeInsets.symmetric(horizontal: 16),
//     //       child: Row(
//     //         children: [
//     //           DSText(data: '狗不理包子'.trim()),
//     //           DSText(data: '设置'.trim()),
//     //         ],
//     //       ),
//     //     ),
//     //   ),
//     // );
//   }
// }
