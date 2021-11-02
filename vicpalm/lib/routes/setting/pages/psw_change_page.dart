import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/bindings/psw_change_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/controller/psw_change_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/pages/retrieve_psw_page.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:encrypt/encrypt.dart';
import 'package:flutter/cupertino.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';

export 'package:com_weclubbing_vicpalm/routes/setting/bindings/psw_change_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';

@GetXRouteGetPage(
    name: SettingPageKeys.pswChange, binding: PswChangePageBinding)
class PswChangePage extends GetView<dynamic> {
  // const PswChangePage({Key? key}) : super(key: key);
  final _pswChangeController = Get.find<PswChangeController>();
  final oldPsw = "".obs;
  final newPsw = "".obs;
  final newPsw2 = "".obs;
  static const list = ['原登录密码', '新登录密码', '确认密码', '修改密码'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),
      appBar: DSNavBar(
        title: const Text("修改密码",
            style: TextStyle(
                color: CustomTheme.naviBarTitleColor, //设置字体颜色
                fontSize: CustomTheme.fontSize18,
                fontFamily: CustomTheme.fontFamily //设置字体大小ß
                )),
        actions: <Widget>[
          InkWell(
            onTap: () {
              Get.toNamed<dynamic>(SettingPageKeys.pswRetrieve);
              // Get.toNamed<dynamic>(SignPageKeys.signResetPassword);

            },
            child: const Text("找回密码",
                style: TextStyle(
                  color: Colors.black, //设置字体颜色
                  fontSize: 10, //设置字体大小
                )),
          ),
          const SizedBox(
            width: 10,
          )
        ],
      ),

      body:

          // Center(
          //   child:
          GestureDetector(
        onTap: () {
          FocusManager.instance.primaryFocus!.unfocus();
        },
        child: Column(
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
                        height: index == 0
                            ? 10
                            : index == 2
                                ? 40
                                : 0.5,
                      );
                    },
                    itemBuilder: (context, index) {
                      /*加载到底部时且集合数量小于100的话，获取更多数据*/
                      if (index == list.length - 1 && list.length < 100) {
                        _getMoreData(index);
                      }

                      return index == 3
                          ? Padding(
                              padding: EdgeInsets.only(left: 12.0, right: 12.0),
                              child: Container(
                                // margin: EdgeInsets.only(top: 50),
                                // width: MediaQuery.of(context).size.width - 100,
                                height: 40,
                                child: ElevatedButton(
                                    // color: Colors.blue,
                                    onPressed: () {
                                      FocusManager.instance.primaryFocus!.unfocus();
                                      if (oldPsw.value.length==0||oldPsw.value=="") {
                                        DSToast.show(text:  "请输入旧密码");
                                        return;
                                      } else if (newPsw.value.length==0||oldPsw.value=="") {
                                        DSToast.show(text:  "密码不能为空");
                                        return;
                                      }else if (newPsw2.value.length==0||newPsw2.value==""){
                                        DSToast.show(text:  "请确认密码");
                                        return;
                                      }else if (newPsw.value!=newPsw2.value){
                                        DSToast.show(text:  "新密码不一致");
                                        return;
                                      }                                    _pswChangeController.loginPswChangeAction(
                                          passwordo: oldPsw.value,
                                          password: newPsw.value,
                                          block: (dynamic v) {
                                            Navigator.pop(context, "我是返回值");
                                          });
                                    },
                                    child: Text(list[index],
                                        style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 14.0)),
                                    // shape: const RoundedRectangleBorder(
                                    //     side: BorderSide.none,
                                    //     borderRadius:
                                    //     BorderRadius.all(Radius.circular(20))),
                                    style: ButtonStyle(
                                      backgroundColor:
                                          MaterialStateProperty.all(
                                              Colors.blue),
                                      //背景颜色
                                      foregroundColor:
                                          MaterialStateProperty.all(
                                              Colors.black),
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
                                      side: MaterialStateProperty.all(
                                          BorderSide(
                                              width: 1,
                                              color: Color(0xffCAD0DB))),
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

                              child: Container(
                                color: Colors.white,
                                height: 48,
                                child: Padding(
                                  padding: EdgeInsets.only(left: 12, right: 12),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Container(
                                        width: 80,
                                        color: Colors.white,
                                        child: Text(list[index].toString(),
                                            style: TextStyle(
                                              color: Colors.black, //设置字体颜色
                                              fontSize: 14, //设置字体大小
                                            )),
                                      ),
                                      Expanded(
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            // SizedBox(height: 10),
                                            Container(
                                              // margin:EdgeInsets.only(top: 6),
                                              width: MediaQuery.of(context)
                                                      .size
                                                      .width -
                                                  24 -
                                                  80 -
                                                  25 -
                                                  10,
                                              height: 48,
                                              color: Colors.white,
                                              child: Obx(() {
                                                return TextField(
                                                  onChanged: (String text) => {
                                                    index == 0 ? oldPsw(text) : (index==1?newPsw(text):newPsw2(text)),
                                                    print(text),
                                                    print(_pswChangeController
                                                        .passwordVisible.value
                                                        .toString()),
                                                  },
                                                  keyboardType: TextInputType.emailAddress,
                                                  maxLength: 20,
                                                  obscureText:
                                                      !_pswChangeController
                                                          .passwordVisible
                                                          .value,
                                                  decoration: InputDecoration(
                                                    counterText: "",
                                                    hintText: "",
                                                    border: OutlineInputBorder(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(5.0),
                                                        borderSide:
                                                            BorderSide.none),
                                                  ),
                                                );
                                              }),
                                            ),

                                            Container(
                                                width: 25,
                                                height: 25,
                                                color: Colors.white,
                                                child: InkWell(
                                                  onTap: () {
                                                    _pswChangeController
                                                        .passwordVisible(
                                                            !_pswChangeController
                                                                .passwordVisible
                                                                .value);
                                                  },
                                                  child: Obx(() {
                                                    return Icon(
                                                      _pswChangeController
                                                                  .passwordVisible
                                                                  .value ==
                                                              true
                                                          ? Icons.visibility_outlined
                                                          : Icons.visibility_off_outlined,




                                                    //   const DSIcon(
                                                    //     icon: Icons.visibility_off_outlined,
                                                    //     size: 20,
                                                    //     color: CustomTheme.gray,
                                                    //   )
                                                    //       : const DSIcon(
                                                    //   icon: Icons.visibility_outlined,
                                                    //   size: 20,
                                                    //   color: CustomTheme.gray,
                                                    // )




                                                      color: Colors.black,
                                                      size: 12.0,
                                                      semanticLabel:
                                                          'Text to announce in accessibility modes',
                                                    );
                                                  }),
                                                )),
                                          ],
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            );
                      //Text("${index}");
                    })),
          ],
        ),
      ),
      // ),
    );
  }




  void _getMoreData(int index) {}

  void tapAction(int index, BuildContext context) {
    print("546464684");
  }



}
