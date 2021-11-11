import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/bindings/real_name_ac_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/controller/real_name_ac_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/models/personal_ac_entity.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart';
import 'package:wechat_camera_picker/wechat_camera_picker.dart';
import 'package:weclubbing_design/widgets/action_sheet/action_sheet.dart';
import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';

export 'package:com_weclubbing_vicpalm/routes/setting/bindings/real_name_ac_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';

@GetXRouteGetPage(name: SettingPageKeys.realNameAc, binding: RealnameACBinding)
class RealNameACPage extends GetView<dynamic> {
  /// 设置控制器
  final _realNameACController = Get.find<RealNameACController>();
  Map<String, dynamic> dic = Get.parameters;
  dynamic model = Get.arguments as dynamic;

  // final _login = Get.put(SignController);
  final FocusNode focusNode = FocusNode();
  var list = [
    '拍摄/上传二代身份证',
    '证件识别结果',
    '姓名',
    '证件类型',
    '证件号码',
    '证件有效期',
    '提交审核',
  ];
  var hintArr = ['', '如识别不准确，请手动修改', '您的真实姓名', '证件类型', '请输入证件号', ''];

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
    FocusManager.instance.primaryFocus!.unfocus();
    print(index);
    //
    // if (index == 0) {
    //   // Navigator.push<dynamic>(
    //   //   context,
    //   //   MaterialPageRoute<dynamic>(
    //   //     settings: const RouteSettings(name: "UserInfoPageName"),
    //   //     builder: (v){
    //   //       return UserInfoPage();
    //   //     },
    //   //   ),
    //   // );
    //   Get.toNamed<dynamic>(SettingPageKeys.info);
    //   // Navigator.push<dynamic>(context, MaterialPageRoute<dynamic>(builder: (BuildContext context) => UserInfoPage()));
    // } else if (index == 1) {
    //   // Navigator.push<dynamic>(
    //   //   context,
    //   //   MaterialPageRoute<dynamic>(
    //   //     settings: const RouteSettings(name: "PswChangePageName"),
    //   //     builder: (v){
    //   //       return PswChangePage();
    //   //     },
    //   //   ),
    //   // );
    //   // Navigator.push<dynamic>(context, MaterialPageRoute<dynamic>(builder: (BuildContext context) => PswChangePage()));
    //   Get.toNamed<dynamic>(SettingPageKeys.pswChange);
    // }else if (index == 2) {
    //   // Get.toNamed<dynamic>(SettingPageKeys.payPswRetrieve);
    //   Get.toNamed<dynamic>(SettingPageKeys.payPswSet);
    // }else if (index == 3) {
    //   Get.toNamed<dynamic>(SettingPageKeys.authenticationCenter);
    // }else if (index == 4) {
    //   Get.toNamed<dynamic>(SettingPageKeys.instructionManual);
    // }
  }

  /// 构建渲染
  @override
  Widget build(BuildContext context) {
    // if (model != null &&
    //     (model is PersonalAcEntity) &&
    //     (model as PersonalAcEntity) != null) {
    //   _realNameACController.imageUrlZ(
    //       "https://img1.baidu.com/it/u=4233525975,1489151226&fm=26&fmt=auto");
    //   _realNameACController.imageUrlF(
    //       "https://img1.baidu.com/it/u=2400892058,1494982090&fm=26&fmt=auto");
    //   _realNameACController.name((model as PersonalAcEntity).name != null
    //       ? (model as PersonalAcEntity).name.toString()
    //       : "");
    //
    //   _realNameACController.cardNumber((model as PersonalAcEntity).url != null
    //       ? (model as PersonalAcEntity).url.toString()
    //       : "");
    //
    //   if ((model as PersonalAcEntity).operatorTime != null) {
    //     ///时间戳转时间
    //     DateTime createTime = DateTime.fromMillisecondsSinceEpoch(
    //         int.parse((model as PersonalAcEntity).operatorTime.toString()));
    //
    //     ///该操作调用库转为12时制时间；2020-03-09 12:55:50.000
    //     String time = createTime.toLocal().toString().substring(0, 10);
    //     _realNameACController.cardOperatorTime(time);
    //   }
    // }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const DSNavBar(
          title: Text("身份认证",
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
          GestureDetector(
        onTap: () {
          FocusManager.instance.primaryFocus!.unfocus();
        },
        child: Column(
          children: [
            Expanded(
                child: ListView.separated(

                    // padding: EdgeInsets.only(top: 10),
                    itemCount: list.length,
                    separatorBuilder: (context, index) {
                      return Container(
                        color: Color(0xfff5f5f5),
                        height: index == 0 || index == 5
                            ? 10
                            : index == 1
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
                              padding: EdgeInsets.only(
                                  left: 12.0, right: 12.0, top: 30),
                              child: Column(children: [
                                Container(
                                  // margin: EdgeInsets.only(top: 50),
                                  width: MediaQuery.of(context).size.width - 32,
                                  height: 40,
                                  child: ElevatedButton(

                                      // color: Colors.blue,
                                      onPressed: () {
                                        // if(model!=null&&((model as PersonalAcEntity).status==2||(model as PersonalAcEntity).status==1)){
                                        //
                                        // }else{
                                        //
                                        // }
                                        print(_realNameACController.name.value);
                                        print(_realNameACController
                                            .cardNumber.value);
                                        print(_realNameACController
                                            .cardOperatorTime.value);

                                        _realNameACController.realNameAcAction(
                                            name: _realNameACController
                                                .name.value,
                                            url: _realNameACController
                                                .cardNumber.value,
                                            urls:
                                                "_realNameACController.imageF.toString()",
                                            validST: _realNameACController
                                                .cardOperatorTime.value,
                                            block: (dynamic v) {
                                              Navigator.pop(context, "我是返回值");
                                            });
                                      },
                                      // Navigator.pop(context, "我是返回值"),

                                      child: Text(list[index],
                                          style: TextStyle(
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
                                SizedBox(
                                  height: 30,
                                ),
                                Text("信息仅用于身份认证，我们保障您的信息安全",
                                    style: TextStyle(
                                      color: Colors.lightBlue, //设置字体颜色
                                      fontSize: 12, //设置字体大小
                                    )),
                              ]),
                            )
                          : index == 0
                              ? Container(
                                  padding: EdgeInsets.only(left: 12, right: 12),
                                  color: Colors.white,
                                  height: 200,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(
                                        height: 10,
                                      ),
                                      Row(
                                        children: [Text(list[index].toString(),
                                            style: const TextStyle(
                                              color: Color(0xff27292B), //设置字体颜色
                                              fontSize: 14, //设置字体大小
                                            )),
                                          Text((model as PersonalAcEntity).status==1?"  审核中":(model as PersonalAcEntity).status==0?"  点击查看被拒原因":"",
                                              style: const TextStyle(
                                                color: Color(0xffff3b30), //设置字体颜色
                                                fontSize: 12, //设置字体大小
                                              )),
                                        ]
                                      ),

                                      SizedBox(
                                        height: 10,
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          sfz(
                                              context,
                                              "拍摄/上传身份证"
                                              "国徽面",
                                              0),
                                          sfz(context, "拍摄/上传身份证人像面", 1)
                                        ],
                                      )
                                    ],
                                  ))
                              : InkWell(
                                  onTap: () => tapAction(index, context),
                                  child: Container(
                                    color: Colors.white,
                                    height: 48,
                                    child: Padding(
                                      padding: const EdgeInsets.only(
                                          left: 12, right: 12),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Container(
                                            color: Colors.white,
                                            width: 90,
                                            child: Text(list[index].toString(),
                                                style: const TextStyle(
                                                  color: Color(0xff27292b), //设置字体颜色
                                                  fontSize: 14, //设置字体大小
                                                )),
                                          ),
                                          // Container(
                                          //  // margin:EdgeInsets.only(top: 6),
                                          //   color:Colors.yellow,
                                          //  width: MediaQuery.of(context).size.width-200,
                                          //  height:40,
                                          //  child:
                                          if (index == 1 || index == 3)
                                            Text(hintArr[index],
                                                style: const TextStyle(
                                                  color: Colors.grey, //设置字体颜色
                                                  fontSize: 14, //设置字体大小
                                                ))
                                          else
                                            Obx(() {
                                              return Container(
                                                width: MediaQuery.of(context)
                                                        .size
                                                        .width -
                                                    24 -
                                                    90 -
                                                    10,
                                                height: 40,
                                                color: Colors.white,
                                                child: TextField(
                                                  onChanged: (String text) => {
                                                    print(text),
                                                    index == 2
                                                        ? _realNameACController
                                                            .name(text)
                                                        : _realNameACController
                                                            .cardNumber(text)
                                                  },
                                                  controller: TextEditingController(
                                                      text: index == 2
                                                          ? _realNameACController
                                                              .name.value
                                                          : (index == 4
                                                              ? _realNameACController
                                                                  .cardNumber
                                                                  .value
                                                              : _realNameACController
                                                                  .cardOperatorTime
                                                                  .value)),
                                                  enabled: index == 1 ||
                                                          index == 3 ||
                                                          index == 5
                                                      ? false
                                                      : true,
                                                  textAlign: TextAlign.right,
                                                  style: const TextStyle(
                                                    color:
                                                        Color(0xff27292b), //设置字体颜色
                                                    fontSize: 14, //设置字体大小
                                                  ),
                                                  obscureText: false,
                                                  decoration: InputDecoration(
                                                      hintText: hintArr[index],
                                                      border:
                                                          OutlineInputBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          5.0),
                                                              borderSide:
                                                                  BorderSide
                                                                      .none),
                                                      enabledBorder:
                                                          const UnderlineInputBorder(
                                                        borderSide: BorderSide(
                                                            color: Color(
                                                                0xffffffff)),
                                                      ),
                                                      focusedBorder:
                                                          const UnderlineInputBorder(
                                                        borderSide: BorderSide(
                                                            color: Color(
                                                                0xffffffff)),
                                                      )),
                                                ),
                                              );
                                            }),
                                          // ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                    })),
          ],
        ),
      ),
      // ),
    );
  }

  Widget sfz(BuildContext context, String title, int index) {
    return GestureDetector(
      onTap: () => selsetImage(context, index),
      child: Container(
          color: Colors.white,
          width: (MediaQuery.of(context).size.width - 24 - 10) / 2,
          height: 160,
          child: Column(
            children: [
              Container(
                height: 18,
                child: Text(title,
                    style: const TextStyle(
                        color: Color(0xffcdcdcd), fontSize: 12.0)),
              ),
              const SizedBox(
                height: 5,
              ),
              Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Color(0xFFf0f0f0), width: 0.5),
                    // 边色与边宽度
                    color: Color(0xFFffffff),
                    // 底色
// borderRadius: new BorderRadius.circular((20.0)), // 圆角度
                    borderRadius: const BorderRadius.vertical(
                        top: Radius.elliptical(10, 10),
                        bottom: Radius.elliptical(10, 10)), // 也可控件一边圆角大小
                  ),
                  child: Obx(() {
                    return index == 0
                        ? ((_realNameACController.imageF.value != null &&
                                _realNameACController.imageF.value.id != "0")
                            ? Image(
                                image: AssetEntityImageProvider(
                                    _realNameACController.imageF.value,
                                    isOriginal: false),
                                fit: BoxFit.contain)
                            : Image.network(
                                _realNameACController.imageUrlF.value,
                                height: 160 - 25,
                                width: (MediaQuery.of(context).size.width -
                                        24 -
                                        10) /
                                    2,
                                fit: BoxFit.contain,
                              ))
                        : ((_realNameACController.imageZ.value != null &&
                                _realNameACController.imageZ.value.id != "0")
                            ? Image(
                                image: AssetEntityImageProvider(
                                    _realNameACController.imageZ.value,
                                    isOriginal: false),
                                fit: BoxFit.contain)
                            : Image.network(
                                _realNameACController.imageUrlZ.value,
                                height: 160 - 25,
                                width: (MediaQuery.of(context).size.width -
                                        24 -
                                        10) /
                                    2,
                                fit: BoxFit.contain,
                              ));
                  }))
            ],
          )),
    );
  }

  void selsetImage(BuildContext context, int index) {
    FocusManager.instance.primaryFocus!.unfocus();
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
            index == 0
                ? _realNameACController.imageF(entity)
                : _realNameACController.imageZ(entity);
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
            index == 0
                ? _realNameACController.imageF(assets.first)
                : _realNameACController.imageZ(assets.first);
            ;
            // _liveRoomSettingsController
            //     .createOssStsUploadWithFile(assets);
          }
        }
      },
    );
  }
}
