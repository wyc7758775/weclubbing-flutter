import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/certification_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/certification_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/widgets/camera_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/text/text.dart';

export 'package:com_weclubbing_vicpalm/routes/user/bindings/certification_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';

@GetXRouteGetPage(
  name: UserPageKeys.promoter,
  binding: CertificationBinding,
)

///
class BecomePromoter extends StatelessWidget {
  ///
  /// 控制器
  final _certificationController = Get.find<CertificationController>();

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
            margin: EdgeInsets.only(top: 16),
            decoration: const BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(8)),
                color: Colors.white),
            height: 208,
            width: 351,
            child: Column(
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
                        child: const TextField(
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
                        child: const TextField(
                          // controller: nameController,
                          decoration: InputDecoration(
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
            ),
          ),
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
                Container(
                  width: 221,
                  height: 135,
                  margin: EdgeInsets.only(top: 12),
                  decoration: const BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(8)),
                      color: Color.fromRGBO(248, 248, 248, 1)),
                  child: DSTouchable(
                    onPress: () {
                      CameraPage.normal(
                        context: context,
                        callback: (value) {
                          // _certificationController.handleOssUpload(
                          //   entityList: value,
                          // );
                        },
                      );
                    },
                    child: DSImage.asset(
                      'assets/images/icon_positive@2x.png',
                    ),
                  ),
                ),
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
                Container(
                  width: 221,
                  height: 135,
                  margin: EdgeInsets.only(top: 12),
                  decoration: const BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(8)),
                      color: Color.fromRGBO(248, 248, 248, 1)),
                  child: DSImage.asset(
                    'assets/images/icon_back@2x.png',
                  ),
                ),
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
}
