import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/bindings/authentication_center_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/controller/authentication_center_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/user_info_response_entity.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';

export 'package:com_weclubbing_vicpalm/routes/setting/bindings/authentication_center_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';

///

// var list = [
//   '手机认证',
//   '实名认证',
//   '微信认证',
//   'Apple认证',
// ];
var _list = ['手机认证', '实名认证', '微信认证'];

///
@GetXRouteGetPage(
    name: SettingPageKeys.authenticationCenter, binding: AuthenticCenterBinding)
class AuthenticationCenterPage extends GetView<AuthenticCenterController> {
  ///
  const AuthenticationCenterPage({Key? key}) : super(key: key);

  /// 设置控制器
  AuthenticCenterController get _authenticCenterController => controller;

  /// 用户详情
  UserInfoResponseData get userInfo => Get.find<UserController>().userInfo;

  // final _login = Get.put(SignController);

  void _getMoreData(int index) {
    //   Future.delayed(Duration(milliseconds: 300)).then((e) {
    //     setState(() {
    //       /*往集合里添加10条数据*/
    //       indexs.addAll(List.generate(10, (i) {
    //         return index + i;
    //       }));
    //     });
    //   });
    // }
  }

  void tapAction(int index, BuildContext context) {
    print(index);

    if (index == 0) {
      if (_authenticCenterController.personalPhoneAcEntity.value != null) {
        if (_authenticCenterController.personalPhoneAcEntity.value.status == 2 ||
            _authenticCenterController.personalPhoneAcEntity.value.status ==
                1 ||
            _authenticCenterController.personalPhoneAcEntity.value.status ==
                0) {
          Get.toNamed<dynamic>(SettingPageKeys.phoneAc,
              parameters: {},
              arguments:
                  _authenticCenterController.personalPhoneAcEntity.value);
        } else {
          Get.toNamed<dynamic>(SettingPageKeys.phoneAcAction);
        }
      }
    } else if (index == 1) {
      // Get.toNamed<dynamic>(SettingPageKeys.realNameAc,
      //     arguments: _authenticCenterController.personalRealNameAcEntity.value);
      Get.toNamed<dynamic>(UserPageKeys.identityAuthentication);
    } else if (index == 2) {
      Get.toNamed<dynamic>(SettingPageKeys.wechatAc);
    } else if (index == 3) {
      Get.toNamed<dynamic>(SettingPageKeys.appleAc);
    } else {}
  }

