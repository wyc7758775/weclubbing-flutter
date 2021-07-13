import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/shopping_cart/pages/shopping_cart.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/widgets/text/text.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';

/// 主页用户标签页
class UserHomeTabPage extends GetView<UserController> {
  /// 登录控制器
  final _signController = Get.find<SignController>();

  /// 构建渲染
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Obx(
              () => Text(
                // 'sign_in'.tr,
                _signController.isSignIn && controller.userInfo.id != null
                    ? controller.userInfo.nickname!
                    : '...',
              ),
            ),

            ///debug  入口 可删
            DSTouchable(
              onPress: () {
                Get.to<ShoppingCart>(ShoppingCart());
              },
              child: const Center(
                child: DSText(
                  data: '点我进购物车页面',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
