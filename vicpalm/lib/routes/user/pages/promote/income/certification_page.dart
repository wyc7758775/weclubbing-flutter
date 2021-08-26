import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/certification_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/certification_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/widgets/camera_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart';
import 'package:wechat_camera_picker/wechat_camera_picker.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/field/field.dart';
import 'package:weclubbing_design/widgets/field/field_theme.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

/// create by 韦斌 on 2021/8/17 17:01
/// 说明: 资质认证
@GetXRouteGetPage(
  name: UserPageKeys.certificationPage,
  binding: CertificationBinding,
)
class CertificationPage extends StatefulWidget {
  /// 构造函数
  const CertificationPage({Key? key}) : super(key: key);

  @override
  _CertificationPageState createState() => _CertificationPageState();
}

class _CertificationPageState extends State<CertificationPage> {
  /// 控制器
  final _certificationController = Get.find<CertificationController>();

  /// 基础信息item
  Widget basicInfoItemView({
    String? title,
    double? titleWidth = 60,
    String? hint,
    TextInputType? keyboarType,
    String? value,
    Function(String text)? onChange,
    bool? isShowBorder = true,
  }) {
    return Column(
      children: [
        SizedBox(
          height: 45,
          child: DSFieldTheme(
            data: DSFieldThemeData(
              paddingHorizontal: 0,
              titleWidth: titleWidth,
              titleSize: 14,
              titleColor: DSColors.black3,
            ),
            child: DSField.input(
              textAlign: TextAlign.end,
              title: title ?? "",
              hint: hint ?? "",
              value: value,
              keyboarType: keyboarType,
              change: onChange,
            ),
          ),
        ),
        if (isShowBorder!)
          Container(
            width: MediaQuery.of(context).size.width,
            height: 1,
            color: DSColors.color_E5,
          ),
      ],
    );
  }

