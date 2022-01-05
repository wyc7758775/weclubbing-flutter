import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/certification_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/certification_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/promote_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/widgets/w_common/w_input_item_common.dart';
import 'package:com_weclubbing_vicpalm/widgets/ds_file_picker/ds_file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/field/field_theme.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

export 'package:com_weclubbing_vicpalm/routes/user/bindings/certification_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';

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

  /// 控制器
  final _promoteController = Get.find<PromoteController>();

  /// 标题
  Widget titleView({String title = "标题", Widget? right}) {
    return Container(
      height: 45,
      padding: EdgeInsets.symmetric(horizontal: context.wbSize.s12),
      color: context.color_f8f8f8,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: context.t15.bold,
          ),
          right ?? Container(),
        ],
      ),
    );
  }

  /// 选择提示框
  Widget selectPromptBoxItem({
    String? img,
    String? hint,
    double? height = 160,
  }) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.grey.withAlpha(30),
        borderRadius: BorderRadius.circular(DSCommonStyles.borderSm),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          DSImage.asset(
            img ?? "",
            width: 88,
            height: 61,
          ),
          if (hint != null)
            const SizedBox(
              height: 10,
            ),
          Text(
            hint ?? "",
            style: context.t13.color_858c96(context),
          ),
        ],
      ),
    );
  }

  /// 营业执照
  Widget businessLicenseView() {
    var statusStr = "";
    TextStyle hintStyle = context.t15.color_dadee2(context);
    TextStyle style = context.t15.color_27292b(context);

    if (_promoteController.certification.licenseCertification != null &&
        _promoteController.certification.licenseCertification!.status != null) {
      final status =
          _promoteController.certification.licenseCertification!.status;
      if (status == 0) {
        statusStr = '点击查看拒绝理由';
      } else if (status == 1) {
        statusStr = '审核中';
      }
    }
    return Column(
      children: [
        titleView(
          title: "营业执照",
          right: Obx(() {
            return _certificationController.creditCodeRelated.max != null
                ? Text(
                    "一张营业执照只能绑定${_certificationController.creditCodeRelated.max}个掌创人生账户",
                    style: context.t14.color_primary(context),
                  )
                : Container();
          }),
        ),
        Container(
          padding: EdgeInsets.only(
            left: context.wbSize.s12,
            right: context.wbSize.s12,
            bottom: context.wbSize.s16,
          ),
          color: context.color_ffffff,
          child: Column(
            children: [
              InputItemFirst.input(
                hint: "统一信用代码",
                hintText: "请输入统一信用代码",
                padding: EdgeInsets.zero,
                isRequired: false,
                isBorder: false,
                hintStyle: hintStyle,
                style: style,
                controller: _certificationController.licenseNumController,
                inputFormatters: <TextInputFormatter>[
                  LengthLimitingTextInputFormatter(18),
                  // FilteringTextInputFormatter.digitsOnly, // 限制输入为数字
                  FilteringTextInputFormatter(
                    RegExp("^[a-z0-9A-Z]+"),
                    allow: true,
                  ), //只允许输入数字，字母
                ],
              ),
              Obx(() {
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 10,
                  ),
                  child: DSFilePicker(
                    fileType: FileType.image,
                    cellWidth: MediaQuery.of(context).size.width,
                    cellHeight: 160,
                    addBuilder: (
                      BuildContext context,
                      Size size,
                      Function action,
                    ) {
                      return DSTouchable(
                        onPress: () {
                          action();
                        },
                        child: selectPromptBoxItem(
                          img:
                              "assets/images/user/promote/icon_profit_take_notes.png",
                          hint: "上传营业执照",
                        ),
                      );
                    },
                    fileList: _certificationController.license.isEmpty
                        ? []
                        : [_certificationController.license],
                    callBack: (value) {
                      _certificationController.licenseUploadList = value;

                      if ((value[0].url ?? "").isNotEmpty) {
                        _certificationController.license = value[0].url!;
                      }
                      // _editCardController.videoUrl = value[0];
                    },
                    delBack: (index, path) {
                      _certificationController.license = "";
                    },
                  ),
                );
              }),
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Obx(() {
                  return Text(
                    "当前已绑定账号: ${_certificationController.creditCodeRelated.count ?? 0}",
                    style: context.t15.color_red(context),
                  );
                }),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// 法人信息
  Widget corporateInformationView() {
    TextStyle hintStyle = context.t15.color_dadee2(context);
    TextStyle style = context.t15.color_27292b(context);
    return Column(
      children: [
        titleView(title: "法人/经营者信息"),
        Container(
          padding: EdgeInsets.only(
            left: context.wbSize.s12,
            right: context.wbSize.s12,
          ),
          color: context.color_ffffff,
          child: DSFieldTheme(
            data: DSFieldThemeData(
              paddingHorizontal: 0,
              titleColor: DSColors.black3,
              inputColor: DSColors.black3,
              hintColor: DSColors.black9,
            ),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(
                    top: 12,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Obx(() {
                          return Padding(
                            padding: const EdgeInsets.symmetric(
                              vertical: 10,
                            ),
                            child: DSFilePicker(
                              fileType: FileType.image,
                              cellWidth: MediaQuery.of(context).size.width,
                              cellHeight: 100,
                              addBuilder: (BuildContext context, Size size,
                                  Function action) {
                                // return DSTouchable(
                                //   onPress: () {
                                //     action();
                                //   },
                                //   child: selectPromptBoxItem(height: 100),
                                // );
                                return DSTouchable(
                                  onPress: () {
                                    action();
                                  },
                                  child: Container(
                                    width: size.width,
                                    height: size.height,
                                    color: DSColors.white,
                                    child: Image.asset(
                                      "assets/images/my_profit/icon_my_profit_portrait.png",
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                );
                              },
                              fileList:
                                  _certificationController.idCardBack.isEmpty
                                      ? []
                                      : [_certificationController.idCardBack],
                              callBack: (value) {
                                _certificationController.idCardBackUploadList =
                                    value;

                                if (value[0].url != null) {
                                  _certificationController.idCardBack =
                                      value[0].url!;
                                  _certificationController.handleScanIdCard(
                                    url: value[0].url!,
                                    configure: 0,
                                  );
                                }
                              },
                              delBack: (
                                int index,
                                String path,
                              ) {
                                _certificationController.idCardBack = "";
                                _certificationController.operatorsInfo[0].text =
                                    "";
                                _certificationController.operatorsInfo[1].text =
                                    "";
                              },
                            ),
                          );
                        }),
                      ),
                      const SizedBox(
                        width: 12,
                      ),
                      Expanded(
                        child: Obx(() {
                          return Padding(
                            padding: const EdgeInsets.symmetric(
                              vertical: 10,
                            ),
                            child: DSFilePicker(
                              fileType: FileType.image,
                              cellWidth: MediaQuery.of(context).size.width,
                              cellHeight: 100,
                              addBuilder: (
                                BuildContext context,
                                Size size,
                                Function action,
                              ) {
                                // return DSTouchable(
                                //   onPress: () {
                                //     action();
                                //   },
                                //   child: selectPromptBoxItem(height: 100),
                                // );
                                return DSTouchable(
                                  onPress: () {
                                    action();
                                  },
                                  child: Container(
                                    width: size.width,
                                    height: size.height,
                                    color: DSColors.white,
                                    child: Image.asset(
                                      "assets/images/my_profit/icon_my_profit_national emblem.png",
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                );
                              },
                              fileList:
                                  _certificationController.idCardFront.isEmpty
                                      ? []
                                      : [_certificationController.idCardFront],
                              callBack: (value) {
                                _certificationController.idCardFrontUploadList =
                                    value;
                                if (value[0].url != null) {
                                  _certificationController.idCardFront =
                                      value[0].url!;
                                  _certificationController.handleScanIdCard(
                                    url: value[0].url!,
                                    configure: 1,
                                  );
                                }
                              },
                              delBack: (
                                index,
                                String path,
                              ) {
                                _certificationController.idCardFront = "";
                                _certificationController.validST = "";
                                _certificationController.validET = "";
                              },
                            ),
                          );
                        }),
                      ),
                    ],
                  ),
                ),
                InputItemFirst.input(
                  hint: "姓名",
                  hintText: "请输入真实姓名",
                  padding: EdgeInsets.zero,
                  isRequired: false,
                  hintStyle: hintStyle,
                  style: style,
                  controller: _certificationController.operatorsInfo[0],
                ),
                InputItemFirst.input(
                  hint: "证件号码",
                  hintText: "请输入证件号码",
                  padding: EdgeInsets.zero,
                  isRequired: false,
                  hintStyle: hintStyle,
                  style: style,
                  controller: _certificationController.operatorsInfo[1],
                  inputFormatters: <TextInputFormatter>[
                    LengthLimitingTextInputFormatter(18),
                    // FilteringTextInputFormatter.digitsOnly, // 限制输入为数字
                    FilteringTextInputFormatter(
                      RegExp("^[0-9X]+"),
                      allow: true,
                    ), //只允许输入数字，字母
                  ],
                ),
                InputItemFirst(
                  hint: "证件有效期",
                  padding: EdgeInsets.zero,
                  isRequired: false,
                  isBorder: false,
                  right: Obx(() {
                    return Row(
                      children: [
                        Text(_certificationController.validST),
                        if (_certificationController.validST != "")
                          const Text("至"),
                        Text(_certificationController.validET),
                      ],
                    );
                  }),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  /// 银行卡信息
  Widget bankCard() {
    TextStyle hintStyle = context.t15.color_dadee2(context);
    TextStyle style = context.t15.color_27292b(context);
    return Column(
      children: [
        titleView(title: "绑定法人/委托代理人银行卡"),
        Container(
          padding: EdgeInsets.only(
            left: context.wbSize.s12,
            right: context.wbSize.s12,
          ),
          color: context.color_ffffff,
          child: DSFieldTheme(
            data: DSFieldThemeData(
              paddingHorizontal: 0,
              titleColor: DSColors.black3,
              inputColor: DSColors.black3,
              hintColor: DSColors.black9,
              titleWidth: 120,
            ),
            child: Column(
              children: [
                InputItemFirst.input(
                  hint: "持卡人姓名",
                  hintText: "请输入法人或委托代理",
                  padding: EdgeInsets.zero,
                  isRequired: false,
                  hintStyle: hintStyle,
                  style: style,
                  controller: _certificationController.operatorsBank[0],
                ),
                InputItemFirst.input(
                  hint: "身份证号码",
                  hintText: "请输入姓名对应身份证号",
                  padding: EdgeInsets.zero,
                  isRequired: false,
                  hintStyle: hintStyle,
                  style: style,
                  controller: _certificationController.operatorsBank[1],
                  inputFormatters: <TextInputFormatter>[
                    LengthLimitingTextInputFormatter(18),
                    // FilteringTextInputFormatter.digitsOnly, // 限制输入为数字
                    FilteringTextInputFormatter(
                      RegExp("^[0-9X]+"),
                      allow: true,
                    ), //只允许输入数字，字母
                  ],
                ),
                InputItemFirst.input(
                  hint: "银行卡卡号",
                  hintText: "持卡人银行卡卡号",
                  padding: EdgeInsets.zero,
                  isRequired: false,
                  hintStyle: hintStyle,
                  style: style,
                  rightIcon: Icon(
                    Icons.fullscreen,
                    color: DSColors.black9,
                  ),
                  controller: _certificationController.operatorsBank[2],
                  inputFormatters: <TextInputFormatter>[
                    // LengthLimitingTextInputFormatter(18),
                    FilteringTextInputFormatter.digitsOnly, // 限制输入为数字
                  ],
                ),
                InputItemFirst.input(
                  hint: "银行卡预留手机号",
                  hintText: "预留手机号",
                  padding: EdgeInsets.zero,
                  isRequired: false,
                  isBorder: false,
                  hintStyle: hintStyle,
                  style: style,
                  keyboardType: TextInputType.phone,
                  controller: _certificationController.operatorsBank[3],
                  inputFormatters: <TextInputFormatter>[
                    LengthLimitingTextInputFormatter(11),
                    FilteringTextInputFormatter.digitsOnly, // 限制输入为数字
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  /// 委托书
  Widget powerAttorneyView() {
    return Column(
      children: [
        titleView(title: "授权委托书"),
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: context.wbSize.s12,
            // vertical: 16,
          ),
          color: context.color_ffffff,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Stack(
                  children: [
                    Obx(() {
                      return DSFilePicker(
                        fileType: FileType.image,
                        cellWidth: MediaQuery.of(context).size.width,
                        cellHeight: 160,
                        addBuilder:
                            (BuildContext context, Size size, Function action) {
                          return DSTouchable(
                            onPress: () {
                              action();
                            },
                            child: selectPromptBoxItem(
                              img:
                                  "assets/images/user/promote/power_attorney.png",
                              hint: "上传授权委托书",
                            ),
                          );
                        },
                        fileList: _certificationController.authorization.isEmpty
                            ? []
                            : [_certificationController.authorization],
                        callBack: (value) {
                          _certificationController.authorizationUploadList =
                              value;
                          if ((value[0].url ?? "").isNotEmpty) {
                            _certificationController.authorization =
                                value[0].url!;
                          }
                          // _editCardController.videoUrl = value[0];
                        },
                        delBack: (
                          int index,
                          String path,
                        ) {
                          _certificationController.authorization = "";
                        },
                      );
                    }),
                    GestureDetector(
                      // onTap: onExamplePress,
                      onTap: () {
                        Get.toNamed<dynamic>(UserPageKeys.powerAttorneyPage);
                      },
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
                        child: Text(
                          '实例模板',
                          style: TextStyle(
                            fontSize: 12,
                            color: DSColors.white,
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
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
                  child: InputItemFirst(
                    hint: "授权日期",
                    padding: EdgeInsets.zero,
                    isBorder: false,
                    isRequired: false,
                    right: Row(
                      children: [
                        Text(
                          _certificationController.authorizationDate
                              .format(format: "yyyy-MM-dd"),
                          style: context.t14,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(
                            left: 10,
                          ),
                          child: Icon(
                            Icons.arrow_forward_ios,
                            size: 15,
                            color: context.color_000000,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ],
    );
  }

  /// 提交按钮
  Widget submitButtonView() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
      ),
      child: DSButtonTheme(
        data: const DSButtonThemeData.light(),
        child: DSButton(
          onPress: () async {
            _certificationController.createSubmit().then((value) {
              if (value) {
                _promoteController.getCertification();
                Navigator.of(context).pop();
                DSToast.show(text: "保存成功");
              }
            });
          },
          mainAxisSize: MainAxisSize.max,
          type: DSButtonType.primary,
          size: DSButtonSize.large,
          text: "提交审核",
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "资质认证",
      body: DSLoader(
        request: () async {
          await _certificationController.getCertLists();
          return const DSLoaderEvent.done();
        },
        builder: (BuildContext context) {
          return SingleChildScrollView(
            child: Container(
              margin: EdgeInsets.only(
                bottom: MediaQuery.of(context).padding.bottom,
              ),
              child: Column(
                children: [
                  businessLicenseView(),
                  corporateInformationView(),
                  bankCard(),
                  powerAttorneyView(),
                  SizedBox(
                    height: context.wbSize.s24,
                  ),
                  submitButtonView(),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
