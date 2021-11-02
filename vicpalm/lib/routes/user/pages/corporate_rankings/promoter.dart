import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/bindings/real_name_ac_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/controller/real_name_ac_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart';
import 'package:wechat_camera_picker/wechat_camera_picker.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/text/text.dart';

export 'package:com_weclubbing_vicpalm/routes/setting/bindings/real_name_ac_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';

@GetXRouteGetPage(
  name: UserPageKeys.promoter,
  binding: RealnameACBinding,
)

///
class BecomePromoter extends StatelessWidget {
  ///
  /// 控制器
  final _realNameACController = Get.find<RealNameACController>();

  BecomePromoter({Key? key}) : super(key: key);

  ///
  // const CorporateRanKings({Key? key}) : super(key: key);

  ///
  void initState() {}

  ///
  void dispose() {
    dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "身份认证",
      body: SingleChildScrollView(
        child: Column(children: [
          Column(
            children: [
              Center(
                child: Container(
                  margin: EdgeInsets.only(top: 22),
                  child: Text(
                    "您正在提交和xxx相关协议的质料",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
          Container(
              margin: const EdgeInsets.only(top: 16),
              decoration: const BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(8)),
                  color: Colors.white),
              height: 208,
              width: 351,
              child: Obx(() {
                return Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(top: 16),
                      height: 20,
                      //  color: Colors.black26,
                      child: Row(
                        children: [
                          Container(
                              margin: const EdgeInsets.only(left: 12),
                              // color: Colors.amberAccent,
                              height: 20,
                              width: 63,
                              child: const DSText(
                                data: "*姓名",
                                //style: TextStyle(color: Colors.red),
                              )),
                          Container(
                            margin: const EdgeInsets.fromLTRB(17, 0, 0, 0),
                            //   color: Colors.amberAccent,
                            height: 20,
                            width: 255,
                            child: TextField(
                              controller: TextEditingController(
                                  text: _realNameACController.name.value),
                              // controller: nameController,
                              decoration: InputDecoration(
                                  contentPadding: EdgeInsets.only(bottom: 11.5),
                                  border: InputBorder.none,
                                  hintText: "请输入姓名",
                                  hintStyle: TextStyle(
                                    color: Colors.black26,
                                    fontSize: 14,
                                  )),
                            ),
                          )
                        ],
                      ),
                    ), //输入姓名
                    Container(
                      margin: EdgeInsets.only(top: 15),
                      width: 327,
                      height: 1,
                      color: Colors.black26,
                    ), //分割线
                    Container(
                      margin: const EdgeInsets.only(top: 16),
                      height: 20,
                      //  color: Colors.black26,
                      child: Row(
                        children: [
                          Container(
                              margin: const EdgeInsets.only(left: 12),
                              // color: Colors.amberAccent,
                              height: 20,
                              width: 63,
                              child: const DSText(
                                data: "邀请码",
                                //style: TextStyle(color: Colors.red),
                              )),
                          Container(
                            margin: const EdgeInsets.fromLTRB(17, 0, 0, 0),
                            //   color: Colors.amberAccent,
                            height: 20,
                            width: 255,
                            child: const TextField(
                              // controller: nameController,
                              decoration: InputDecoration(
                                  contentPadding: EdgeInsets.only(bottom: 11.5),
                                  border: InputBorder.none,
                                  hintText: "请填写邀请码",
                                  hintStyle: TextStyle(
                                    color: Colors.black26,
                                    fontSize: 14,
                                  )),
                            ),
                          )
                        ],
                      ),
                    ), //输入邀请码
                    Container(
                      margin: EdgeInsets.only(top: 15),
                      width: 327,
                      height: 1,
                      color: Colors.black26,
                    ), //分割线
                    Container(
                      margin: const EdgeInsets.only(top: 16),
                      height: 20,
                      //  color: Colors.black26,
                      child: Row(
                        children: [
                          Container(
                              margin: const EdgeInsets.only(left: 12),
                              // color: Colors.amberAccent,
                              height: 20,
                              width: 63,
                              child: const DSText(
                                data: "*身份证号",
                                //style: TextStyle(color: Colors.red),
                              )),
                          Container(
                            margin: const EdgeInsets.fromLTRB(17, 0, 0, 0),
                            //   color: Colors.amberAccent,
                            height: 20,
                            width: 255,
                            child: TextField(
                              controller: TextEditingController(
                                  text: _realNameACController.cardNumber.value),
                              decoration: const InputDecoration(
                                  contentPadding: EdgeInsets.only(bottom: 11.5),
                                  border: InputBorder.none,
                                  hintText: "请输入身份证",
                                  hintStyle: TextStyle(
                                    color: Colors.black26,
                                    fontSize: 14,
                                  )),
                            ),
                          )
                        ],
                      ),
                    ), //输入身份证
                    Container(
                      margin: EdgeInsets.only(top: 15),
                      width: 327,
                      height: 1,
                      color: Colors.black26,
                    ), //分割线
                    Container(
                      margin: const EdgeInsets.only(top: 16),
                      height: 20,
                      //  color: Colors.black26,
                      child: Row(
                        children: [
                          Container(
                              margin: const EdgeInsets.only(left: 12),
                              // color: Colors.amberAccent,
                              height: 20,
                              width: 63,
                              child: const DSText(
                                data: "*联系方式",
                                //style: TextStyle(color: Colors.red),
                              )),
                          Container(
                            margin: const EdgeInsets.fromLTRB(17, 0, 0, 0),
                            //   color: Colors.amberAccent,
                            height: 20,
                            width: 255,
                            child: const TextField(
                              // controller: nameController,
                              decoration: InputDecoration(
                                  contentPadding: EdgeInsets.only(bottom: 11.5),
                                  border: InputBorder.none,
                                  hintText: "请输入联系方式",
                                  hintStyle: TextStyle(
                                    color: Colors.black26,
                                    fontSize: 14,
                                  )),
                            ),
                          )
                        ],
                      ),
                    ), //输入联系方式
                  ],
                );
              })),
          Container(
            margin: EdgeInsets.only(top: 12),
            decoration: const BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(8)),
                color: Colors.white),
            height: 390,
            width: 351,
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      margin: const EdgeInsets.fromLTRB(12, 16, 0, 0),
                      child: const DSText(
                        data: "身份证反面（人像面）",
                        style: TextStyle(fontSize: 14),
                      ),
                    ),
                  ],
                ),
                sfz(context, 1),
                Row(
                  children: [
                    Container(
                      margin: const EdgeInsets.fromLTRB(12, 16, 0, 0),
                      child: const DSText(
                        data: "身份证正面（国徽面）",
                        style: TextStyle(fontSize: 14),
                      ),
                    ),
                  ],
                ),
                sfz(context, 0),
              ],
            ),
          ),
          Container(
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(8)),
              color: Color.fromARGB(
                255,
                46,
                109,
                255,
              ),
            ),
            margin: const EdgeInsets.only(top: 16),
            height: 44,
            width: 343,
            child: const Center(
                child: DSText(
              data: "下一步",
              style: TextStyle(color: Colors.white, fontSize: 16),
            )),
          ),
        ]),
      ),
    );
  }

  Widget sfz(BuildContext context, int index) {
    return GestureDetector(
      onTap: () => selsetImage(context, index),
      child: Container(
          width: 221,
          height: 135,
          margin: EdgeInsets.only(top: 12),
          decoration: const BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(8)),
              color: Color.fromRGBO(248, 248, 248, 1)),
          child: Obx(() {
            return index == 0
                ? ((_realNameACController.imageF.value != null &&
                        _realNameACController.imageF.value.id != "0")
                    ? Image(
                        image: AssetEntityImageProvider(
                            _realNameACController.imageF.value,
                            isOriginal: false),
                        fit: BoxFit.contain)
                    : DSImage.asset(
                        'assets/images/icon_back@2x.png',
                      ))
                : ((_realNameACController.imageZ.value != null &&
                        _realNameACController.imageZ.value.id != "0")
                    ? Image(
                        image: AssetEntityImageProvider(
                            _realNameACController.imageZ.value,
                            isOriginal: false),
                        fit: BoxFit.contain)
                    : DSImage.asset(
                        'assets/images/icon_positive@2x.png',
                      ));
          })),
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
