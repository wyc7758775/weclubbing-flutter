import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/esign/bindings/submit_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/esign/constants/constants_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/esign/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/esign/controllers/submit_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/esign/models/agreement_management_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/'
    'goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/widgets/ds_file_picker/ds_file_picker.dart';
import 'package:com_weclubbing_vicpalm/widgets/uploader/aliyun_oss_uploader.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/button/button.dart';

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

  /// 身份证正面
  final frontController = AliyunOssUploaderController();
  /// 身份证反面
  final backController = AliyunOssUploaderController();
  /// 营业执照
  final licenseController = AliyunOssUploaderController();

  /// 身份证号码
  TextEditingController idCardNumController = TextEditingController();
  /// 身份证姓名
  TextEditingController idCardNameController = TextEditingController();
  /// 身份证地址
  TextEditingController idCardAddrController = TextEditingController();
  /// 手机号码
  TextEditingController phoneController = TextEditingController();

  /// 邀请码
  TextEditingController inviteCodeController = TextEditingController();

  /// 统一社会信用代码/工商注册号
  TextEditingController storeIdNumberController = TextEditingController();

  /// 企业地址
  TextEditingController storeAddrController = TextEditingController();
  /// 企业名称
  TextEditingController storeNameController = TextEditingController();

  /// 银行卡开户行
  TextEditingController bankNameController = TextEditingController();
  /// 银行卡号
  TextEditingController bankCardNumberController = TextEditingController();
  /// 银行卡开户名
  TextEditingController bankOpenNameController = TextEditingController();
  /// 电子邮箱
  TextEditingController emailController = TextEditingController();

  ///构造
  EsignSubmit({Key? key}) : super(key: key) {
    final dynamic protocolDataParams = Get.arguments['protocolData'];
    final dynamic signIdeParams = Get.arguments['signIde'] ?? EsignConstantsKeys.person;
    protocolData = protocolDataParams as AgreementListItem;
    signIde = signIdeParams as int;
    if (protocolData.fileId != null) {
      controller.getSignInfo(fileId: protocolData.fileId!, signIde:signIde);
    }
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "身份认证",
      body: getContent(context),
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
              "您正在提交和${protocolData.fileName}相关协议的资料",
              style: TextStyle(
                  color: DSColors.black3,
                  fontSize: 16),
            ),
          ),
          if (protocolData.signStatus == 2 && protocolData.auditMemo != null && protocolData.auditMemo!.isNotEmpty && protocolData.signIde == signIde)
            Container(
              margin: const EdgeInsets.only(top: 12),
              child: Text(
                "审核不通过：${protocolData.auditMemo}",
                style: TextStyle(
                    color: DSColors.black3,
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
                onPress: () {
                  DSDialog.show(titleText: "企业上传附件示例",
                    contentWidget: DSImage.asset(
                      'assets/images/e_sign/license_example.png',
                      width: 283,
                      height: 284,
                    ),
                  );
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

  ///区县正式银行卡
  Widget getRegionBankContent(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 0, left: 12, right: 12),
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(12)),
        color: DSColors.white,
      ),
      child: const TextField(
        // controller: nameController,
        decoration: InputDecoration(
            contentPadding: EdgeInsets.only(bottom: 11.5),
            border: InputBorder.none,
            hintText: "请输入开户名",
            hintStyle: TextStyle(
              color: Colors.black26,
              fontSize: 14,
            )),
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
          Row(
            children: [
              const SizedBox(
                width: 12,
              ),
              const Text(
                "姓名",
                style: TextStyle(),
              ),
              const SizedBox(
                width: 12,
              ),
              Expanded(
                child: TextField(
                  controller:idCardNumController,
                  // style: TextStyle(
                  //   fontSize: 14,
                  //   color: Colors.black87,
                  // ), //文字大小、颜色
                  maxLines: 1, //最多多少行
                  minLines: 1, //最少多少行
                  // textAlign: TextAlign.start,
                  // textDirection: TextDirection.rtl,
                  // keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    hintText: "请输入姓名",
                    hintStyle: const TextStyle(
                      fontSize: 14,
                    ),
                    fillColor: DSColors.white, //背景颜色，必须结合filled: true,才有效
                    filled: true, //重点，必须设置为true，fillColor才有效
                    isCollapsed:
                    true, //重点，相当于高度包裹的意思，必须设置为true，不然有默认奇妙的最小高度
                    contentPadding: const EdgeInsets.symmetric(
                      // horizontal: 8,
                      vertical: 10,
                    ), //内容内边距，影响高度
                  ),
                  onChanged: (value) {},
                ),
              ),
              const SizedBox(
                width: 12,
              ),
            ],
          ),
          Row(
            children: [
              Container(
                  margin: const EdgeInsets.only(left: 12),
                  // color: Colors.amberAccent,
                  height: 20,
                  width: 80,
                  child: const DSText(
                    data: "*姓名",
                    //style: TextStyle(color: Colors.red),
                  )),
              Expanded(
                child: TextField(
                  controller: idCardNumController,
                  decoration: const InputDecoration(
                      contentPadding: EdgeInsets.only(bottom: 11.5),
                      border: InputBorder.none,
                      hintText: "请输入姓名",
                      hintStyle: TextStyle(
                        color: Colors.black26,
                        fontSize: 14,
                      )),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  ///企业类型信息填写
  Widget getStoreInfoContent(BuildContext context) {
    return Container(
      width: 351,
      margin: const EdgeInsets.only(top: 0, left:12),
      child: const TextField(
        // controller: nameController,
        decoration: InputDecoration(
            contentPadding: EdgeInsets.only(bottom: 11.5),
            border: InputBorder.none,
            hintText: "请输入开户名",
            hintStyle: TextStyle(
              color: Colors.black26,
              fontSize: 14,
            )),
      ),
    );
  }

  /// 身份证选择
  Widget idCardFilePicker (BuildContext context, bool bFront) {
    final list = <String>[];
    String assetStr = bFront
        ? "assets/images/my_profit/icon_my_profit_national emblem.png"
        : "assets/images/my_profit/icon_my_profit_portrait.png";

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          width: 221,
          child: DSFilePicker(
            cellWidth: 221,
            column: 1,
            cellRatio: 92 / 149,
            fileList: list,
            callBack: (value) {
              if (value.isNotEmpty && value[0].url != null) {
                String url = value[0].url!;
                if (bFront) {
                  controller.front(url);
                }else {
                  controller.back(url);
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
                  color: DSColors.white,
                  child: DSImage.asset(
                    assetStr,
                    fit: BoxFit.fill,
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  /// 营业执照选择
  Widget licenseFilePicker (BuildContext context) {
    final list = <String>[];

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          width: 221,
          child: DSFilePicker(
            cellWidth: 221,
            column: 1,
            cellRatio: 92 / 149,
            fileList: list,
            callBack: (value) {
              if (value.isNotEmpty && value[0].url != null) {
                String url = value[0].url!;
                controller.license(url);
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
                  color: DSColors.white,
                  child: DSImage.asset(
                    "assets/images/e_sign/license_upload.png",
                    fit: BoxFit.fill,
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  /// 身份证营业执照上传
  Widget getIdCardContent(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 12, left: 12, right: 12),
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(12)),
        color: DSColors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 12, top: 16),
            child: Text(
              "身份证反面（人像面）",
              style: TextStyle(color: DSColors.black3, fontSize: 14),
            ),
          ),
          const SizedBox(height: 12),
          idCardFilePicker(context, false),
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.only(left: 12, top: 16),
            child: Text(
              "身份证正面（国徽面）",
              style: TextStyle(color: DSColors.black3, fontSize: 14),
            ),
          ),
          const SizedBox(height: 12),
          idCardFilePicker(context, true),
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.only(left: 12, top: 16),
            child: Text(
              "营业执照",
              style: TextStyle(color: DSColors.black3, fontSize: 14),
            ),
          ),
          const SizedBox(height: 12),
          licenseFilePicker(context),
          const SizedBox(
            height: 24,
          ),
        ],
      ),
    );
  }
}
