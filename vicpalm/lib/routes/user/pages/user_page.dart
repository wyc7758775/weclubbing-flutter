// import 'package:flutter/material.dart';

// import 'package:get_x_route_annotation/get_x_route_annotation.dart';
// import 'package:weclubbing_design/weclubbing_design.dart';

// import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

// import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';

// import 'package:com_weclubbing_vicpalm/routes/user/bindings/user_binding.dart';
// import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
// import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';

// /// 用户界面
// @GetXRouteGetPage(name: UserPageKeys.user, binding: UserBinding)
// class UserPage extends GetView<UserController> {
//   /// 登录控制器
//   final _signController = Get.find<SignController>();

//   /// 用户控制器
//   final _userController = Get.find<UserController>();

//   /// 返回
//   void back() {
//     Get.back<dynamic>();
//   }

//   /// 构建渲染
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: <Widget>[
//             Obx(
//               () => Text(
//                 // 'sign_in'.tr,
//                 _signController.isSignIn && _userController.userInfo.id != null
//                     ? _userController.userInfo.nickname!
//                     : '...',
//               ),
//             ),
//             DSButton(
//               onPress: back,
//               child: Text('back'.tr),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
