// import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
// import 'package:flutter/material.dart';
//
// class PromoteCommon {
//   /// 审核状态
//   Widget approvalStatusView({
//     required int status,
//   }) {
//     var text = "未认证";
//     var textColor = Colors.black;
//     var bgColors = DSColors.white;
//
//     if (status == 0) {
//       text = '审核不通过';
//       textColor = DSColors.color_FF3B30;
//       bgColors = const Color(0xE0EFFF);
//     } else if (status == 1) {
//       text = '审核中';
//       textColor = DSColors.color_FF3B30;
//       bgColors = DSColors.white;
//     } else if (status == 2) {
//       text = "已认证";
//       textColor = DSColors.color_2F95FB;
//       bgColors = DSColors.white;
//     }
//
//     return Container(
//       padding: const EdgeInsets.symmetric(
//         horizontal: 5,
//       ),
//       decoration: BoxDecoration(
//         color: bgColors,
//         borderRadius: BorderRadius.circular(10),
//       ),
//       child: Text(
//         text,
//         style: TextStyle(
//           fontSize: 10,
//           color: textColor,
//         ),
//       ),
//     );
//   }
// }
