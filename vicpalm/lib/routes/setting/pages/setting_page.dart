import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/bindings/setting_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/constants/page_keys.dart';

import 'package:flutter/material.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/controller/setting_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';

@GetXRouteGetPage(
  name: SettingPageKeys.setting,
  binding: SettingPageBinding,
  middlewares: [
    MustSignIn,
  ],
)
class SettingPage extends GetView<SettingController> {
  // final _login = Get.put(SignController);

  var list = [
    '基本信息',
    '密码修改',
    '支付密码',
    '认证中心',
    '使用手册',
    '隐私政策',
    '清除缓存',
    '版本说明',
    '退出登录'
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
    controller.age(controller.age.value == 2 ? 1 : 2);
    print(index);

    if (index == 0) {
      // Navigator.push<dynamic>(
      //   context,
      //   MaterialPageRoute<dynamic>(
      //     settings: const RouteSettings(name: "UserInfoPageName"),
      //     builder: (v){
      //       return UserInfoPage();
      //     },
      //   ),
      // );
      Get.toNamed<dynamic>(SettingPageKeys.info);
      // Navigator.push<dynamic>(context, MaterialPageRoute<dynamic>(builder: (BuildContext context) => UserInfoPage()));
    } else if (index == 1) {
      // Navigator.push<dynamic>(
      //   context,
      //   MaterialPageRoute<dynamic>(
      //     settings: const RouteSettings(name: "PswChangePageName"),
      //     builder: (v){
      //       return PswChangePage();
      //     },
      //   ),
      // );
      // Navigator.push<dynamic>(context, MaterialPageRoute<dynamic>(builder: (BuildContext context) => PswChangePage()));
      Get.toNamed<dynamic>(SettingPageKeys.pswChange);
    } else if (index == 2) {
      // Get.toNamed<dynamic>(SettingPageKeys.payPswRetrieve);
      Get.toNamed<dynamic>(SettingPageKeys.payPswSet);
    } else if (index == 3) {
      Get.toNamed<dynamic>(SettingPageKeys.authenticationCenter);
    } else if (index == 4) {
      Get.toNamed<dynamic>(SettingPageKeys.instructionManual);
    } else if (index == 5) {
    } else if (index == 6) {
    } else if (index == 7) {
      Get.toNamed<dynamic>(SettingPageKeys.versionDsc);
    }
  }

  /// 构建渲染
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF5F5F5),
      appBar: const DSNavBar(
          title: Text("设置",
              style: TextStyle(
                  color: CustomTheme.naviBarTitleColor, //设置字体颜色
                  fontSize: CustomTheme.fontSize18,
                  fontFamily: CustomTheme.fontFamily //设置字体大小ß
                  ))),
      // AppBar(
      //   title: Text("设置",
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
          // DSPasswordInputMask()
          // Container(
          //       margin: const EdgeInsets.only(top: 50),
          //       child: const HBPasswordInputTextField(
          //         // backgroundColor: Colors.red,
          //         // fillColor: Colors.red,
          //         borderWidth: 0.5,
          //         borderRaiuds: 5,
          //         // controller: _controller,
          //         // node: _node,
          //         backgroundColor: Colors.red,
          //         obscureText: true,
          //         // obscureTextString: "🤪",
          //         // boxWidth: 50,
          //         // boxHeight: 50,
          //         type: HBPasswordInputTextFieldType.BOXES,
          //         length: 6,
          //         textStyle: TextStyle(fontSize: 20),
          //         // onChange: (text) {
          //         //   print(text);
          //         // },
          //       ),
          //     ),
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
                      height:
                          index == 0 || index == 1 || index == 3 || index == 5
                              ? 10
                              : index == 7
                                  ? 40
                                  : 0.5,
                    );
                  },
                  itemBuilder: (context, index) {
                    /*加载到底部时且集合数量小于100的话，获取更多数据*/
                    if (index == list.length - 1 && list.length < 100) {
                      _getMoreData(index);
                    }

                    return index == 8
                        ? Padding(
                            padding: EdgeInsets.only(left: 12.0, right: 12.0),
                            child: Container(
                              // margin: EdgeInsets.only(top: 50),
                              // width: MediaQuery.of(context).size.width - 100,
                              height: 40,
                              child: ElevatedButton(
                                  // color: Colors.blue,
                                  onPressed: () =>
                                      Navigator.pop(context, "我是返回值"),
                                  child: Text(list[index],
                                      style: const TextStyle(
                                          color: Colors.white, fontSize: 14.0)),
                                  // shape: const RoundedRectangleBorder(
                                  //     side: BorderSide.none,
                                  //     borderRadius:
                                  //     BorderRadius.all(Radius.circular(20))),
                                  style: ButtonStyle(
                                    backgroundColor:
                                        MaterialStateProperty.all(Colors.blue),
                                    //背景颜色
                                    foregroundColor:
                                        MaterialStateProperty.all(Colors.black),
                                    //字体颜色
                                    overlayColor: MaterialStateProperty.all(
                                        Color(0xffffffff)),
                                    // 高亮色
                                    shadowColor: MaterialStateProperty.all(
                                        Color(0xffffffff)),
                                    //阴影颜色
                                    elevation: MaterialStateProperty.all(0),
                                    //阴影值
                                    textStyle: MaterialStateProperty.all(
                                        TextStyle(fontSize: 12)),
                                    //字体
                                    side: MaterialStateProperty.all(BorderSide(
                                        width: 1, color: Color(0xffCAD0DB))),
                                    //边框
                                    shape: MaterialStateProperty.all(
                                        const StadiumBorder(
                                            side: BorderSide(
                                      //设置 界面效果
                                      style: BorderStyle.solid,
                                      color: Color(0xffFF7F24),
                                    ))), //圆角弧度
                                  )),
                            ),
                          )
                        : InkWell(
                            onTap: () => tapAction(index, context),

                            // (){
                            //    controller.age(controller.age.value == 2?1:2);
                            //  },
                            child: Container(
                              color: Colors.white,
                              height: 48,
                              child: Padding(
                                padding:
                                    const EdgeInsets.only(left: 12, right: 12),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(list[index].toString(),
                                        style: const TextStyle(
                                          color: Colors.black, //设置字体颜色
                                          fontSize: 14, //设置字体大小
                                        )),
                                    const Icon(
                                      Icons.arrow_forward_ios,
                                      color: Color(0xffcdcdcd),
                                      size: 12.0,
                                      semanticLabel:
                                          'Text to announce in accessibility modes',
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                    //Text("${index}");
                  })),
          // Container(
          //   margin: EdgeInsets.only(top: 50),
          //   width: MediaQuery.of(context).size.width-24,
          //   height: 40,
          //   child: RaisedButton(
          //     color: Colors.blue,
          //     onPressed: () => Navigator.pop(context, "我是返回值"),
          //     child: Text("退出登录",style:TextStyle(color: Colors.white,fontSize: 14.0)),
          //     shape: RoundedRectangleBorder(
          //           side: BorderSide.none,
          //           borderRadius: BorderRadius.all(Radius.circular(20))
          //       ),
          //
          //   ),
          // ),
          // InkWell(
          //
          //   onTap: (){
          //     controller.age(controller.age.value == 2?1:2);
          //   },
          //   child: Text("change color"),
          // ),
          // RaisedButton(
          //   onPressed: () => Navigator.pop(context, "我是返回值"),
          //   child: Text("返回"),
          // ),
          // Obx((){
          //   return
          //     Container(
          //       width: 100,height: 100,color: controller.age.value == 2 ? Colors.yellow : Colors.blue,
          //     );
          // })
        ],
      ),
      // ),
    );
  }
}
