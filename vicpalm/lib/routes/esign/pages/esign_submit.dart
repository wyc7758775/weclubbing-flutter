import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/esign/bindings/submit_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/esign/constants/constants_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/esign/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/esign/controllers/controller.dart';
import 'package:com_weclubbing_vicpalm/routes/esign/controllers/submit_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/esign/models/agreement_management_entity.dart';
import 'package:com_weclubbing_vicpalm/widgets/ds_file_picker/ds_file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/button/button.dart';

import 'esign_protocol_details.dart';

export 'package:com_weclubbing_vicpalm/routes/esign/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/esign/bindings/submit_bindings.dart';

/// 统一信用码
const String gCredOrgUscc = 'CRED_ORG_USCC';
/// 工商注册号
const String gCredOrgRegcode = 'CRED_ORG_REGCODE';

@GetXRouteGetPage(
    name: EsignPageKeys.agreementSubmit,
    binding: SubmitBinding,
)

///协议资料提交页面
class EsignSubmit extends StatelessWidget {

  /// 协议数据
  late AgreementListItem protocolData;

  /// 选择协议类型 个人/企业
  late int signIde;

  /// 控制器
  final controller = Get.find<SubmitController>();

  /// 协议列表控制器
  final listController = Get.find<EsignController>();

  ///构造
  EsignSubmit({Key? key}) : super(key: key) {
    final dynamic protocolDataParams = Get.arguments['protocolData'];
    final dynamic signIdeParams = Get.arguments['signIde'] ?? EsignConstantsKeys.person;
    protocolData = protocolDataParams as AgreementListItem;
    signIde = signIdeParams as int;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const DSNavBar(title: Text("身份认证",
          style: TextStyle(
              color: CustomTheme.naviBarTitleColor, //设置字体颜色
              fontSize: CustomTheme.fontSize18,
              fontFamily: CustomTheme.fontFamily //设置字体大小ß
          ))),
      body: DSLoader(
        request: () async {
          if (protocolData.fileId != null) {
            await controller.getSignInfo(fileId: protocolData.fileId!, signIde:signIde);
          }
          return const DSLoaderEvent.done();
        },
        builder: (BuildContext context) {
          return getContent(context);
        },
      ),
    );
  }

  ///body 内容
  Widget getContent(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
            child: Text(
              "您正在提交和《${protocolData.fileName}》相关协议的资料",
              style: TextStyle(
                  color: DSColors.main_color_blue,
                  fontSize: 13),
            ),
          ),
          if (protocolData.signStatus == 2 && protocolData.auditMemo != null && protocolData.auditMemo!.isNotEmpty && protocolData.signIde == signIde)
            Container(
              margin: const EdgeInsets.only(bottom: 12),
              child: Text(
                "审核不通过：${protocolData.auditMemo}",
                style: TextStyle(
                    color: DSColors.red2,
                    fontSize: 16),
              ),
            ),
          //个人信息/企业信息填写
          if (signIde == EsignConstantsKeys.person)
            getPersonInfoContent(context)
          else
            getStoreInfoContent(context),

          //区县代理银行卡信息填写
          if (protocolData.type == 'region')
            getRegionBankContent(context),
          //身份证/营业执照上传
          getIdCardContent(context),
          //确定上传按钮
          Padding(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
              child: DSButton(
                text: "下一步",
                mainAxisSize: MainAxisSize.max,
                type: DSButtonType.primary,
                size: DSButtonSize.large,
                onPress: () async {
                  Get.offNamedUntil<dynamic>(EsignPageKeys.underreview,
                      (route) {
                        print(Get.currentRoute);
                        print(EsignPageKeys.protocolDetail);
                    print(Get.currentRoute == EsignPageKeys.protocolDetail);
                    return Get.currentRoute == EsignPageKeys.protocolDetail;
                  });
                  // controller.submitData(signIde, protocolData);
                },
              )
          ),
          const SizedBox(
            height: 8,
          ),
        ],
      ),
    );
  }

  ///下划线
  Widget getDivider(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(left:12),
      color: const Color(0xFFF1F2F5),
      width: 363,
      height: 1,
    );
  }

  ///区县正式银行卡
  Widget getRegionBankContent(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top:12),
      width: MediaQuery.of(context).size.width,
      color: DSColors.white,
      child: Column(
        children: [
          getTextInput(
            context: context,
            text: "开户名",
            hintText: "请输入开户名",
            controller: controller.bankOpenNameController,
          ),
          getDivider(context),
          getTextInput(
            context: context,
            text: "开户行",
            hintText: "请输入开户行",
            controller: controller.bankNameController,
          ),
          getDivider(context),
          getTextInput(
            context: context,
            text: "银行卡号",
            hintText: "请输入银行卡号",
            keyboardType: TextInputType.number,
            controller: controller.bankCardNumberController,
          ),
          getDivider(context),
          getTextInput(
            context: context,
            text: "电子邮箱",
            hintText: "请输入电子邮箱",
            keyboardType: TextInputType.emailAddress,
            controller: controller.emailController,
          ),
        ],
      ),
    );
  }

  ///个人类型信息填写
  Widget getPersonInfoContent(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      color: DSColors.white,
      child: Column(
        children: [
          getTextInput(
            context: context,
            text: "姓名",
            hintText: "请输入姓名",
            controller: controller.idCardNameController,
          ),
          //下划线
          getDivider(context),
          SizedBox(
            height: 48,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal:12),
              child: Row(
                children: [
                  SizedBox(
                      width: 88,
                      child: Text(
                        "邀请码",
                        style: TextStyle(color: DSColors.black3, fontSize: 15),
                      )),
                  if (protocolData.inviteCode != null && protocolData.inviteCode!.isNotEmpty)
                    Expanded(
                        child: Text(
                          protocolData.inviteCode!,
                          style: TextStyle(color: DSColors.black3, fontSize: 15),
                        ))
                  else
                    Expanded(
                      child: TextField(
                        controller:controller.inviteCodeController,
                        style: TextStyle(
                          fontSize: 15,
                          color: DSColors.black3,
                        ), //文字大小、颜色
                        maxLines: 1, //最多多少行
                        minLines: 1, //最少多少行
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          hintText: "请输入邀请码",
                          hintStyle: const TextStyle(
                            fontSize: 15,
                          ),
                          border: InputBorder.none,
                          fillColor: DSColors.white,
                          filled: true,
                          isCollapsed: true,
                        ),
                        onChanged: (value) {},
                      ),
                    ),
                ],
              ),
            ),
          ),
          //下划线
          getDivider(context),
          getTextInput(
            context: context,
            text: "身份证号",
            hintText: "请输入身份证号",
            controller: controller.idCardNumController,
            keyboardType: TextInputType.visiblePassword,
            inputFormatters: <TextInputFormatter>[
              LengthLimitingTextInputFormatter(18),
              // FilteringTextInputFormatter.digitsOnly, // 限制输入为数字
              FilteringTextInputFormatter(
                RegExp("[0-9Xx]"),
                allow: true,
              ), //只允许输入数字，字母
            ],
          ),
          getDivider(context),
          getTextInput(
            context: context,
            text: "身份证地址",
            hintText: "请输入身份证地址",
            controller: controller.idCardAddrController,
          ),
          //下划线
          getDivider(context),
          getTextInput(
            context: context,
            text: "手机号码",
            hintText: "请输入银行预留手机号码",
            controller: controller.phoneController,
            keyboardType: TextInputType.phone,
            inputFormatters: <TextInputFormatter>[
              LengthLimitingTextInputFormatter(11),
              FilteringTextInputFormatter.digitsOnly, // 限制输入为数字
            ],
          ),
        ],
      ),
    );
  }

  ///输入框
  Widget getTextInput({
    required BuildContext context,
    required String text,
    required String hintText,
    required TextEditingController controller,
    List<TextInputFormatter>? inputFormatters,
    TextInputType? keyboardType,
    bool isNecessary = true,
  }) {
    return SizedBox(
      height:48,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal:12),
        child: Row(
          children: [
            SizedBox(
                width: 88,
                child: RichText(
                  text: TextSpan(
                      children: [
                        if (isNecessary == true)
                          TextSpan(text: '*', style: TextStyle(color: DSColors.red1, fontSize: 15)),
                        TextSpan(text: text, style: TextStyle(color: DSColors.black3, fontSize: 15)),
                      ]),
                )
            ),
            Expanded(
              child: TextField(
                controller:controller,
                style: TextStyle(
                  fontSize: 15,
                  color: DSColors.black3,
                ), //文字大小、颜色
                maxLines: 1, //最多多少行
                minLines: 1, //最少多少行
                decoration: InputDecoration(
                  hintText: hintText,
                  hintStyle: const TextStyle(
                    fontSize: 15,
                  ),
                  border: InputBorder.none,
                  fillColor: DSColors.white, //背景颜色，必须结合filled: true,才有效
                  filled: true, //重点，必须设置为true，fillColor才有效
                  isCollapsed: true, //重点，相当于高度包裹的意思，必须设置为true，不然有默认奇妙的最小高度
                ),
                inputFormatters: inputFormatters,
                onChanged: (value) {},
                keyboardType: keyboardType,
              ),
            ),
          ],
        ),
      ),
    );
  }

  ///企业类型信息填写
  Widget getStoreInfoContent(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      color: DSColors.white,
      child: Column(
        children: [
          getTextInput(
            context: context,
            text: "企业名称",
            hintText: "请输入企业名称",
            controller: controller.storeNameController,
          ),
          getDivider(context),
          Obx(
            () => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Column(
                  children: [
                    SizedBox(
                      height: 44,
                      child: Row(
                        children: [
                          SizedBox(
                              width: 88,
                              child: RichText(
                                text: TextSpan(children: [
                                  TextSpan(
                                      text: '*',
                                      style: TextStyle(
                                          color: DSColors.red1, fontSize: 15)),
                                  TextSpan(
                                      text: "证件类型",
                                      style: TextStyle(
                                          color: DSColors.black3,
                                          fontSize: 15)),
                                ]),
                              )),
                          DSTouchable(
                            onPress: () {
                              controller.idType =
                                  EsignConstantsKeys.credOrgUscc;
                            },
                            child: Row(
                              children: [
                                Icon(
                                  controller.idType ==
                                          EsignConstantsKeys.credOrgUscc
                                      ? Icons.radio_button_checked
                                      : Icons.radio_button_unchecked_outlined,
                                  color: controller.idType ==
                                          EsignConstantsKeys.credOrgUscc
                                      ? DSColors.main_color_blue
                                      : DSColors.grey,
                                  size: 16,
                                ),
                                const SizedBox(
                                  width: 8,
                                ),
                                Text(
                                  '统一社会信用代码',
                                  style: TextStyle(
                                      color: DSColors.black3, fontSize: 14),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(
                            width: 16,
                          ),
                          DSTouchable(
                            onPress: () {
                              controller.idType =
                                  EsignConstantsKeys.credOrgRegcode;
                            },
                            child: Row(
                              children: [
                                Icon(
                                  controller.idType ==
                                          EsignConstantsKeys.credOrgRegcode
                                      ? Icons.radio_button_checked
                                      : Icons.radio_button_unchecked_outlined,
                                  color: controller.idType ==
                                          EsignConstantsKeys.credOrgRegcode
                                      ? DSColors.main_color_blue
                                      : DSColors.grey,
                                  size: 16,
                                ),
                                const SizedBox(
                                  width: 8,
                                ),
                                Text(
                                  '工商注册号',
                                  style: TextStyle(
                                      color: DSColors.black3, fontSize: 14),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Row(
                      children: [
                        const SizedBox(
                          width: 88,
                        ),
                        Expanded(
                          child: TextField(
                            controller: controller.storeIdNumberController,
                            style: TextStyle(
                              fontSize: 15,
                              color: DSColors.black3,
                            ),
                            //文字大小、颜色
                            maxLines: 1,
                            //最多多少行
                            minLines: 1,
                            //最少多少行
                            decoration: InputDecoration(
                              hintText:
                                  "请输入",
                              hintStyle: const TextStyle(
                                fontSize: 15,
                              ),
                              border: InputBorder.none,
                              fillColor: DSColors.white,
                              //背景颜色，必须结合filled: true,才有效
                              filled: true,
                              //重点，必须设置为true，fillColor才有效
                              isCollapsed: true,
                              //重点，相当于高度包裹的意思，必须设置为true，不然有默认奇妙的最小高度
                              contentPadding: const EdgeInsets.symmetric(
                                vertical: 10,
                              ), //内容内边距，影响高度
                            ),
                            onChanged: (value) {},
                          ),
                        ),
                      ],
                    ),
                  ],
                )),
          ),
          getDivider(context),
          getTextInput(
            context: context,
            text: "企业地址",
            hintText: "请输入企业地址",
            controller: controller.storeAddrController,
          ),
          getDivider(context),
          SizedBox(
            height: 48,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  SizedBox(
                      width: 88,
                      child: Text(
                        "邀请码",
                        style: TextStyle(color: DSColors.black3, fontSize: 15),
                      )),
                  if (protocolData.inviteCode != null &&
                      protocolData.inviteCode!.isNotEmpty)
                    Expanded(
                        child: Text(
                      protocolData.inviteCode!,
                      style: TextStyle(color: DSColors.black3, fontSize: 15),
                    ))
                  else
                    Expanded(
                      child: TextField(
                        controller: controller.inviteCodeController,
                        style: TextStyle(
                          fontSize: 15,
                          color: DSColors.black3,
                        ),
                        //文字大小、颜色
                        maxLines: 1,
                        //最多多少行
                        minLines: 1,
                        //最少多少行
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          hintText: "请输入邀请码",
                          hintStyle: const TextStyle(
                            fontSize: 15,
                          ),
                          border: InputBorder.none,
                          fillColor: DSColors.white,
                          filled: true,
                          isCollapsed: true,
                        ),
                        onChanged: (value) {},
                      ),
                    ),
                ],
              ),
            ),
          ),
          getDivider(context),
          getTextInput(
            context: context,
            text: "法人姓名",
            hintText: "请输入法人姓名",
            controller: controller.idCardNameController,
          ),
          getDivider(context),
          getTextInput(
            context: context,
            text: "法人证件号",
            hintText: "请输入法人证件号",
            controller: controller.idCardNumController,
            keyboardType: TextInputType.visiblePassword,
            inputFormatters: <TextInputFormatter>[
              LengthLimitingTextInputFormatter(18),
              // FilteringTextInputFormatter.digitsOnly, // 限制输入为数字
              FilteringTextInputFormatter(
                RegExp("[0-9Xx]"),
                allow: true,
              ), //只允许输入数字，字母
            ],
          ),
          getDivider(context),
          getTextInput(
            context: context,
            text: "手机号",
            hintText: "请输入手机号",
            controller: controller.phoneController,
            keyboardType: TextInputType.phone,
            inputFormatters: <TextInputFormatter>[
              LengthLimitingTextInputFormatter(11),
              FilteringTextInputFormatter.digitsOnly, // 限制输入为数字
            ],
          ),
        ],
      ),
    );
  }

  /// 身份证选择
  Widget idCardFilePicker (BuildContext context, bool bFront) {
    String assetStr = bFront
        ? "assets/images/my_profit/icon_my_profit_national emblem.png"
        : "assets/images/my_profit/icon_my_profit_portrait.png";

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Obx(() {
          String file = "";
          if (bFront) {
            file = controller.front;
          } else {
            file = controller.back;
          }
          return SizedBox(
            width: 221,
            child: DSFilePicker(
              cellWidth: 221,
              column: 1,
              cellRatio: 92 / 149,
              fileList: file.isEmpty ? [] : [file],
              delBack: ({required int index, required String path}) {
                if (bFront) {
                  controller.front = "";
                } else {
                  controller.back = "";
                }
              },
              callBack: (value) {
                if (value.isNotEmpty && value[0].url != null) {
                  String url = value[0].url!;
                  if (bFront) {
                    controller.front = url;
                  } else {
                    controller.back = url;
                    //身份证识别
                    controller.submitIdCardByImage(1);
                  }
                }
              },
              addBuilder: (BuildContext context, Size size, Function action) {
                return DSTouchable(
                  onPress: () {
                    action();
                  },
                  child: Container(
                    width: size.width,
                    height: size.height,
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.all(Radius.circular(12)),
                      color: DSColors.color_F8,
                    ),
                    alignment: Alignment.center,
                    child: DSImage.asset(
                      assetStr,
                      width: 149,
                      height: 92,
                      fit: BoxFit.fill,
                    ),
                  ),
                );
              },
            ),
          );
        })
      ],
    );
  }

  /// 营业执照选择
  Widget licenseFilePicker (BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Obx(() {
          return SizedBox(
            width: 221,
            child: DSFilePicker(
              cellWidth: 221,
              column: 1,
              cellRatio: 92 / 149,
              fileList: controller.license.isEmpty
                  ? []
                  : [controller.license],
              callBack: (value) {
                if (value.isNotEmpty && value[0].url != null) {
                  controller.license = value[0].url!;
                }
              },
              delBack: ({required int index, required String path}) {
                controller.license = "";
              },
              addBuilder: (BuildContext context, Size size, Function action) {
                return DSTouchable(
                  onPress: () {
                    action();
                  },
                  child: Container(
                    width: size.width,
                    height: size.height,
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.all(Radius.circular(12)),
                      color: DSColors.color_F8,
                    ),
                    alignment: Alignment.center,
                    child: DSImage.asset(
                      "assets/images/e_sign/license_upload.png",
                      width: 149,
                      height: 92,
                      fit: BoxFit.fill,
                    ),
                  ),
                );
              },
            ),
          );
        })
      ],
    );
  }

  /// 身份证营业执照上传
  Widget getIdCardContent(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 12),
      width: MediaQuery.of(context).size.width,
      color: DSColors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.only(left: 12),
            child: Text(
              "身份证反面（人像面）",
              style: TextStyle(color: DSColors.black3, fontSize: 14),
            ),
          ),
          const SizedBox(height: 12),
          idCardFilePicker(context, false),
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.only(left: 12),
            child: Text(
              "身份证正面（国徽面）",
              style: TextStyle(color: DSColors.black3, fontSize: 14),
            ),
          ),
          const SizedBox(height: 12),
          idCardFilePicker(context, true),
          const SizedBox(height: 24),
          if (signIde == EsignConstantsKeys.company)
            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 12),
                  child: Row(
                    children: [
                      Text(
                        "营业执照",
                        style: TextStyle(color: DSColors.black3, fontSize: 14),
                      ),
                      DSTouchable(
                        onPress: () {
                          DSDialog.show(titleText: "企业上传附件示例",
                            contentWidget: DSImage.asset(
                              'assets/images/e_sign/license_example.png',
                              width: 283,
                              height: 284,
                            ),
                          );
                        },
                        child: Padding(
                          padding: const EdgeInsets.only(left:8, right:8),
                          child: Text(
                            "示例",
                            style: TextStyle(color: DSColors.main_color_blue, fontSize: 14),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                licenseFilePicker(context),
                const SizedBox(
                  height: 24,
                ),
              ],
            ),
        ],
      ),
    );
  }
}
