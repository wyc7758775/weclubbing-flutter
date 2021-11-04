import 'dart:async';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/regular.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/controllers/pay_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/sms_popup_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 支付密码弹窗
class SmsPopup {
  ///
  static void show({
    required SmsPopupModel data,
    required Function(bool value) result,
    Function()? getSmsTap,
  }) {
    final BuildContext context = Get.context!;
    Get.put(PayController()).inputController.text = "";
    final res = SmsPopupPage(
      data: data,
      callBack: result,
      getSmsTap: getSmsTap,
    );
    showMaterialModalBottomSheet<dynamic>(
        context: context,
        enableDrag: false,
        backgroundColor: DSColors.black.withOpacity(0.3),
        builder: (BuildContext context) {
          return res;
        });
  }
}

/// 短信验证弹窗
class SmsPopupPage extends StatefulWidget {
  /// 构造函数
  SmsPopupPage({
    required this.callBack,
    required this.data,
    this.getSmsTap,
    Key? key,
  }) : super(key: key);

  /// 界面展示数据
  SmsPopupModel data;

  /// 验证回调
  final Function(bool value) callBack;

  /// 验证回调
  final Function()? getSmsTap;

  @override
  _SmsPopupPageState createState() => _SmsPopupPageState();
}

class _SmsPopupPageState extends State<SmsPopupPage> {
  /// 控制器
  final _payController = Get.put(PayController());

  ///
  Timer? _timer;

  /// 倒计时
  int _countdownTime = 0;

  /// 错误信息
  String errorStr = "";

  /// 是否已经风控(达到请求上限)
  bool isWindControl = false;

