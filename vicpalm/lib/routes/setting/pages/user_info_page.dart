import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/bindings/user_info_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/controller/user_info_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/user_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart';
import 'package:wechat_camera_picker/wechat_camera_picker.dart';

export 'package:com_weclubbing_vicpalm/routes/setting/bindings/user_info_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';

///
@GetXRouteGetPage(name: SettingPageKeys.info, binding: UserInfoPageBinding)
class UserInfoPage extends GetView<dynamic> with UserService {
  // const UserInfoPage({Key? key}) : super(key: key);
  /// 基本信息控制器
  // final _userInfoController = Get.put(UserInfoController());
  final _userInfoController = Get.find<UserInfoController>();
  static const list = ['头像', '昵称', '性别', '生日', '简介', '', '保存'];

  UserInfoPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    _userInfoController.imageUrl(userInfo.headimg);
    _userInfoController.nickName(userInfo.nickname);

    _userInfoController.sex(userInfo.sex.toString() == "male"
        ? "男"
        : userInfo.sex.toString() == "female"
            ? "女"
            : ""); //_userInfoController.sex.value,

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const DSNavBar(
          title: Text("基本信息",
              style: TextStyle(
                  color: CustomTheme.naviBarTitleColor, //设置字体颜色
                  fontSize: CustomTheme.fontSize18,
                  fontFamily: CustomTheme.fontFamily //设置字体大小ß
                  ))),
      // AppBar(
      //   title: Text("基本信息",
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
                  padding: const EdgeInsets.only(top: 10),
                  itemCount: list.length,
                  separatorBuilder: (context, index) {
                    return Container(
                      color:
                          index == 5 ? Colors.white : const Color(0xfff5f5f5),
                      height: index == 5
                          ? 40
                          : index == 4
                              ? 0
                              : 0.5,
                    );
                  },
                  itemBuilder: (context, index) {
                    /*加载到底部时且集合数量小于100的话，获取更多数据*/
                    if (index == list.length - 1 && list.length < 100) {
                      _getMoreData(index);
                    }

                    return index == 6
                        ? Padding(
                            padding:
                                const EdgeInsets.only(left: 12.0, right: 12.0),
                            child: Container(
                              // margin: EdgeInsets.only(top: 50),
                              width: MediaQuery.of(context).size.width - 24,
                              height: 40,
                              child: ElevatedButton(
                                // color: Colors.blue,
                                onPressed: () =>
                                    Navigator.pop(context, "我是返回值"),

                                style: ButtonStyle(
                                  backgroundColor: MaterialStateProperty.all(
                                      Colors.blue), //背景颜色
                                  foregroundColor: MaterialStateProperty.all(
                                      Colors.black), //字体颜色
                                  overlayColor: MaterialStateProperty.all(
                                      const Color(0xffffffff)), // 高亮色
                                  shadowColor: MaterialStateProperty.all(
                                      const Color(0xffffffff)), //阴影颜色
                                  elevation: MaterialStateProperty.all(0), //阴影值
                                  textStyle: MaterialStateProperty.all(
                                      const TextStyle(fontSize: 12)), //字体
                                  side: MaterialStateProperty.all(
                                      const BorderSide(
                                          width: 1,
                                          color: Color(0xffCAD0DB))), //边框
                                  shape: MaterialStateProperty.all(
                                      const StadiumBorder(
                                          side: BorderSide(
                                    //设置 界面效果
                                    style: BorderStyle.solid,
                                    color: Color(0xffFF7F24),
                                  ))), //圆角弧度
                                ),
                                child: Text(list[index],
                                    style: const TextStyle(
                                        color: Colors.white, fontSize: 14.0)),
                              ),
                            ),
                          )
                        : index == 5
                            ? Padding(
                                padding: const EdgeInsets.only(
                                    left: 12.0, right: 12.0),
                                child: TextField(
                                  // onChanged: (String text) => _phone = text,
                                  maxLines: null, //不限制行数

                                  maxLength: 50,
                                  decoration: InputDecoration(
                                      hintText: "默认",
                                      border: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(5.0),
                                          borderSide: const BorderSide()),
                                      enabledBorder: const OutlineInputBorder(
                                        borderSide:
                                            BorderSide(color: Colors.grey),
                                      ),
                                      focusedBorder: const OutlineInputBorder(
                                        borderSide:
                                            BorderSide(color: Colors.grey),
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
                                  height: index == 0 ? 72 : 48,
                                  child: Padding(
                                    padding: const EdgeInsets.only(
                                        left: 12, right: 12),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(list[index].toString(),
                                            style: const TextStyle(
                                              color: Colors.black, //设置字体颜色
                                              fontSize: 14, //设置字体大小
                                            )),
                                        Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.end,
                                            children: [
                                              if (index == 0)
                                                Container(
                                                  color:
                                                      const Color(0xffF5F5F5),
                                                  width: 48,
                                                  height: 48,
                                                  child: Obx(() {
                                                    return (_userInfoController
                                                                    .imageUrl
                                                                    .value !=
                                                                null &&
                                                            _userInfoController
                                                                    .imageUrl
                                                                    .value !=
                                                                "")
                                                        ? Image.network(
                                                            _userInfoController
                                                                .imageUrl.value,
                                                            scale: 2.0,
                                                            width: 48,
                                                            height: 48,
                                                          )
                                                        : ((_userInfoController
                                                                        .image
                                                                        .value
                                                                        .width !=
                                                                    0 &&
                                                                _userInfoController
                                                                        .image
                                                                        .value
                                                                        .height !=
                                                                    0)
                                                            ? Image(
                                                                image: AssetEntityImageProvider(
                                                                    _userInfoController
                                                                        .image
                                                                        .value,
                                                                    isOriginal:
                                                                        false),
                                                                width: 48,
                                                                height: 48,
                                                              )
                                                            : Image(
                                                                image: AssetEntityImageProvider(
                                                                    _userInfoController
                                                                        .image
                                                                        .value,
                                                                    isOriginal:
                                                                        false),
                                                                width: 48,
                                                                height: 48,
                                                              ));
                                                  }),
                                                )
                                              else
                                                index == 3
                                                    ? Obx(() {
                                                        return Text(
                                                            _userInfoController
                                                                .age.value
                                                                .substring(
                                                                    0, 10),
                                                            style:
                                                                const TextStyle(
                                                              color: Color(
                                                                  0xffA0A0A0), //设置字体颜色
                                                              fontSize:
                                                                  14, //设置字体大小
                                                            ));
                                                      })
                                                    : (index == 2
                                                        ? Obx(() {
                                                            return Text(
                                                                _userInfoController
                                                                    .sex.value,
                                                                style:
                                                                    const TextStyle(
                                                                  color: Color(
                                                                      0xffA0A0A0), //设置字体颜色
                                                                  fontSize:
                                                                      14, //设置字体大小
                                                                ));
                                                          })
                                                        : index == 1
                                                            ? Obx(() {
                                                                return Text(
                                                                    // index == 4 ||
                                                                    //     index == 5
                                                                    //     ? ""
                                                                    //     : index == 3
                                                                    //     ? _userInfoController
                                                                    //     .age
                                                                    //     .value
                                                                    //     :
                                                                    _userInfoController
                                                                        .nickName
                                                                        .value, //list[index].toString(),
                                                                    style:
                                                                        const TextStyle(
                                                                      color: Color(
                                                                          0xffA0A0A0), //设置字体颜色
                                                                      fontSize:
                                                                          14, //设置字体大小
                                                                    ));
                                                              })
                                                            : const SizedBox()),
                                              const SizedBox(width: 10),
                                              AnimatedOpacity(
                                                duration: const Duration(
                                                    milliseconds: 300),
                                                opacity:
                                                    index == 4 || index == 5
                                                        ? 0.0
                                                        : 1.0,
                                                child: const Icon(
                                                  Icons.arrow_forward_ios,
                                                  color: Color(0xffcdcdcd),
                                                  size: 12.0,
                                                  semanticLabel:
                                                      'Text to announce in accessibility modes',
                                                ),
                                              )
                                            ]),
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
          //         side: BorderSide.none,
          //         borderRadius: BorderRadius.all(Radius.circular(20))
          //     ),
          //
          //   ),
          // ),
          // InkWell(
          //
          //   onTap: (){
          //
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
          //       width: 100,height: 100,color: Colors.blue,
          //     );
          // })
        ],
      ),
      // ),
    );
  }
  //
  // Container _cupertinoDatePicker(CupertinoDatePickerMode mode) {
  //   return Container(
  //     height: 200,
  //     child: CupertinoDatePicker(
  //       mode: mode,
  //       // 展示模式, 默认为 dateAndTime
  //       initialDateTime: DateTime(2020, 10, 10),
  //       // 默认选中日期
  //       minimumDate: DateTime(2020, 10, 10),
  //       // 最小可选日期
  //       maximumDate: DateTime(2021, 10, 10),
  //       // 最大可选日期
  //
  //       minimumYear: 2020,
  //       // 最小可选年份
  //       maximumYear: 2021,
  //       // 最大可选年份
  //       minuteInterval: 10,
  //       // 分钟间隔
  //       use24hFormat: true,
  //       // 是否采用24小时制
  //       backgroundColor: Colors.cyan,
  //       // 背景色
  //
  //       onDateTimeChanged: (dayTime) {
  //         print("onDateTimeChanged $dayTime");
  //       },
  //     ),
  //   );
  // }