  /// 构建渲染
  @override
  Widget build(BuildContext context) {
    _authenticCenterController.getPersonalPhoneCertFindAction(type: "phone");
    _authenticCenterController.getPersonalRealNameCertFindAction(
        type: "idCard");
    // _authenticCenterController.getPersonalAppleCertFindAction(type: "apple");
    // _authenticCenterController.getPersonalPhoneCertFindAction(type: "license");

    return Scaffold(
      backgroundColor: Color(0xffF5F5F5),
      appBar: const DSNavBar(
          title: Text("认证中心",
              style: TextStyle(
                  color: CustomTheme.naviBarTitleColor, //设置字体颜色
                  fontSize: CustomTheme.fontSize18,
                  fontFamily: CustomTheme.fontFamily //设置字体大小ß
                  ))),
      // AppBar(
      //   title: Text("认证中心",
      //       style: TextStyle(
      //         color: Colors.black, //设置字体颜色
      //         fontSize: 20, //设置字体大小
      //       )),
      //   leading: IconButton(
      //     icon: Icon(
      //       Icons.arrow_back_ios,
      //       color: Colors.black,
      //     ),
      //     onPressed: () => Navigator.pop(context, "我是返回值"),
      //   ),
      //   backgroundColor: Colors.white,
      //   centerTitle: true,
      // ),

      body:
          // Center(
          //   child:
          Column(
        children: [
          Expanded(
              // padding:EdgeInsets.only(top: 0) ,
              // width: MediaQuery.of(context).size.width,
              // height: 46*10,
              child: ListView.separated(
                  padding: EdgeInsets.only(top: 10),
                  itemCount: _list.length,
                  separatorBuilder: (context, index) {
                    return Container(
                      color: Color(0xfff5f5f5),
                      height: 0.5,
                    );
                  },
                  itemBuilder: (context, index) {
                    /*加载到底部时且集合数量小于100的话，获取更多数据*/
                    if (index == _list.length - 1 && _list.length < 100) {
                      _getMoreData(index);
                    }

                    return Obx(() {
                      return InkWell(
                        onTap: () => tapAction(index, context),
                        child: Container(
                          color: Colors.white,
                          height: 48,
                          child: Padding(
                            padding: const EdgeInsets.only(left: 12, right: 12),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Image.asset(
                                    index == 0
                                        ? "assets/images/setting/icon_phone.png"
                                        : index == 1
                                            ? "assets/images/setting/icon_real_name.png"
                                            : "assets/images/setting/icon_weixin.png",
                                    width: 20,
                                    height: 20),
                                SizedBox(
                                  width: 10,
                                ),
                                Container(
                                  color: Colors.white,
                                  width: MediaQuery.of(context).size.width -
                                      24 -
                                      30 -
                                      15,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Container(
                                        width:
                                            MediaQuery.of(context).size.width -
                                                24 -
                                                30 -
                                                50 -
                                                15,
                                        child: Text(_list[index].toString(),
                                            style: const TextStyle(
                                              color: Color(0xff27292B), //设置字体颜色
                                              fontSize: 16, //设置字体大小
                                            )),
                                      ),
                                      Container(
                                        width: 50,
                                        color: Colors.white,
                                        child: Text(
                                            index == 0
                                                ? ((_authenticCenterController.personalPhoneAcEntity != null &&
                                                        _authenticCenterController
                                                                .personalPhoneAcEntity
                                                                .value
                                                                .status ==
                                                            2)
                                                    ? "已认证"
                                                    : ((_authenticCenterController.personalPhoneAcEntity != null &&
                                                            _authenticCenterController
                                                                    .personalPhoneAcEntity
                                                                    .value
                                                                    .status ==
                                                                1)
                                                        ? "审核中"
                                                        : ((_authenticCenterController.personalPhoneAcEntity != null &&
                                                                _authenticCenterController
                                                                        .personalPhoneAcEntity
                                                                        .value
                                                                        .status ==
                                                                    0)
                                                            ? "审核不通过"
                                                            : "去认证")))
                                                : (index == 1
                                                    ? ((_authenticCenterController.personalRealNameAcEntity != null &&
                                                            _authenticCenterController
                                                                    .personalRealNameAcEntity
                                                                    .value
                                                                    .status ==
                                                                2)
                                                        ? "已认证"
                                                        : ((_authenticCenterController.personalRealNameAcEntity != null &&
                                                                _authenticCenterController
                                                                        .personalRealNameAcEntity
                                                                        .value
                                                                        .status ==
                                                                    1)
                                                            ? "审核中"
                                                            : ((_authenticCenterController.personalRealNameAcEntity != null &&
                                                                    _authenticCenterController.personalRealNameAcEntity.value.status == 0)
                                                                ? "审核不通过"
                                                                : "去认证")))
                                                    : (index == 2
                                                        ? userInfo.unionid != null && userInfo.unionid!.length > 0
                                                            ? "已认证"
                                                            : "未认证"
                                                        : "去认证")),
                                            style: TextStyle(
                                              color: index == 0
                                                  ? ((_authenticCenterController
                                                                  .personalPhoneAcEntity !=
                                                              null &&
                                                          _authenticCenterController
                                                                  .personalPhoneAcEntity
                                                                  .value
                                                                  .status ==
                                                              2)
                                                      ? Color(0xff2E6DFF)
                                                      : ((_authenticCenterController.personalPhoneAcEntity != null &&
                                                              _authenticCenterController
                                                                      .personalPhoneAcEntity
                                                                      .value
                                                                      .status ==
                                                                  1)
                                                          ? Color(0xffff3b30)
                                                          : ((_authenticCenterController.personalPhoneAcEntity != null &&
                                                                  _authenticCenterController
                                                                          .personalPhoneAcEntity
                                                                          .value
                                                                          .status ==
                                                                      0)
                                                              ? Color(
                                                                  0xffff3b30)
                                                              : Color(
                                                                  0xff858C96))))
                                                  : (index == 1
                                                      ? ((_authenticCenterController.personalRealNameAcEntity != null &&
                                                              _authenticCenterController
                                                                      .personalRealNameAcEntity
                                                                      .value
                                                                      .status ==
                                                                  2)
                                                          ? Color(0xff2E6DFF)
                                                          : ((_authenticCenterController.personalRealNameAcEntity != null &&
                                                                  _authenticCenterController
                                                                          .personalRealNameAcEntity
                                                                          .value
                                                                          .status ==
                                                                      1)
                                                              ? Color(0xffff3b30)
                                                              : ((_authenticCenterController.personalRealNameAcEntity != null && _authenticCenterController.personalRealNameAcEntity.value.status == 0) ? Color(0xffff3b30) : Color(0xff858C96))))
                                                      : (index == 2
                                                          ? userInfo.unionid != null && userInfo.unionid!.length > 0
                                                              ? Color(0xff2E6DFF)
                                                              : Color(0xff858C96)
                                                          : Color(0xff858C96))),
                                              //设置字体颜色
                                              fontSize: 14, //设置字体大小
                                            )),
                                      ),
                                    ],
                                  ),
                                ),
                                Image.asset(
                                    "assets/images/setting/icon_forward.png",
                                    width: 15,
                                    height: 15),
                              ],
                            ),
                          ),
                        ),
                      );
                    });
                    //Text("${index}");
                  })),
        ],
      ),
      // ),
    );
  }
}