  /// 选择提示框
  Widget selectPromptBox({
    String? hint = '上传',
    String? url,
    bool isShowExample = false,
    Function()? onUploadPress, // 上传按钮点击事件
    Function()? onImgPress, // 点击
    Function()? onExamplePress,
    Function()? onClosePress,
  }) {
    return Stack(
      children: [
        if (url == "" || url == null)
          DSTouchable(
            onPress: onUploadPress,
            child: Container(
              width: MediaQuery.of(context).size.width,
              height: 160,
              decoration: BoxDecoration(
                color: Colors.grey.withAlpha(30),
                borderRadius: BorderRadius.circular(DSCommonStyles.borderSm),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: Colors.grey.withAlpha(100)),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.add,
                      color: Colors.blue,
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  DSText(
                    data: hint,
                    style: const TextStyle(
                      color: Colors.blue,
                    ),
                  ),
                ],
              ),
            ),
          )
        else
          DSTouchable(
            onPress: onImgPress,
            child: Container(
              width: MediaQuery.of(context).size.width,
              height: 160,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(DSCommonStyles.borderSm),
                image: DecorationImage(
                  image: NetworkImage(url),
                  fit: BoxFit.fill,
                ),
              ),
            ),
          ),
        Visibility(
          visible: isShowExample,
          child: DSTouchable(
            onPress: onExamplePress,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 5,
              ),
              margin: const EdgeInsets.only(
                top: 10,
                left: 10,
              ),
              decoration: BoxDecoration(
                color: Colors.grey,
                borderRadius: BorderRadius.circular(100),
              ),
              child: DSText(
                data: '实例模板',
                style: TextStyle(
                  fontSize: 12,
                  color: DSColors.white,
                ),
              ),
            ),
          ),
        ),
        Visibility(
          visible: url != null && url != "",
          child: Positioned(
            right: 0,
            // top: 20,
            child: GestureDetector(
              onTap: onClosePress,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey,
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(DSCommonStyles.borderSm),
                    bottomLeft: Radius.circular(DSCommonStyles.borderSm),
                  ),
                ),
                child: const Icon(Icons.close),
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// 营业执照
  Widget businessLicenseView() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 16,
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const DSText(
                data: "营业执照",
                style: TextStyle(
                  fontSize: 16,
                ),
              ),
              Obx(() {
                return _certificationController.creditCodeRelated.max != null
                    ? DSText(
                        data:
                            "一张营业执照只能绑定${_certificationController.creditCodeRelated.max}个掌创人生账户",
                        style: const TextStyle(
                          color: Colors.blue,
                        ),
                      )
                    : Container();
              }),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(
              top: 12,
            ),
            child: Obx(() {
              return basicInfoItemView(
                  title: "统一信用代码",
                  titleWidth: 120,
                  hint: "请输入统一信用代码",
                  isShowBorder: false,
                  value: _certificationController.licenseNum,
                  onChange: (value) {
                    _certificationController.licenseNum = value;
                  });
            }),
          ),
          Obx(() {
            return selectPromptBox(
              hint: "上传营业执照",
              url: _certificationController.license,
              onClosePress: () {
                _certificationController.license = "";
              },
              onUploadPress: () {
                CameraPage.normal(context: context);
              },
            );
          }),
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Obx(() {
              return DSText(
                data:
                    "当前已绑定账号: ${_certificationController.creditCodeRelated.count ?? 0}",
                style: const TextStyle(
                  color: Colors.red,
                  fontSize: 12,
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  /// 法人信息
  Widget corporateInformationView() {
    return Container(
      padding: const EdgeInsets.only(
        left: 16,
        top: 16,
        right: 16,
      ),
      child: Column(
        children: [
          Row(
            children: const [
              DSText(
                data: "法人/经营者信息",
                style: TextStyle(
                  fontSize: 16,
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(
              top: 12,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    children: [
                      const DSText(
                        data: "拍照/上传身份证国徽面",
                        style: TextStyle(
                          color: Colors.grey,
                        ),
                      ),
                      GestureDetector(
                        onTap: () async {
                          showCupertinoModalPopup<dynamic>(
                            context: context,
                            builder: (context) {
                              return CupertinoActionSheet(
                                actions: <Widget>[
                                  CupertinoActionSheetAction(
                                    onPressed: () async {
                                      Navigator.of(context).pop();
                                      final List<AssetEntity>? assets =
                                          await AssetPicker.pickAssets(
                                        context,
                                        maxAssets: 1,
                                      );
                                      if (assets != null) {
                                        // _editCardController
                                        //     .createOssStsUploadWithFile(assets);
                                        // _liveRoomSettingsController
                                        //     .createOssStsUploadWithFile(assets);
                                      }
                                    },
                                    child: const Text('从相册选取'),
                                    // isDefaultAction: true,
                                  ),
                                  CupertinoActionSheetAction(
                                    onPressed: () async {
                                      Navigator.of(context).pop();
                                      CameraPage.identify(
                                        context: context,
                                        title: "上传身份证国徽面",
                                      );
                                    },
                                    child: const Text('拍照'),
                                    // isDestructiveAction: true,
                                  ),
                                ],
                                cancelButton: CupertinoActionSheetAction(
                                  onPressed: () {
                                    Navigator.of(context).pop('cancel');
                                  },
                                  child: const Text('取消'),
                                ),
                              );
                            },
                          );
                        },
                        child: Container(
                          width: MediaQuery.of(context).size.width,
                          height: 100,
                          margin: EdgeInsets.only(top: 10),
                          color: Colors.orange,
                          child: Icon(
                            Icons.add,
                            color: DSColors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  width: 12,
                ),
                Expanded(
                  child: Column(
                    children: [
                      const DSText(
                        data: "拍照/上传身份证人像面",
                        style: TextStyle(
                          color: Colors.grey,
                        ),
                      ),
                      GestureDetector(
                        onTap: () async {
                          showCupertinoModalPopup<dynamic>(
                            context: context,
                            builder: (context) {
                              return CupertinoActionSheet(
                                actions: <Widget>[
                                  CupertinoActionSheetAction(
                                    onPressed: () async {
                                      Navigator.of(context).pop();
                                      final List<AssetEntity>? assets =
                                          await AssetPicker.pickAssets(
                                        context,
                                        maxAssets: 1,
                                      );
                                      if (assets != null) {
                                        // _editCardController
                                        //     .createOssStsUploadWithFile(assets);
                                        // _liveRoomSettingsController
                                        //     .createOssStsUploadWithFile(assets);
                                      }
                                    },
                                    child: const Text('从相册选取'),
                                    // isDefaultAction: true,
                                  ),
                                  // CupertinoActionSheetAction(
                                  //   onPressed: () async {
                                  //     Navigator.of(context).pop();
                                  //
                                  //     final AssetEntity? entity =
                                  //         await CameraPicker.pickFromCamera(
                                  //       context,
                                  //       // enableRecording: true,
                                  //       foregroundBuilder: (CameraValue value) {
                                  //         return Scaffold(
                                  //           backgroundColor: Colors.transparent,
                                  //           appBar: AppBar(
                                  //             backgroundColor:
                                  //                 Colors.transparent,
                                  //             elevation: 0,
                                  //             automaticallyImplyLeading: false,
                                  //             centerTitle: true,
                                  //             title: Padding(
                                  //               padding:
                                  //                   const EdgeInsets.symmetric(
                                  //                 horizontal: 50,
                                  //               ),
                                  //               child: DSText(
                                  //                 data: "上传身份证人像面",
                                  //                 style: TextStyle(
                                  //                   color: Colors.white,
                                  //                   fontSize: 16,
                                  //                 ),
                                  //               ),
                                  //             ),
                                  //           ),
                                  //           body: Align(
                                  //             child: Column(
                                  //               crossAxisAlignment:
                                  //                   CrossAxisAlignment.start,
                                  //               children: [
                                  //                 Container(
                                  //                   padding:
                                  //                       EdgeInsets.symmetric(
                                  //                     horizontal: 10,
                                  //                     vertical: 2,
                                  //                   ),
                                  //                   decoration: BoxDecoration(
                                  //                     color: DSColors.black3,
                                  //                     borderRadius:
                                  //                         BorderRadius.circular(
                                  //                             100),
                                  //                   ),
                                  //                   child: DSText(
                                  //                     data: "身份证仅用于身份验证,请放心上传",
                                  //                     style: TextStyle(
                                  //                       color: Colors.white,
                                  //                     ),
                                  //                   ),
                                  //                 ),
                                  //                 SizedBox(
                                  //                   height: 20,
                                  //                 ),
                                  //                 Padding(
                                  //                   padding:
                                  //                       const EdgeInsets.only(
                                  //                     top: 2,
                                  //                   ),
                                  //                   child: DSText(
                                  //                     data: "1.请保证证件在有效期内",
                                  //                     style: TextStyle(
                                  //                       color: Colors.white,
                                  //                     ),
                                  //                   ),
                                  //                 ),
                                  //                 Padding(
                                  //                   padding:
                                  //                       const EdgeInsets.only(
                                  //                     top: 2,
                                  //                   ),
                                  //                   child: DSText(
                                  //                     data: "2.照片清晰可辨,信息完整无缺失",
                                  //                     style: TextStyle(
                                  //                       color: Colors.white,
                                  //                     ),
                                  //                   ),
                                  //                 ),
                                  //                 Padding(
                                  //                   padding:
                                  //                       const EdgeInsets.only(
                                  //                     top: 2,
                                  //                   ),
                                  //                   child: DSText(
                                  //                     data: "3.证件照片真实,无修改",
                                  //                     style: TextStyle(
                                  //                       color: Colors.white,
                                  //                     ),
                                  //                   ),
                                  //                 ),
                                  //               ],
                                  //             ),
                                  //           ),
                                  //         );
                                  //       },
                                  //     );
                                  //     final List<AssetEntity> listEntity = [];
                                  //     if (entity != null) {
                                  //       listEntity.add(entity);
                                  //
                                  //       if (listEntity.isNotEmpty) {
                                  //         // _liveRoomSettingsController
                                  //         //     .createOssStsUploadWithFile(listEntity);
                                  //       }
                                  //     }
                                  //   },
                                  //   child: const Text('拍照'),
                                  //   // isDestructiveAction: true,
                                  // ),
                                  CupertinoActionSheetAction(
                                    onPressed: () async {
                                      Navigator.of(context).pop();
                                      CameraPage.identify(
                                        context: context,
                                        title: "上传身份证人像面",
                                        callback: (value) {},
                                      );
                                    },
                                    child: const Text('拍照'),
                                    // isDestructiveAction: true,
                                  ),
                                ],
                                cancelButton: CupertinoActionSheetAction(
                                  onPressed: () {
                                    Navigator.of(context).pop('cancel');
                                  },
                                  child: const Text('取消'),
                                ),
                              );
                            },
                          );
                        },
                        child: Container(
                          width: MediaQuery.of(context).size.width,
                          height: 100,
                          margin: const EdgeInsets.only(top: 10),
                          color: Colors.orange,
                          child: Icon(
                            Icons.add,
                            color: DSColors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(
              top: 12,
            ),
            child: Obx(() {
              return basicInfoItemView(
                  title: "姓名",
                  hint: "请输入真实姓名",
                  // isShowBorder: false,
                  value: _certificationController.idCardName,
                  onChange: (value) {
                    _certificationController.idCardName = value;
                  });
            }),
          ),
          Obx(() {
            return basicInfoItemView(
                title: "证件号码",
                hint: "请输入证件号码",
                value: _certificationController.idCardNumber,
                keyboarType: TextInputType.text,
                onChange: (value) {
                  _certificationController.idCardNumber = value;
                });
          }),
          SizedBox(
            height: 45,
            // color: Colors.orange,
            // margin: EdgeInsets.only(top: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const DSText(data: "证件有效期"),
                Obx(() {
                  return Row(
                    children: [
                      DSText(data: _certificationController.validST),
                      if (_certificationController.validST != "")
                        const DSText(data: "至"),
                      DSText(data: _certificationController.validET),
                    ],
                  );
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// 银行卡信息
  Widget bankCard() {
    return Container(
      padding: const EdgeInsets.only(
        top: 16,
        left: 16,
        right: 16,
      ),
      child: Column(
        children: [
          Row(
            children: const [
              DSText(
                data: "绑定法人/委托代理人银行卡",
                style: TextStyle(
                  fontSize: 16,
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(
              top: 12,
            ),
            child: Obx(() {
              return basicInfoItemView(
                  title: "持卡人姓名",
                  titleWidth: 100,
                  hint: "请输入法人或委托代理...",
                  value: _certificationController.bankCardName,
                  onChange: (value) {
                    _certificationController.bankCardName = value;
                  });
            }),
          ),
          Obx(() {
            return basicInfoItemView(
                title: "身份证号码",
                titleWidth: 100,
                hint: "请输入姓名对应身份证号",
                value: _certificationController.bankCardIdCardNum,
                onChange: (value) {
                  _certificationController.bankCardIdCardNum = value;
                });
          }),
          Obx(() {
            return basicInfoItemView(
                title: "银行卡卡号",
                titleWidth: 100,
                hint: "持卡人银行卡卡号",
                keyboarType: TextInputType.number,
                value: _certificationController.bankCardNum,
                onChange: (value) {
                  _certificationController.bankCardNum = value;
                });
          }),
          Obx(() {
            return basicInfoItemView(
                title: "银行预留手机号",
                titleWidth: 120,
                hint: "请输入预留手机号",
                isShowBorder: false,
                keyboarType: TextInputType.phone,
                value: _certificationController.bankCardPhone,
                onChange: (value) {
                  _certificationController.bankCardPhone = value;
                });
          }),
        ],
      ),
    );
  }

  /// 委托书
  Widget powerAttorneyView() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 16,
      ),
      child: Column(
        children: [
          Row(
            children: const [
              DSText(
                data: "授权委托书",
                style: TextStyle(
                  fontSize: 16,
                ),
              ),
            ],
          ),
          Obx(() {
            return Padding(
              padding: const EdgeInsets.only(top: 12),
              child: selectPromptBox(
                hint: "上传授权委托书",
                isShowExample: true,
                url: _certificationController.authorization,
                onExamplePress: () {
                  Get.toNamed<dynamic>(UserPageKeys.powerAttorneyPage);
                },
                onClosePress: () {
                  _certificationController.authorization = "";
                },
                onUploadPress: () {
                  CameraPage.normal(
                    context: context,
                    callback: (value) {
                      print('print 10:46: ${value}');
                    },
                  );
                },
              ),
            );
          }),
          Obx(() {
            return DSTouchable(
              onPress: () {
                DSDatetimePicker.show(
                  defaultDate: _certificationController.authorizationDate,
                  type: DSDatetimePickerType.date,
                  onConfirm: (DateTime date) {
                    _certificationController.authorizationDate = date;
                  },
                  title: '选择年月日',
                );
              },
              child: Container(
                height: 45,
                // color: Colors.orange,
                // margin: const EdgeInsets.only(top: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const DSText(data: "授权日期"),
                    Row(
                      children: [
                        DSText(
                          data: _certificationController.authorizationDate
                              .format(format: "yyyy-MM-dd"),
                        ),
                        const Padding(
                          padding: EdgeInsets.only(
                            left: 10,
                          ),
                          child: Icon(
                            Icons.arrow_forward_ios,
                            size: 15,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  /// 提交按钮
  Widget submitButtonView() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
      ),
      child: const DSButtonTheme(
        data: DSButtonThemeData.light(),
        child: DSButton(
          mainAxisSize: MainAxisSize.max,
          type: DSButtonType.primary,
          size: DSButtonSize.large,
          text: "提交审核",
        ),
      ),
    );
  }

  /// 分割线
  Widget splitLine() {
    return Container(
      height: 8,
      color: Colors.grey.withAlpha(50),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "资质认证",
      leadingColor: Colors.black,
      appBarColor: DSColors.color_F8,
      titleStyle: TextStyle(
        color: DSColors.black,
        fontSize: 16,
        fontWeight: FontWeight.normal,
      ),
      body: SingleChildScrollView(
        child: Container(
          margin: EdgeInsets.only(
            bottom: MediaQuery.of(context).padding.bottom,
          ),
          child: Column(
            children: [
              splitLine(),
              businessLicenseView(),
              splitLine(),
              corporateInformationView(),
              splitLine(),
              bankCard(),
              splitLine(),
              powerAttorneyView(),
              submitButtonView(),
            ],
          ),
        ),
      ),
    );
  }
}
