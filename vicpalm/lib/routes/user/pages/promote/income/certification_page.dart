import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/certification_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/certification_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/promote_controller.dart';
import 'package:com_weclubbing_vicpalm/widgets/ds_file_picker/ds_file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/field/field.dart';
import 'package:weclubbing_design/widgets/field/field_theme.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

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

  final _outlineInputBorder = const OutlineInputBorder(
    gapPadding: 0,
    // borderSide: BorderSide(
    //   color: Colors.grey,
    // ),
    borderSide: BorderSide.none,
  );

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
  Widget selectPromptBoxItem({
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
          Container(
            padding: EdgeInsets.all(height! / 20),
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
          if (hint != null)
            const SizedBox(
              height: 10,
            ),
          Text(
            hint ?? "",
            style: const TextStyle(
              color: Colors.blue,
            ),
          ),
        ],
      ),
    );
  }

  /// 营业执照
  Widget businessLicenseView() {
    var statusStr = "";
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
              InkWell(
                onTap: () async {
                  var clipboardData =
                      await Clipboard.getData(Clipboard.kTextPlain); //获取粘贴板中的文本

                  if (clipboardData != null && clipboardData.text != null) {
                    print(clipboardData.text);
                  }
                },
                child: const Text(
                  "营业执照",
                  style: TextStyle(
                    fontSize: 16,
                  ),
                ),
              ),
              Obx(() {
                return _certificationController.creditCodeRelated.max != null
                    ? Text(
                        "一张营业执照只能绑定${_certificationController.creditCodeRelated.max}个掌创人生账户",
                        style: const TextStyle(
                          color: Colors.blue,
                        ),
                      )
                    : Container();
              }),
            ],
          ),
          Row(
            children: [
              const Text(
                "统一信用代码",
                style: TextStyle(),
              ),
              const SizedBox(
                width: 8,
              ),
              if (statusStr.isNotEmpty)
                Row(
                  children: [
                    const Icon(
                      Icons.help_outline,
                      size: 20,
                      color: Colors.red,
                    ),
                    Text(
                      statusStr,
                      style: const TextStyle(
                        color: Colors.red,
                      ),
                    ),
                  ],
                ),
              const SizedBox(
                width: 12,
              ),
              Expanded(
                child: TextField(
                  controller: _certificationController.licenseNumController,
                  // style: TextStyle(
                  //   fontSize: 14,
                  //   color: Colors.black87,
                  // ), //文字大小、颜色
                  maxLines: 1, //最多多少行
                  minLines: 1, //最少多少行
                  textAlign: TextAlign.start,
                  textDirection: TextDirection.rtl,
                  inputFormatters: <TextInputFormatter>[
                    LengthLimitingTextInputFormatter(18),
                    // FilteringTextInputFormatter.digitsOnly, // 限制输入为数字
                    FilteringTextInputFormatter(
                      RegExp("^[a-z0-9A-Z]+"),
                      allow: true,
                    ), //只允许输入数字，字母
                  ],

                  decoration: InputDecoration(
                    hintTextDirection: TextDirection.rtl,
                    hintText: "请输入统一信用代码",
                    hintStyle: const TextStyle(
                      fontSize: 14,
                    ),
                    fillColor: Colors.grey[50], //背景颜色，必须结合filled: true,才有效
                    filled: true, //重点，必须设置为true，fillColor才有效
                    isCollapsed: true, //重点，相当于高度包裹的意思，必须设置为true，不然有默认奇妙的最小高度
                    contentPadding: const EdgeInsets.symmetric(
                      // horizontal: 8,
                      vertical: 10,
                    ), //内容内边距，影响高度
                    border: _outlineInputBorder, //边框，一般下面的几个边框一起设置
                    focusedBorder: _outlineInputBorder,
                    enabledBorder: _outlineInputBorder,
                    disabledBorder: _outlineInputBorder,
                    focusedErrorBorder: _outlineInputBorder,
                    errorBorder: _outlineInputBorder,
                  ),
                  onChanged: (value) {},
                ),
              ),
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
                addBuilder: (BuildContext context, Size size, Function action) {
                  return DSTouchable(
                    onPress: () {
                      action();
                    },
                    child: selectPromptBoxItem(hint: "上传营业执照"),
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
      child: DSFieldTheme(
        data: DSFieldThemeData(
          paddingHorizontal: 0,
          titleColor: DSColors.black3,
          inputColor: DSColors.black3,
          hintColor: DSColors.black9,
        ),
        child: Column(
          children: [
            Row(
              children: const [
                Text(
                  "法人/经营者信息",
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
                        const Text(
                          "拍照/上传身份证国徽面",
                          style: TextStyle(
                            color: Colors.grey,
                          ),
                        ),
                        Obx(() {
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
                                return DSTouchable(
                                  onPress: () {
                                    action();
                                  },
                                  child: selectPromptBoxItem(height: 100),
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
                      ],
                    ),
                  ),
                  const SizedBox(
                    width: 12,
                  ),
                  Expanded(
                    child: Column(
                      children: [
                        const Text(
                          "拍照/上传身份证人像面",
                          style: TextStyle(
                            color: Colors.grey,
                          ),
                        ),
                        Obx(() {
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
                                return DSTouchable(
                                  onPress: () {
                                    action();
                                  },
                                  child: selectPromptBoxItem(height: 100),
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
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Container(
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: DSColors.borderColor,
                  ),
                ),
              ),
              child: Row(
                children: [
                  const Text(
                    "姓名",
                    style: TextStyle(),
                  ),
                  const SizedBox(
                    width: 12,
                  ),
                  Expanded(
                    child: TextField(
                      controller:
                          _certificationController.operatorsInfo[0], //控制器
                      // style: TextStyle(
                      //   fontSize: 14,
                      //   color: Colors.black87,
                      // ), //文字大小、颜色
                      maxLines: 1, //最多多少行
                      minLines: 1, //最少多少行
                      textAlign: TextAlign.start,
                      textDirection: TextDirection.rtl,
                      decoration: InputDecoration(
                        hintTextDirection: TextDirection.rtl,
                        hintText: "请输入真实姓名",
                        hintStyle: const TextStyle(
                          fontSize: 14,
                        ),
                        fillColor:
                            Colors.transparent, //背景颜色，必须结合filled: true,才有效
                        filled: true, //重点，必须设置为true，fillColor才有效
                        isCollapsed:
                            true, //重点，相当于高度包裹的意思，必须设置为true，不然有默认奇妙的最小高度
                        contentPadding: const EdgeInsets.symmetric(
                          // horizontal: 8,
                          vertical: 10,
                        ), //内容内边距，影响高度
                        border: _outlineInputBorder, //边框，一般下面的几个边框一起设置
                        focusedBorder: _outlineInputBorder,
                        enabledBorder: _outlineInputBorder,
                        disabledBorder: _outlineInputBorder,
                        focusedErrorBorder: _outlineInputBorder,
                        errorBorder: _outlineInputBorder,
                      ),
                      onChanged: (value) {},
                    ),
                  ),
                ],
              ),
            ),
            Container(
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: DSColors.color_EE,
                  ),
                ),
              ),
              child: Row(
                children: [
                  const Text(
                    "证件号码",
                    style: TextStyle(),
                  ),
                  const SizedBox(
                    width: 12,
                  ),
                  Expanded(
                    child: TextField(
                      controller:
                          _certificationController.operatorsInfo[1], //控制器
                      // style: TextStyle(
                      //   fontSize: 14,
                      //   color: Colors.black87,
                      // ), //文字大小、颜色
                      maxLines: 1, //最多多少行
                      minLines: 1, //最少多少行
                      textAlign: TextAlign.start,
                      textDirection: TextDirection.rtl,
                      inputFormatters: <TextInputFormatter>[
                        LengthLimitingTextInputFormatter(18),
                        // FilteringTextInputFormatter.digitsOnly, // 限制输入为数字
                        FilteringTextInputFormatter(
                          RegExp("^[0-9X]+"),
                          allow: true,
                        ), //只允许输入数字，字母
                      ],
                      textCapitalization: TextCapitalization.words,

                      // keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        hintTextDirection: TextDirection.rtl,
                        hintText: "请输入证件号码",
                        hintStyle: const TextStyle(
                          fontSize: 14,
                        ),
                        fillColor: Colors.grey[50], //背景颜色，必须结合filled: true,才有效
                        filled: true, //重点，必须设置为true，fillColor才有效
                        isCollapsed:
                            true, //重点，相当于高度包裹的意思，必须设置为true，不然有默认奇妙的最小高度
                        contentPadding: const EdgeInsets.symmetric(
                          // horizontal: 8,
                          vertical: 10,
                        ), //内容内边距，影响高度
                        border: _outlineInputBorder, //边框，一般下面的几个边框一起设置
                        focusedBorder: _outlineInputBorder,
                        enabledBorder: _outlineInputBorder,
                        disabledBorder: _outlineInputBorder,
                        focusedErrorBorder: _outlineInputBorder,
                        errorBorder: _outlineInputBorder,
                      ),
                      onChanged: (value) {},
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 45,
              // color: Colors.orange,
              // margin: EdgeInsets.only(top: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("证件有效期"),
                  Obx(() {
                    return Row(
                      children: [
                        Text(_certificationController.validST),
                        if (_certificationController.validST != "")
                          const Text("至"),
                        Text(_certificationController.validET),
                      ],
                    );
                  }),
                ],
              ),
            ),
          ],
        ),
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
            Row(
              children: const [
                Text(
                  "绑定法人/委托代理人银行卡",
                  style: TextStyle(
                    fontSize: 16,
                  ),
                ),
              ],
            ),
            Container(
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: DSColors.color_EE,
                  ),
                ),
              ),
              child: Row(
                children: [
                  const Text(
                    "持卡人姓名",
                    style: TextStyle(),
                  ),
                  const SizedBox(
                    width: 12,
                  ),
                  Expanded(
                    child: TextField(
                      controller:
                          _certificationController.operatorsBank[0], //控制器

                      // style: TextStyle(
                      //   fontSize: 14,
                      //   color: Colors.black87,
                      // ), //文字大小、颜色
                      maxLines: 1, //最多多少行
                      minLines: 1, //最少多少行
                      textAlign: TextAlign.start,
                      textDirection: TextDirection.rtl,
                      decoration: InputDecoration(
                        hintTextDirection: TextDirection.rtl,
                        hintText: "请输入法人或委托代理",
                        hintStyle: const TextStyle(
                          fontSize: 14,
                        ),
                        fillColor: Colors.grey[50], //背景颜色，必须结合filled: true,才有效
                        filled: true, //重点，必须设置为true，fillColor才有效
                        isCollapsed:
                            true, //重点，相当于高度包裹的意思，必须设置为true，不然有默认奇妙的最小高度
                        contentPadding: const EdgeInsets.symmetric(
                          // horizontal: 8,
                          vertical: 10,
                        ), //内容内边距，影响高度
                        border: _outlineInputBorder, //边框，一般下面的几个边框一起设置
                        focusedBorder: _outlineInputBorder,
                        enabledBorder: _outlineInputBorder,
                        disabledBorder: _outlineInputBorder,
                        focusedErrorBorder: _outlineInputBorder,
                        errorBorder: _outlineInputBorder,
                      ),
                      onChanged: (value) {},
                    ),
                  ),
                ],
              ),
            ),
            Container(
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: DSColors.color_EE,
                  ),
                ),
              ),
              child: Row(
                children: [
                  const Text(
                    "身份证号码",
                    style: TextStyle(),
                  ),
                  const SizedBox(
                    width: 12,
                  ),
                  Expanded(
                    child: TextField(
                      controller:
                          _certificationController.operatorsBank[1], //控制器
                      // style: TextStyle(
                      //   fontSize: 14,
                      //   color: Colors.black87,
                      // ), //文字大小、颜色
                      maxLines: 1, //最多多少行
                      minLines: 1, //最少多少行
                      textAlign: TextAlign.start,
                      textDirection: TextDirection.rtl,
                      inputFormatters: <TextInputFormatter>[
                        LengthLimitingTextInputFormatter(18),
                        // FilteringTextInputFormatter.digitsOnly, // 限制输入为数字
                        FilteringTextInputFormatter(
                          RegExp("^[0-9X]+"),
                          allow: true,
                        ), //只允许输入数字，字母
                      ],

                      // keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        hintTextDirection: TextDirection.rtl,
                        hintText: "请输入姓名对应身份证号",
                        hintStyle: const TextStyle(
                          fontSize: 14,
                        ),
                        fillColor: Colors.grey[50], //背景颜色，必须结合filled: true,才有效
                        filled: true, //重点，必须设置为true，fillColor才有效
                        isCollapsed:
                            true, //重点，相当于高度包裹的意思，必须设置为true，不然有默认奇妙的最小高度
                        contentPadding: const EdgeInsets.symmetric(
                          // horizontal: 8,
                          vertical: 10,
                        ), //内容内边距，影响高度
                        border: _outlineInputBorder, //边框，一般下面的几个边框一起设置
                        focusedBorder: _outlineInputBorder,
                        enabledBorder: _outlineInputBorder,
                        disabledBorder: _outlineInputBorder,
                        focusedErrorBorder: _outlineInputBorder,
                        errorBorder: _outlineInputBorder,
                      ),
                      onChanged: (value) {},
                    ),
                  ),
                ],
              ),
            ),
            Container(
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: DSColors.color_EE,
                  ),
                ),
              ),
              child: Row(
                children: [
                  const Text(
                    "银行卡卡号",
                    style: TextStyle(),
                  ),
                  const SizedBox(
                    width: 12,
                  ),
                  Expanded(
                    child: TextField(
                      controller:
                          _certificationController.operatorsBank[2], //控制器
                      // style: TextStyle(
                      //   fontSize: 14,
                      //   color: Colors.black87,
                      // ), //文字大小、颜色
                      maxLines: 1, //最多多少行
                      minLines: 1, //最少多少行
                      textAlign: TextAlign.start,
                      textDirection: TextDirection.rtl,
                      inputFormatters: <TextInputFormatter>[
                        // LengthLimitingTextInputFormatter(18),
                        FilteringTextInputFormatter.digitsOnly, // 限制输入为数字
                      ],

                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        hintTextDirection: TextDirection.rtl,
                        hintText: "持卡人银行卡卡号",
                        hintStyle: const TextStyle(
                          fontSize: 14,
                        ),
                        fillColor: Colors.grey[50], //背景颜色，必须结合filled: true,才有效
                        filled: true, //重点，必须设置为true，fillColor才有效
                        isCollapsed:
                            true, //重点，相当于高度包裹的意思，必须设置为true，不然有默认奇妙的最小高度
                        contentPadding: const EdgeInsets.symmetric(
                          // horizontal: 8,
                          vertical: 10,
                        ), //内容内边距，影响高度
                        border: _outlineInputBorder, //边框，一般下面的几个边框一起设置
                        focusedBorder: _outlineInputBorder,
                        enabledBorder: _outlineInputBorder,
                        disabledBorder: _outlineInputBorder,
                        focusedErrorBorder: _outlineInputBorder,
                        errorBorder: _outlineInputBorder,
                      ),
                      onChanged: (value) {},
                    ),
                  ),
                  Icon(
                    Icons.fullscreen,
                    color: DSColors.black9,
                  ),
                ],
              ),
            ),
            Row(
              children: [
                const Text(
                  "银行卡预留手机号",
                  style: TextStyle(),
                ),
                const SizedBox(
                  width: 12,
                ),
                Expanded(
                  child: TextField(
                    controller: _certificationController.operatorsBank[3], //控制器
                    // style: TextStyle(
                    //   fontSize: 14,
                    //   color: Colors.black87,
                    // ), //文字大小、颜色
                    maxLines: 1, //最多多少行
                    minLines: 1, //最少多少行
                    textAlign: TextAlign.start,
                    textDirection: TextDirection.rtl,
                    inputFormatters: <TextInputFormatter>[
                      LengthLimitingTextInputFormatter(11),
                      FilteringTextInputFormatter.digitsOnly, // 限制输入为数字
                    ],

                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintTextDirection: TextDirection.rtl,
                      hintText: "预留手机号",
                      hintStyle: const TextStyle(
                        fontSize: 14,
                      ),
                      fillColor: Colors.grey[50], //背景颜色，必须结合filled: true,才有效
                      filled: true, //重点，必须设置为true，fillColor才有效
                      isCollapsed: true, //重点，相当于高度包裹的意思，必须设置为true，不然有默认奇妙的最小高度
                      contentPadding: const EdgeInsets.symmetric(
                        // horizontal: 8,
                        vertical: 10,
                      ), //内容内边距，影响高度
                      border: _outlineInputBorder, //边框，一般下面的几个边框一起设置
                      focusedBorder: _outlineInputBorder,
                      enabledBorder: _outlineInputBorder,
                      disabledBorder: _outlineInputBorder,
                      focusedErrorBorder: _outlineInputBorder,
                      errorBorder: _outlineInputBorder,
                    ),
                    onChanged: (value) {},
                  ),
                ),
              ],
            ),
          ],
        ),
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
              Text(
                "授权委托书",
                style: TextStyle(
                  fontSize: 16,
                ),
              ),
            ],
          ),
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
                          hint: "上传授权委托书",
                        ),
                      );
                    },
                    fileList: _certificationController.authorization.isEmpty
                        ? []
                        : [_certificationController.authorization],
                    callBack: (value) {
                      _certificationController.authorizationUploadList = value;
                      if ((value[0].url ?? "").isNotEmpty) {
                        _certificationController.authorization = value[0].url!;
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
              child: Container(
                height: 45,
                // color: Colors.orange,
                // margin: const EdgeInsets.only(top: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "授权日期",
                      style: context.t14,
                    ),
                    Row(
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
          );
        },
      ),
    );
  }
}
