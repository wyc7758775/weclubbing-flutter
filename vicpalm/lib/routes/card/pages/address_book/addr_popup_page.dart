import 'dart:async';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/regular.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/address_book/edit_temporary_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/controllers/pay_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 支付密码弹窗
class AddrPopup {
  ///
  static void show({
    // required SmsPopupModel data,
    // required Function(bool value) result,
    Function()? getSmsTap,
  }) {
    final BuildContext context = Get.context!;
    Get.put(PayController()).inputController.text = "";
    final res = AddrPopupPage(
      // data: data,
      // callBack: result,
      getSmsTap: getSmsTap, callBack: (bool value) {},
    );
    showMaterialModalBottomSheet<dynamic>(
      context: context,
      enableDrag: false,
      backgroundColor: DSColors.black.withOpacity(0.3),
      builder: (BuildContext context) {
        return res;
      },
    );
  }
}

/// 短信验证弹窗
class AddrPopupPage extends StatefulWidget {
  /// 构造函数
  AddrPopupPage({
    required this.callBack,
    // required this.data,
    this.getSmsTap,
    Key? key,
  }) : super(key: key);

  /// 界面展示数据
  // AddrPopupModel data;

  /// 验证回调
  final Function(bool value) callBack;

  /// 验证回调
  final Function()? getSmsTap;

  @override
  _AddrPopupPageState createState() => _AddrPopupPageState();
}

class _AddrPopupPageState extends State<AddrPopupPage> {
  /// 控制器
  final _editController = Get.find<EditTemporaryCardController>();

  /// 地址
  final addr = "".obs;

  @override
  void initState() {
    super.initState();
    _inputController.text = _editController.addAddr;
    addr(_editController.addAddr);
    setState(() {});
  }

  /// 线
  Widget lineView() {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: 1,
      color: DSColors.color_E5,
    );
  }

  /// 输入框控制器，一般用于获取文本、修改文本等
  final TextEditingController _inputController = TextEditingController();

  ///焦点节点，一般用于自动获取焦点，取消焦点以便隐藏键盘等
  final FocusNode _inputFocusNode = FocusNode();

  final _outlineInputBorder = const OutlineInputBorder(
    gapPadding: 0,
    borderSide: BorderSide(
      color: Colors.transparent,
    ),
  );

  /// 窗口
  Widget windowView() {
    return Column(
      children: [
        Container(
          width: MediaQuery.of(context).size.width,
          padding: EdgeInsets.symmetric(
            horizontal: DSCommonStyles.spacingSm,
            vertical: 20,
          ),
          decoration: BoxDecoration(
            color: DSColors.white,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            children: [
              const Text(
                "详细地址",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(
                height: 8,
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: DSColors.borderColor,
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _inputController, //控制器
                        // style: TextStyle(
                        //   fontSize: 14,
                        //   color: Colors.black87,
                        // ), //文字大小、颜色
                        maxLines: 1, //最多多少行
                        minLines: 1, //最少多少行
                        inputFormatters: <TextInputFormatter>[
                          LengthLimitingTextInputFormatter(100),
                          // FilteringTextInputFormatter.digitsOnly, // 限制输入为数字
                        ],
                        // keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          hintText: "请输入详细地址",
                          // fillColor: Colors.grey[50], //背景颜色，必须结合filled: true,才有效
                          fillColor:
                              Colors.transparent, //背景颜色，必须结合filled: true,才有效
                          filled: true, //重点，必须设置为true，fillColor才有效
                          isCollapsed:
                              true, //重点，相当于高度包裹的意思，必须设置为true，不然有默认奇妙的最小高度
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 13,
                          ), //内容内边距，影响高度
                          border: _outlineInputBorder, //边框，一般下面的几个边框一起设置
                          focusedBorder: _outlineInputBorder,
                          enabledBorder: _outlineInputBorder,
                          disabledBorder: _outlineInputBorder,
                          focusedErrorBorder: _outlineInputBorder,
                          errorBorder: _outlineInputBorder,
                        ),
                        onChanged: (value) {
                          addr(value);
                        },
                      ),
                    ),
                    Obx(() {
                      return Padding(
                        padding: EdgeInsets.only(
                          right: DSCommonStyles.spacingXs,
                        ),
                        child: Text(
                          "${addr.value.length}/100",
                        ),
                      );
                    }),
                  ],
                ),
              ),
              const SizedBox(
                height: 8,
              ),
              GestureDetector(
                onTap: submit,
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Container(
                          height: 40,
                          alignment: Alignment.center,
                          color: Colors.transparent,
                          child: Text(
                            "取消",
                            style: TextStyle(
                              color: DSColors.black,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Container(
                      width: 1,
                      height: 30,
                      color: DSColors.red,
                    ),
                    Expanded(
                      child: DSTouchable(
                        onPress: () {
                          _editController.addAddr = _inputController.text;
                          Navigator.pop(context);
                        },
                        child: Container(
                          height: 40,
                          alignment: Alignment.center,
                          color: Colors.transparent,
                          child: Text(
                            "确定",
                            style: TextStyle(
                              color: DSColors.primaryColor,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).requestFocus(FocusNode());
      },
      // onVerticalDragStart: (details) {
      //   FocusScope.of(context).requestFocus(FocusNode());
      // },
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Container(
            color: Colors.transparent,
            // color: Colors.orange,
            alignment: Alignment.center,
            child: Padding(
              padding: const EdgeInsets.only(
                left: 34,
                right: 34,
                // top: kToolbarHeight + MediaQuery.of(context).padding.top,
              ),
              child: SingleChildScrollView(
                child: windowView(),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// 提交数据
  void submit() {}

  @override
  void dispose() {
    super.dispose();
  }
}
