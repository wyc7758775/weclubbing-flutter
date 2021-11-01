import 'package:com_weclubbing_vicpalm/routes/im/bindings/bindings.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/im/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';

export 'package:com_weclubbing_vicpalm/routes/im/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/im/bindings/bindings.dart';

@GetXRouteGetPage(
    name: IMPageKeys.imChatGroupNameChange, binding: IMChatDetailBinding)
typedef PublicCallback = void Function(dynamic value);

/// 主页聊天标签页
class IMGroupNameChangePage extends GetView<dynamic> {
  ///
  IMGroupNameChangePage({Key? key}) : super(key: key);

  final PublicCallback tapOnSaveButton = Get.arguments as PublicCallback;
  Map<String, dynamic> dic = Get.parameters;
  final nickName = "".obs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const DSNavBar(
        titleText: '修改群昵称',
        showLeading: false,
      ),
      body: _getContent(context),
    );
  }

  Widget _getContent(BuildContext context) {
    nickName(dic["name"] as String);
    print(nickName.value);
    return Container(
      color: Colors.white,
      // height: 100,
      child: Padding(
        padding: const EdgeInsets.only(left: 12, right: 12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 50),
            Container(
              height: 60,
              child: TextField(
                onChanged: (String text) => {
                  print(text),
                  // tapAction(index, context),
                  nickName(text)
                },
                // key: tfKey ,
                // maxLength:12,
                decoration: InputDecoration(
                    hintText: nickName.value,
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5.0),
                        borderSide: BorderSide.none),
                    enabledBorder: const UnderlineInputBorder(
                      borderSide: BorderSide(color: Color(0xffeeeeee)),
                    ),
                    focusedBorder: const UnderlineInputBorder(
                      borderSide: BorderSide(color: Color(0xffeeeeee)),
                    )),
              ),
            ),
            const SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.only(left: 12.0, right: 12.0),
              child: Container(
                // margin: EdgeInsets.only(top: 50),
                width: MediaQuery.of(context).size.width - 24,
                height: 40,
                child: ElevatedButton(
                    // color: Colors.blue,
                    onPressed: () {
                      // _setNicNameController.setNicNameAction(
                      //     nicname: nickName.value);
                      //
                      tapOnSaveButton({"name": nickName.value});
                      Navigator.pop(context, "我是返回值");
                    },
                    child: const Text('保存',
                        style: TextStyle(color: Colors.white, fontSize: 14.0)),
                    // shape: const RoundedRectangleBorder(
                    //     side: BorderSide.none,
                    //     borderRadius:
                    //     BorderRadius.all(Radius.circular(20))),
                    style: ButtonStyle(
                      backgroundColor:
                          MaterialStateProperty.all(Colors.blue), //背景颜色
                      foregroundColor:
                          MaterialStateProperty.all(Colors.black), //字体颜色
                      overlayColor:
                          MaterialStateProperty.all(Color(0xffffffff)), // 高亮色
                      shadowColor:
                          MaterialStateProperty.all(Color(0xffffffff)), //阴影颜色
                      elevation: MaterialStateProperty.all(0), //阴影值
                      textStyle: MaterialStateProperty.all(
                          const TextStyle(fontSize: 12)), //字体
                      side: MaterialStateProperty.all(const BorderSide(
                          width: 1, color: Color(0xffCAD0DB))), //边框
                      shape: MaterialStateProperty.all(const StadiumBorder(
                          side: BorderSide(
                        //设置 界面效果
                        style: BorderStyle.solid,
                        color: Color(0xffFF7F24),
                      ))), //圆角弧度
                    )),
              ),
            )
          ],
        ),
      ),
    );
  }
}