  @override
  void initState() {
    super.initState();
    startCountdownTimer();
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

  void startCountdownTimer() {
    const oneSec = Duration(seconds: 1);

    _countdownTime = 60;

    _timer = Timer.periodic(oneSec, (value) {
      setState(() {
        if (_countdownTime < 1) {
          _timer!.cancel();
        } else {
          _countdownTime = _countdownTime - 1;
        }
      });
    });

    setState(() {});
  }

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
                "输入支付短信验证码",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Padding(
                padding: EdgeInsets.only(
                  top: DSCommonStyles.spacingMd,
                ),
                child: Column(
                  children: [
                    Text(
                      "支付金额",
                      style: TextStyle(
                        color: DSColors.black3,
                      ),
                    ),
                    const SizedBox(
                      height: 7,
                    ),
                    Text(
                      "¥ ${Util.getPriceInFen2yuan(widget.data.amount)}",
                      maxLines: 2,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: DSCommonStyles.spacingSm,
              ),
              SizedBox(
                height: 48,
                // color: Colors.redAccent,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "支付卡号",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(
                      width: 8,
                    ),
                    Flexible(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          DSImage.asset(
                            widget.data.icon ??
                                'assets/images/wallet/bankCard/icon/default.png',
                            width: 18,
                            height: 18,
                          ),
                          const SizedBox(
                            width: 5,
                          ),
                          Flexible(
                            child: Text(
                              widget.data.bankName,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 8,
              ),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _payController.inputController, //控制器
                      // style: TextStyle(
                      //   fontSize: 14,
                      //   color: Colors.black87,
                      // ), //文字大小、颜色
                      maxLines: 1, //最多多少行
                      minLines: 1, //最少多少行
                      inputFormatters: <TextInputFormatter>[
                        LengthLimitingTextInputFormatter(6),
                        FilteringTextInputFormatter.digitsOnly, // 限制输入为数字
                      ],
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        hintText: "请输入短信验证码",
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
                      onChanged: (value) {},
                    ),
                  ),
                  const SizedBox(
                    width: 8,
                  ),
                  if (_countdownTime < 1)
                    GestureDetector(
                      onTap: () async {
                        if (isWindControl) {
                          DSToast.show(text: "今日请求短信次数已达上限,请次日再试");
                          return;
                        }

                        if (widget.getSmsTap != null) {
                          widget.getSmsTap!();
                        }

                        /// 将错误信息设为空
                        errorStr = "";

                        startCountdownTimer();
                      },
                      child: Container(
                        height: 48,
                        // color: Colors.orange,
                        alignment: Alignment.center,
                        child: Text(
                          "重新获取",
                          style: TextStyle(
                            color: DSColors.primaryColor,
                          ),
                        ),
                      ),
                    ),
                  if (_countdownTime != 0)
                    GestureDetector(
                      onTap: () async {
                        var clipboardData = await Clipboard.getData(
                            Clipboard.kTextPlain); //获取粘贴板中的文本
                        if (clipboardData != null) {
                          if ((clipboardData.text ?? "").isEmpty) {
                            return;
                          }

                          if (!Regular.isNum(clipboardData.text ?? "")) {
                            DSToast.show(text: "验证码不为6位数字");
                            return;
                          }

                          if ((clipboardData.text ?? "").length != 6) {
                            DSToast.show(text: "验证码不为6位数");
                            return;
                          }
                          // _payController.inputController.text = "";

                          _payController.inputController.text =
                              clipboardData.text!;
                        }
                      },
                      child: Container(
                        height: 48,
                        // color: Colors.red,
                        alignment: Alignment.center,
                        child: Text(
                          "粘贴验证码",
                          style: TextStyle(
                            color: DSColors.primaryColor,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Row(
                  children: [
                    Text(
                      _countdownTime == 0
                          ? "点击上方按钮获取验证码"
                          : "(${_countdownTime}s)后可重新发送",
                      style: TextStyle(
                        color: DSColors.black6,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Row(
                  children: [
                    Flexible(
                      child: Text(
                        errorStr.isEmpty ? "短信验证码已发送" : errorStr,
                        style: TextStyle(
                          color: errorStr.isEmpty
                              ? DSColors.black6
                              : DSColors.color_FF3B30,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: submit,
                child: Container(
                  height: 40,
                  margin: const EdgeInsets.only(
                    left: 8,
                    top: 12,
                    right: 8,
                  ),
                  decoration: BoxDecoration(
                    color: DSColors.primaryColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    "提交支付",
                    style: TextStyle(
                      color: DSColors.white,
                    ),
                  ),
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
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    windowView(),
                    DSTouchable(
                      onPress: () {
                        _payController.inputController.text = "";
                        _payController.isRedundant = 0;
                        widget.callBack(false);

                        if (_timer != null) {
                          _timer!.cancel();
                        }
                        Navigator.pop(context);
                      },
                      child: Container(
                        width: 43,
                        height: 43,
                        // color: Colors.blue,
                        child: Icon(
                          Icons.close,
                          // size: 20,
                          color: DSColors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// 提交数据
  void submit() {
    if (isWindControl) {
      DSToast.show(text: "今日请求短信次数已达上限,请次日再试");
      return;
    }

    if (_payController.inputController.value.text.length != 6) {
      DSToast.show(text: "请输入正确的验证码");
      return;
    }

    if (!Regular.isSixNum(_payController.inputController.value.text)) {
      DSToast.show(text: "请输入6位数字验证码");
      return;
    }

    FocusScope.of(context).requestFocus(FocusNode());

    _payController
        .verifyBankSms(
      orderCode: _payController.smsPopupModelData.orderCode,
      orderType: _payController.smsPopupModelData.orderType,
      payerName: _payController.smsPopupModelData.payerName,
      payerCardNo: _payController.smsPopupModelData.payerCardNo,
      payerBankCardNo: _payController.smsPopupModelData.payerBankCardNo,
      payerMobile: _payController.smsPopupModelData.payerMobile,
      smsCode: _payController.inputController.value.text,
    )
        .then((value) {
      if (value != null) {
        _payController.inputController.text = "";
        if (value.result) {
          if (value.data?.params != null &&
              value.data?.params?.raStatus == "100") {
            widget.callBack(true);
            Navigator.pop(context);
            if (_timer != null) {
              _timer!.cancel();
            }
            return;
          } else if (value.data?.params != null &&
              value.data?.params?.raStatus == "101") {
            if ((value.data?.params?.rbMsg ?? "").contains("报文参数缺失")) {
              errorStr = "验证码输入错误";
              return;
            }
            if ((value.data?.params?.rbMsg ?? "").contains("触发风控")) {
              errorStr = "今日请求短信次数已达上限,请次日再试";
              isWindControl = true;
              return;
            }
          }

          errorStr = value.data?.params?.rbMsg ?? "验证失败";
        } else {
          errorStr = value.message ?? "验证失败";
        }
      }

      _payController.inputController.text = "";
    });
  }

  @override
  void dispose() {
    if (_timer != null) {
      _timer!.cancel();
    }
    super.dispose();
  }
}
