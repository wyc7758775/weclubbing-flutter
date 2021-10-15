import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/bindings/psw_change_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/controller/psw_change_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/pages/retrieve_psw_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

import 'package:flutter/cupertino.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';

export 'package:com_weclubbing_vicpalm/routes/setting/bindings/psw_change_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';

@GetXRouteGetPage(
    name: SettingPageKeys.pswChange, binding: PswChangePageBinding)
class PswChangePage extends GetView<dynamic> {
  // const PswChangePage({Key? key}) : super(key: key);
  final _pswChangeController = Get.find<PswChangeController>();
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
      // AppBar(
      //   title: const Text("修改密码",style: TextStyle(
      //     color: Colors.black,//设置字体颜色
      //     fontSize: 20,//设置字体大小
      //   )),
      //   leading: IconButton(
      //     icon: Icon(Icons.arrow_back_ios,color: Colors.black,),
      //     onPressed:() => Navigator.pop(context, "我是返回值"),
      //   ),
      //   actions: <Widget>[
      //     // IconButton(iconSize: 50,icon: const Icon(Icons.add,semanticLabel: "找回密码",),onPressed: (){print("tianjia");},color: Colors.black,),
      //     // IconButton(icon: const Icon(Icons.clear),onPressed: (){print("qingchu");},color: Colors.black,),
      //     // IconButton(icon: const Icon(Icons.arrow_drop_down),onPressed: (){print("gengduo");},color: Colors.black,),
      //     Row(
      //         mainAxisAlignment: MainAxisAlignment.start,
      //         crossAxisAlignment:CrossAxisAlignment.center,
      //         children: [InkWell(
      //       onTap: (){
      //         // Navigator.push<dynamic>(context, MaterialPageRoute<dynamic>(builder: (BuildContext context) => RetrievePswPage()));
      //         Get.toNamed<dynamic>(SettingPageKeys.pswRetrieve);
      //       },
      //       child:const Text("找回密码",style: TextStyle(
      //         color: Colors.black,//设置字体颜色
      //         fontSize: 10,//设置字体大小
      //       )),
      //     ),const SizedBox(width: 10,)]),
      //   ],
      //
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
                                    backgroundColor: MaterialStateProperty.all(
                                        Colors.blue), //背景颜色
                                    foregroundColor: MaterialStateProperty.all(
                                        Colors.black), //字体颜色
                                    overlayColor: MaterialStateProperty.all(
                                        Color(0xffffffff)), // 高亮色
                                    shadowColor: MaterialStateProperty.all(
                                        Color(0xffffffff)), //阴影颜色
                                    elevation:
                                        MaterialStateProperty.all(0), //阴影值
                                    textStyle: MaterialStateProperty.all(
                                        TextStyle(fontSize: 12)), //字体
                                    side: MaterialStateProperty.all(BorderSide(
                                        width: 1,
                                        color: Color(0xffCAD0DB))), //边框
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
                            //    _settingController.age(_settingController.age.value == 2?1:2);
                            //  },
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
                                                  print(text),
                                                  print(_pswChangeController
                                                      .passwordVisible.value
                                                      .toString()),
                                                },
                                                obscureText:
                                                    _pswChangeController
                                                        .passwordVisible.value,
                                                decoration: InputDecoration(
                                                  hintText: "",
                                                  border: OutlineInputBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              5.0),
                                                      borderSide:
                                                          BorderSide.none),
                                                ),
                                              );
                                            }),
                                          ),

                                          Container(
                                              width: 25,
                                              height: 25,
                                              color: Colors.blue,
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
                                                        ? Icons
                                                            .panorama_fish_eye
                                                        : Icons.arrow_forward,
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
          //     _settingController.age(_settingController.age.value == 2?1:2);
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
          //       width: 100,height: 100,color: _settingController.age.value == 2 ? Colors.yellow : Colors.blue,
          //     );
          // })
        ],
      ),
      // ),
    );
  }

  void _getMoreData(int index) {}

  void tapAction(int index, BuildContext context) {
    print(index);
  }
}
