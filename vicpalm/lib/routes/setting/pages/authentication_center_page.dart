import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/bindings/authentication_center_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/bindings/setting_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/controller/authentication_center_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/services/sign_service.dart';

import 'package:flutter/material.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';


@GetXRouteGetPage(
    name: SettingPageKeys.authenticationCenter, binding: AuthenticCenterBinding)
class AuthenticationCenterPage extends GetView<dynamic> with SignService {



  /// 设置控制器
  final _authenticCenterController = Get.find<AuthenticCenterController>();

  // final _login = Get.put(SignController);

  var list = [
    '手机认证',
    '实名认证',
    '微信认证',
    'Apple认证',
  ];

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
        if (_authenticCenterController.personalPhoneAcEntity.value.status==2||_authenticCenterController.personalPhoneAcEntity.value.status==1||_authenticCenterController.personalPhoneAcEntity.value.status==0){
          Get.toNamed<dynamic>(SettingPageKeys.phoneAc,parameters: {},arguments: _authenticCenterController.personalPhoneAcEntity.value);
        }else{
          Get.toNamed<dynamic>(SettingPageKeys.phoneAcAction);

        }
      }

    } else if (index == 1) {

      Get.toNamed<dynamic>(SettingPageKeys.realNameAc,arguments: _authenticCenterController.personalRealNameAcEntity.value);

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
    _authenticCenterController.getPersonalAppleCertFindAction(type: "apple");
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
                  itemCount: list.length,
                  separatorBuilder: (context, index) {
                    return Container(
                      color: Color(0xfff5f5f5),
                      height: 0.5,
                    );
                  },
                  itemBuilder: (context, index) {
                    /*加载到底部时且集合数量小于100的话，获取更多数据*/
                    if (index == list.length - 1 && list.length < 100) {
                      _getMoreData(index);
                    }


                    return
                      Obx((){return
                        InkWell(
                          onTap: () => tapAction(index, context),
                          child: Container(
                            color: Colors.white,
                            height: 48,
                            child: Padding(
                              padding: const EdgeInsets.only(left: 12, right: 12),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Icon(
                                    Icons.art_track,
                                    color: Colors.red,
                                    size: 12.0,
                                    semanticLabel:
                                    'Text to announce in accessibility modes',
                                  ),
                                  SizedBox(
                                    width: 10,
                                  ),
                                  Container(
                                    color: Colors.white,
                                    width:
                                    MediaQuery.of(context).size.width - 24 - 40,
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        Container(
                                          width: MediaQuery.of(context).size.width -
                                              24 -
                                              40 -
                                              50,
                                          child: Text(list[index].toString(),
                                              style: const TextStyle(
                                                color: Colors.black, //设置字体颜色
                                                fontSize: 14, //设置字体大小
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
                                                  : ((_authenticCenterController.personalPhoneAcEntity != null && _authenticCenterController.personalPhoneAcEntity.value.status == 0)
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
                                                  : ((_authenticCenterController.personalRealNameAcEntity != null && _authenticCenterController.personalRealNameAcEntity.value.status == 1)
                                                  ? "审核中"
                                                  : ((_authenticCenterController.personalRealNameAcEntity != null &&
                                                  _authenticCenterController.personalRealNameAcEntity.value.status == 0)
                                                  ? "审核不通过"
                                                  : "去认证")))
                                                  : (index == 2
                                                  ? ((_authenticCenterController.personalRealNameAcEntity != null &&
                                                  _authenticCenterController
                                                      .personalRealNameAcEntity
                                                      .value
                                                      .status ==
                                                      2)
                                                  ? "已认证"
                                                  : ((_authenticCenterController.personalRealNameAcEntity != null && _authenticCenterController.personalRealNameAcEntity.value.status == 1)
                                                  ? "审核中"
                                                  : ((_authenticCenterController.personalRealNameAcEntity != null &&
                                                  _authenticCenterController.personalRealNameAcEntity.value.status == 0)
                                                  ? "审核不通过"
                                                  : "去认证")))
                                                  : (index == 3
                                                  ? ((_authenticCenterController.personalRealNameAcEntity != null &&
                                                  _authenticCenterController
                                                      .personalRealNameAcEntity
                                                      .value
                                                      .status ==
                                                      2)
                                                  ? "已认证"
                                                  : ((_authenticCenterController.personalRealNameAcEntity != null && _authenticCenterController.personalRealNameAcEntity.value.status == 1)
                                                  ? "审核中"
                                                  : ((_authenticCenterController.personalRealNameAcEntity != null &&
                                                  _authenticCenterController.personalRealNameAcEntity.value.status == 0)
                                                  ? "审核不通过"
                                                  : "去认证")))
                                                  : "去认证"))),
                                              style: const TextStyle(
                                                color: Color(0xff5FA4E9), //设置字体颜色
                                                fontSize: 14, //设置字体大小
                                              )),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const Icon(
                                    Icons.arrow_forward_ios,
                                    color: Color(0xff5FA4E9),
                                    size: 12.0,
                                    semanticLabel:
                                    'Text to announce in accessibility modes',
                                  ),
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