  void _getMoreData(int index) {}

  void tapAction(int index, BuildContext context) async {
    print(index);

    if (index == 0) {
      DSActionSheet.show(
        actions: [
          DSActionSheetItem(name: "拍照", color: Colors.blue),
          DSActionSheetItem(name: "从相册中选取", color: Colors.red)
        ],
        cancelText: "取消",
        onSelect: (item, index1) async {
          // Navigator.of(context).pop();

          if (index1 == 0) {
            final AssetEntity? entity =
                await CameraPicker.pickFromCamera(context);
            final List<AssetEntity> listEntity = [];
            if (entity != null) {
              listEntity.add(entity);
              _userInfoController.image(entity);
              if (listEntity.isNotEmpty) {
                // _liveRoomSettingsController
                //     .createOssStsUploadWithFile(listEntity);
              }
            }
          } else if (index1 == 1) {
            final List<AssetEntity>? assets = await AssetPicker.pickAssets(
              context,
              maxAssets: 1,
            );
            if (assets != null) {
              _userInfoController.image(assets.first);
              // _liveRoomSettingsController
              //     .createOssStsUploadWithFile(assets);
            }
          }
        },
      );
      // Navigator.push<dynamic>(
      //     context,
      //     MaterialPageRoute<dynamic>(
      //         builder: (BuildContext context) => UserInfoPage()));
    } else if (index == 1) {
      // var result = await Navigator.push<dynamic>(context, MaterialPageRoute<dynamic>(builder: (BuildContext context) => NickChangePage(name: "123.456",)));

      // String result = await Navigator.push<dynamic>(
      //   context,
      //   MaterialPageRoute<dynamic>(
      //     builder: (context) {
      //       return NickChangePage(name: "name");
      //     },
      //   ),
      // );

      // String? result = await Navigator.push(
      //   context, new MaterialPageRoute<String>(builder: (context) {
      //   return NickChangePage(name: "name");
      // }, maintainState: false),);
      //
      // print(result);

      Get.toNamed<dynamic>(SettingPageKeys.nickName,
          parameters: {"name": _userInfoController.nickName.value},
          arguments: (dynamic value) {
        print(value);
        Navigator.pop(context, "我是返回值");
        _userInfoController.nickName(value["nickName"] as String);
      });
    } else if (index == 2) {
      DSActionSheet.show(
          actions: [
            const DSActionSheetItem(name: "男", color: Color(0xff37424D)),
            const DSActionSheetItem(name: "女", color: Color(0xff37424D))
          ],
          cancelText: "取消",
          onSelect: (item, index) =>
              {_userInfoController.sex(item.name.toString()), print(index)});
    } else if (index == 3) {
      DSDatetimePicker.show(
          visibleItemCount: 6,
          type: DSDatetimePickerType.date,
          onConfirm: (str) => {
                _userInfoController.age(str.toString()),
                print(_userInfoController.age.value)
              });
    }
  }
}
