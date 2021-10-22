import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/pages/member_card_details_header.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/bindings/set_nicname_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/controller/set_nicname_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';

export 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/setting/bindings/set_nicname_bindings.dart';

@GetXRouteGetPage(name: SettingPageKeys.nickName, binding: SetNicNameBinding)
class NickChangePage extends GetView<dynamic> {
  // NickChangePage({Key? key,required this.dic}) : super(key: key);
  // final Map<String, String> dic ;
  final PublicCallback tapOnSaveButton = Get.arguments as PublicCallback;
  Map<String, dynamic> dic = Get.parameters;
  static const list = ['', '确认'];
  static final GlobalKey tfKey = GlobalKey();
  final nickName = "".obs;

  /// 设置控制器
  final _setNicNameController = Get.find<SetNicNameController>();
  @override
  Widget build(BuildContext context) {
    nickName(this.dic["name"] as String);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const DSNavBar(
          title: Text("修改昵称",
              style: TextStyle(
                  color: CustomTheme.naviBarTitleColor, //设置字体颜色
                  fontSize: CustomTheme.fontSize18,
                  fontFamily: CustomTheme.fontFamily //设置字体大小ß
                  ))),
      // AppBar(
      //   title: Text("修改昵称",style: TextStyle(
      //     color: Colors.black,//设置字体颜色
      //     fontSize: 20,//设置字体大小
      //   )),
      //   leading: IconButton(
      //     icon: Icon(Icons.arrow_back_ios,color: Colors.black,),
      //     onPressed:() => Navigator.pop(context, "我是返回值"),
      //   ),
      //   backgroundColor: Colors.white,
      //   centerTitle: true,
      // ),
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
                    padding: EdgeInsets.only(top: 50),
                    itemCount: list.length,
                    separatorBuilder: (context, index) {
                      return Container(
                        color: Colors.white,
                        height: index == 0 ? 40 : 0.5,
                      );
                    },
                    itemBuilder: (context, index) {
                      /*加载到底部时且集合数量小于100的话，获取更多数据*/
                      if (index == list.length - 1 && list.length < 100) {
                        _getMoreData(index);
                      }

                      return index == 1
                          ? Padding(
                              padding: EdgeInsets.only(left: 12.0, right: 12.0),
                              child: Container(
                                // margin: EdgeInsets.only(top: 50),
                                width: MediaQuery.of(context).size.width - 24,
                                height: 40,
                                child: ElevatedButton(
                                    // color: Colors.blue,
                                    onPressed: () {
                                      _setNicNameController.setNicNameAction(
                                          nicname: nickName.value);

                                      tapOnSaveButton(
                                          {"nickName": nickName.value});
                                      // Navigator.pop(context, "我是返回值");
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
                                              Colors.blue), //背景颜色
                                      foregroundColor:
                                          MaterialStateProperty.all(
                                              Colors.black), //字体颜色
                                      overlayColor: MaterialStateProperty.all(
                                          Color(0xffffffff)), // 高亮色
                                      shadowColor: MaterialStateProperty.all(
                                          Color(0xffffffff)), //阴影颜色
                                      elevation:
                                          MaterialStateProperty.all(0), //阴影值
                                      textStyle: MaterialStateProperty.all(
                                          TextStyle(fontSize: 12)), //字体
                                      side: MaterialStateProperty.all(
                                          BorderSide(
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
                          : Container(
                              color: Colors.white,
                              height: index == 0 ? 100 : 48,
                              child: Padding(
                                padding: EdgeInsets.only(left: 12, right: 12),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(height: 10),
                                    Container(
                                      key: tfKey,
                                      height: 60,
                                      child: TextField(
                                        onChanged: (String text) => {
                                          print(text),
                                          tapAction(index, context),
                                          nickName(text)
                                        },
                                        // key: tfKey ,
                                        // maxLength:12,
                                        decoration: InputDecoration(
                                            hintText: nickName.value,
                                            border: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(5.0),
                                                borderSide: BorderSide.none),
                                            enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                  color: Color(0xffeeeeee)),
                                            ),
                                            focusedBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                  color: Color(0xffeeeeee)),
                                            )),
                                      ),
                                    ),
                                    SizedBox(height: 3),
                                    Text("更改昵称让更多朋友记住你哦~".toString(),
                                        style: TextStyle(
                                          color: Color(0xffD8D8D8), //设置字体颜色
                                          fontSize: 12, //设置字体大小
                                        ),
                                        textAlign: TextAlign.left),
                                  ],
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
    print(index);

    RenderBox? renderBox =
        tfKey.currentContext!.findRenderObject() as RenderBox;
    var offset = renderBox.localToGlobal(Offset.zero);
    print(offset);
  }
}
