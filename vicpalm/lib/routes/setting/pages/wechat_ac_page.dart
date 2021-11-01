import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/app/controllers/app_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/bindings/wechat_ac_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/controller/wechat_ac_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/models/personal_ac_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/services/sign_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/user_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:random_string/random_string.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:fluwx/fluwx.dart' as fluwx;

export 'package:com_weclubbing_vicpalm/routes/setting/bindings/wechat_ac_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';

///
@GetXRouteGetPage(name: SettingPageKeys.wechatAc, binding: WechatACBinding)
class WechatACPage extends StatelessWidget with UserService , SignService{
  ///
  // const WechatACPage({Key? key}) : super(key: key);
  // dynamic model = Get.arguments as dynamic;
  /// app控制器
  final _wechatACController = Get.find<WechatACController>();
  /// app控制器
  // final _appController = Get.find<AppController>();
  /// 微信 open id
  String _wechatOpenId = '';

  /// 微信 union id
  String _wechatUnionId = '';
  /// 微信登录验证字段
  String _sendWeChatAuthState = randomNumeric(6);
  Future<void> action() async {
    // // 先判断是否安装了微信
    // final _isWeChatInstalled = await fluwx.isWeChatInstalled;
    // // 如果安装了就调用登录
    // if (_isWeChatInstalled) {
    //
    //   try {
    //     final _result = await fluwx.sendWeChatAuth(
    //       scope: 'snsapi_userinfo',
    //       state: _sendWeChatAuthState,
    //     );
    //     // 打开成功返回
    //     if (_result) {
    //       print("打开成功返回");
    //       return;
    //     }
    //     // TODO 打开失败
    //
    //   } catch (error, stackTrace) {
    //     Logger().debug(
    //       'signInWechat sendWeChatAuth',
    //       error: error,
    //       stackTrace: stackTrace,
    //     );
    //   }
    //   DSToast.show(text: '微信登录失败');
    //   return;
    // } else {
    //   Logger().debug('wechat is not installed');
    //   // 提示未安装微信
    // }



  }








  @override
  Widget build(BuildContext context) {
    userInfo.unionid!=null&&userInfo.unionid!.length>0?_wechatACController.binding(true):_wechatACController.binding(false);
    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),
      appBar: const DSNavBar(
          title: Text("微信认证",
              style: TextStyle(
                  color: CustomTheme.naviBarTitleColor, //设置字体颜色
                  fontSize: CustomTheme.fontSize18,
                  fontFamily: CustomTheme.fontFamily //设置字体大小ß
                  ))),
      body: Center(
        child: Column(
          children: [
            Image.asset(
              'assets/images/bbb.png',
              width: MediaQuery.of(context).size.width - 32,
              height: (MediaQuery.of(context).size.width - 32) * 158 / 343,
            ),
            const SizedBox(height: 24),
             Obx((){return
               Text(_wechatACController.binding.value==true?"已认证微信":"未认证",
                   style: TextStyle(
                     color: Color(0xff5FA4E9), //设置字体颜色
                     fontSize: 18, //设置字体大小
                   ));
             }),
            const SizedBox(height: 15),
            Container(width: 160, height: 0.5, color: const Color(0xffeeeeee)),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset('assets/images/ic_launcher_android.png',
                    width: 13, height: 16),
                const Text("1863542168795",
                    style: TextStyle(
                      color: Color(0xff37424D), //设置字体颜色
                      fontSize: 14, //设置字体大小
                    ))
              ],
            ),
            const SizedBox(height: 8),
            Container(width: 160, height: 0.5, color: const Color(0xffeeeeee)),
            const SizedBox(height: 70),
            Container(
              // margin: EdgeInsets.only(top: 50),
              width: MediaQuery.of(context).size.width - 32,
              height: 40,
              child: ElevatedButton(

                onPressed: () {
                  // userInfo.unionid!=null&&userInfo.unionid!.length>0?_wechatACController.unBingdingAction(code: "",block: (dynamic v){Navigator.pop(context, "我是返回值");}):
                  _wechatACController.action(block: (dynamic v){Navigator.pop(context, "我是返回值");});
                },

                // =>

                style: ButtonStyle(
                  backgroundColor: MaterialStateProperty.all(Colors.blue),
                  //背景颜色
                  foregroundColor: MaterialStateProperty.all(Colors.black),
                  //字体颜色
                  // overlayColor: MaterialStateProperty.all(
                  //     Color(0xffffffff)), // 高亮色
                  shadowColor:
                      MaterialStateProperty.all(const Color(0xffffffff)),
                  //阴影颜色
                  elevation: MaterialStateProperty.all(0),
                  //阴影值
                  textStyle:
                      MaterialStateProperty.all(const TextStyle(fontSize: 12)),
                  //字体
                  side: MaterialStateProperty.all(
                      const BorderSide(width: 1, color: Color(0xffCAD0DB))),
                  //边框
                  shape: MaterialStateProperty.all(const StadiumBorder(
                      side: BorderSide(
                    style: BorderStyle.solid, //设置 界面效果
                    color: Color(0xffFF7F24),
                  ))), //圆角弧度
                ),
                child:
                Obx((){return
                  Text( _wechatACController.binding.value==true?"解除认证":"去认证",
                      style: TextStyle(color: Colors.white, fontSize: 14.0));
                }),
              ),
            )
          ],
        ),
      ),
    );
  }
}
