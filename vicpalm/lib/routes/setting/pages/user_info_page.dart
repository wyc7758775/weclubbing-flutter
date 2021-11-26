import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/bindings/user_info_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/controller/user_info_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/user_info_response_entity.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart';
import 'package:wechat_camera_picker/wechat_camera_picker.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/setting/bindings/user_info_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';

///

@GetXRouteGetPage(name: SettingPageKeys.info, binding: UserInfoPageBinding)
class UserInfoPage extends GetView<SettingUserInfoController> {
  ///
  const UserInfoPage({Key? key}) : super(key: key);

  /// 用户控制器
  SettingUserInfoController get _userInfoController => controller;

  /// 用户详情
  UserInfoResponseData get userInfo => Get.find<UserController>().userInfo;

  ///
  static const list = ['头像', '昵称', '性别', '生日', '简介', '保存'];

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
      backgroundColor: Color(0xfff8f8f8),
      appBar: const DSNavBar(
          title: Text("基本信息",
              style: TextStyle(
                  color: CustomTheme.naviBarTitleColor, //设置字体颜色
                  fontSize: CustomTheme.fontSize18,
                  fontFamily: CustomTheme.fontFamily //设置字体大小ß
                  ))),
      body: GestureDetector(
        onTap: () {
          FocusManager.instance.primaryFocus!.unfocus();
        },
        child: Column(
          children: [
            Expanded(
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

                      return index == 5
                          ? Container(
                              height: 96,
                              alignment: Alignment.center,
                              child: Padding(
                                padding: const EdgeInsets.only(
                                    left: 12.0, right: 12.0),
                                child: Container(
                                  // margin: EdgeInsets.only(top: 50),
                                  width: MediaQuery.of(context).size.width - 24,
                                  height: 40,
                                  child: GestureDetector(
                                    // color: Colors.blue,

                                    onTap: () {
                                      _userInfoController
                                          .setPersonalIntroAction(
                                              intro: "wecfewce");
                                      Navigator.pop(context, "我是返回值");
                                    },
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(22),
                                      child: Container(
                                        width:
                                            MediaQuery.of(context).size.width -
                                                24,
                                        height: 44,
                                        alignment: Alignment.center,
                                        color: Color(0xff2E6DFF),
                                        child: Text(list[index],
                                            style: const TextStyle(
                                                color: Colors.white,
                                                fontSize: 15.0)),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            )
                          : InkWell(
                              onTap: () => tapAction(index, context),
                              child: Container(
                                // alignment: index==4?Alignment.topLeft:Alignment.center,
                                color: Colors.white,
                                height: index == 4 ? 94 : 48,
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                      left: 12, right: 12),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        width: 50,
                                        height: 48,
                                        color: Colors.white,
                                        alignment: Alignment.centerLeft,
                                        child: Text(list[index].toString(),
                                            style: const TextStyle(
                                              color: Color(0xff27292B), //设置字体颜色
                                              fontSize: 16, //设置字体大小
                                            )),
                                      ),
                                      Container(
                                        width:
                                            MediaQuery.of(context).size.width -
                                                24 -
                                                50,
                                        height: index == 4 ? 55 : 48,
                                        child: index == 4
                                            ? Container(
                                                color: Colors.white,
                                                alignment: Alignment.topLeft,
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          left: 0.0,
                                                          right: 12.0),
                                                  child: TextField(
                                                    // onChanged: (String text) => _phone = text,
                                                    maxLines: null, //不限制行数
                                                    style:
                                                        TextStyle(fontSize: 15),
                                                    maxLength: 50,
                                                    decoration: InputDecoration(
                                                        counterText: "",
                                                        hintText: "编辑个人简介",
                                                        border: OutlineInputBorder(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        5.0),
                                                            borderSide:
                                                                const BorderSide()),
                                                        enabledBorder:
                                                            const OutlineInputBorder(
                                                          borderSide: BorderSide(
                                                              color: Colors
                                                                  .transparent),
                                                        ),
                                                        focusedBorder:
                                                            const OutlineInputBorder(
                                                          borderSide: BorderSide(
                                                              color: Colors
                                                                  .transparent),
                                                        )),
                                                  ),
                                                ),
                                              )
                                            : Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: [
                                                    if (index == 0)
                                                      Container(
                                                        color: const Color(
                                                            0xffF5F5F5),
                                                        width: 36,
                                                        height: 36,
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
                                                                      .imageUrl
                                                                      .value,
                                                                  scale: 2.0,
                                                                  width: 36,
                                                                  height: 36,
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
                                                                      width: 36,
                                                                      height:
                                                                          36,
                                                                    )
                                                                  : Image(
                                                                      image: AssetEntityImageProvider(
                                                                          _userInfoController
                                                                              .image
                                                                              .value,
                                                                          isOriginal:
                                                                              false),
                                                                      width: 36,
                                                                      height:
                                                                          36,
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
                                                                          0,
                                                                          10),
                                                                  style:
                                                                      const TextStyle(
                                                                    color: Color(
                                                                        0xff27292B),
                                                                    //设置字体颜色
                                                                    fontSize:
                                                                        16, //设置字体大小
                                                                  ));
                                                            })
                                                          : (index == 2
                                                              ? Obx(() {
                                                                  return Text(
                                                                      _userInfoController
                                                                          .sex
                                                                          .value,
                                                                      style:
                                                                          const TextStyle(
                                                                        color: Color(
                                                                            0xff27292B),
                                                                        //设置字体颜色
                                                                        fontSize:
                                                                            16, //设置字体大小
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
                                                                              .value,
                                                                          //list[index].toString(),
                                                                          style:
                                                                              const TextStyle(
                                                                            color:
                                                                                Color(0xff27292B),
                                                                            //设置字体颜色
                                                                            fontSize:
                                                                                16, //设置字体大小
                                                                          ));
                                                                    })
                                                                  : const SizedBox()),
                                                    const SizedBox(width: 10),
                                                    AnimatedOpacity(
                                                      duration: const Duration(
                                                          milliseconds: 300),
                                                      opacity: index == 4 ||
                                                              index == 5
                                                          ? 0.0
                                                          : 1.0,
                                                      child: Image.asset(
                                                          "assets/images/setting/icon_forward.png",
                                                          width: 15,
                                                          height: 15),
                                                    )
                                                  ]),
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
