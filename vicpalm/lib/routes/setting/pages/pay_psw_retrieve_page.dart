import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';

export 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';

@GetXRouteGetPage(name: SettingPageKeys.payPswRetrieve)
class PayPswRetrievePage extends GetView<dynamic> {
  const PayPswRetrievePage({Key? key}) : super(key: key);
  static const list = ['手机号', '验证码', '下一步'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const DSNavBar(
          title: Text("支付设置",
              style: TextStyle(
                  color: CustomTheme.naviBarTitleColor, //设置字体颜色
                  fontSize: CustomTheme.fontSize18,
                  fontFamily: CustomTheme.fontFamily //设置字体大小ß
                  ))),
      // AppBar(
      //   title: Text("支付设置",
      //       style: TextStyle(
      //         color: Colors.black, //设置字体颜色
      //         fontSize: 20, //设置字体大小
      //       )),
      //   leading: IconButton(
      //     icon: Icon(
      //       Icons.arrow_back_ios,
      //       color: Colors.black,
      //     ),
      //     onPressed: (){Get.toNamed<dynamic>(SettingPageKeys.payPswSet);},
      //         // () => Navigator.pop(context, "我是返回值"),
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
                  padding: EdgeInsets.only(top: 50),
                  itemCount: list.length,
                  separatorBuilder: (context, index) {
                    return Container(
                      color: Colors.white,
                      height: index == 1 ? 40 : 0.5,
                    );
                  },
                  itemBuilder: (context, index) {
                    return index == 2
                        ? Padding(
                            padding: EdgeInsets.only(left: 12.0, right: 12.0),
                            child: Container(
                              // margin: EdgeInsets.only(top: 50),
                              width: MediaQuery.of(context).size.width - 24,
                              height: 40,
                              color: Colors.white,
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
                        : Container(
                            color: Colors.white,
                            height: 48,
                            child: Padding(
                              padding: EdgeInsets.only(left: 12, right: 12),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Container(
                                    width: 50,
                                    color: Colors.white,
                                    child: Text(list[index],
                                        style: const TextStyle(
                                          color: Color(0xff37424D), //设置字体颜色
                                          fontSize: 14, //设置字体大小
                                        ),
                                        textAlign: TextAlign.left),
                                  ),
                                  const SizedBox(width: 10),
                                  Column(
                                    children: [
                                      Row(
                                        children: [
                                          Container(
                                            color: Colors.white,
                                            width: index == 1
                                                ? MediaQuery.of(context)
                                                        .size
                                                        .width -
                                                    24 -
                                                    50 -
                                                    10 -
                                                    14 -
                                                    80
                                                : MediaQuery.of(context)
                                                        .size
                                                        .width -
                                                    24 -
                                                    50 -
                                                    10,
                                            height: 45,
                                            child: TextField(
                                              onChanged: (String text) => {
                                                print(text),
                                                tapAction(index, context)
                                              },
                                              // key: tfKey ,
                                              // maxLength:12,
                                              decoration: const InputDecoration(
                                                  hintText: "this.dic String",
                                                  // border: OutlineInputBorder(
                                                  //     borderRadius:
                                                  //         BorderRadius.circular(5.0),
                                                  //     borderSide:  BorderSide()),
                                                  enabledBorder:
                                                      UnderlineInputBorder(
                                                    borderSide: BorderSide(
                                                        color: Colors.white),
                                                  ),
                                                  focusedBorder:
                                                      UnderlineInputBorder(
                                                    borderSide: BorderSide(
                                                        color: Colors.white),
                                                  )),
                                            ),
                                          ),
                                          index == 1
                                              ? Container(
                                                  width: 80,
                                                  height: 28,
                                                  child: ElevatedButton(
                                                      // color: Colors.blue,
                                                      onPressed: () {
                                                        print('获取验证码');
                                                      },
                                                      // () =>
                                                      // Navigator.pop(context, "我是返回值"),
                                                      child: Text("获取验证码",
                                                          style: const TextStyle(
                                                              color: Color(
                                                                  0xff2F95FB),
                                                              fontSize: 12.0),
                                                          maxLines: 1,
                                                          textAlign:
                                                              TextAlign.left),
                                                      // shape: const RoundedRectangleBorder(
                                                      //     side: BorderSide.none,
                                                      //     borderRadius:
                                                      //     BorderRadius.all(Radius.circular(20))),

                                                      style: ButtonStyle(
                                                        backgroundColor:
                                                            MaterialStateProperty
                                                                .all(Colors
                                                                    .white),
                                                        //背景颜色
                                                        foregroundColor:
                                                            MaterialStateProperty
                                                                .all(Color(
                                                                    0xff2F95FB)),
                                                        //字体颜色
                                                        // overlayColor: MaterialStateProperty.all(
                                                        //     Color(0xff2F95FB)),
                                                        // 高亮色
                                                        // shadowColor: MaterialStateProperty.all(
                                                        //     Color(0xffffffff)),
                                                        //阴影颜色
                                                        elevation:
                                                            MaterialStateProperty
                                                                .all(0),
                                                        //阴影值
                                                        textStyle:
                                                            MaterialStateProperty
                                                                .all(TextStyle(
                                                                    fontSize:
                                                                        8)),
                                                        //字体
                                                        side: MaterialStateProperty
                                                            .all(BorderSide(
                                                                width: 1,
                                                                color: Color(
                                                                    0xff2F95FB))),
                                                        //边框
                                                        shape: MaterialStateProperty.all(
                                                            const StadiumBorder(
                                                                side:
                                                                    BorderSide(
                                                          //设置 界面效果
                                                          style:
                                                              BorderStyle.solid,
                                                          color:
                                                              Color(0xff2F95FB),
                                                        ))), //圆角弧度
                                                      )))
                                              : SizedBox()
                                        ],
                                      ),
                                      Container(
                                        width:
                                            MediaQuery.of(context).size.width -
                                                24 -
                                                50 -
                                                10,
                                        height: 0.5,
                                        color: Color(0xffEEEEEE),
                                      )
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          );
                    //Text("${index}");
                  })),
        ],
      ),
      // ),
    );
  }

  void tapAction(int index, BuildContext context) {
    print(index);
  }
}
