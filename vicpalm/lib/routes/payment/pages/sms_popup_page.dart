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
  }) {
    final BuildContext context = Get.context!;
    Get.put(PayController()).inputController.text = "";
    final res = SmsPopupPage(
      data: data,
      callBack: result,
    );
    showMaterialModalBottomSheet<dynamic>(
        context: context,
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
    Key? key,
  }) : super(key: key);

  /// 界面展示数据
  SmsPopupModel data;

  /// 验证回调
  final Function(bool value) callBack;

  @override
  _SmsPopupPageState createState() => _SmsPopupPageState();
}

class _SmsPopupPageState extends State<SmsPopupPage> {
  /// 控制器
  final _payController = Get.put(PayController());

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
      color: Colors.grey,
    ),
  );

  /// 窗口
  Widget windowView() {
    return Column(
      children: [
        Container(
          width: MediaQuery.of(context).size.width,
          // height: 300,
          padding: EdgeInsets.symmetric(
            horizontal: DSCommonStyles.spacingSm,
            // vertical: DSCommonStyles.spacingSm,
          ),
          decoration: BoxDecoration(
            color: DSColors.white,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.all(DSCommonStyles.spacingSm),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Icon(
                      Icons.close,
                      size: 20,
                      color: Colors.transparent,
                    ),
                    const Text(
                      "输入支付短信验证码",
                      style: TextStyle(
                        // color: DSColors.white,
                        fontSize: 16,
                      ),
                    ),
                    DSTouchable(
                        onPress: () {
                          _payController.inputController.text = "";
                          Navigator.pop(context);
                        },
                        child: Icon(
                          Icons.close,
                          // size: 20,
                          color: DSColors.black3,
                        )),
                  ],
                ),
              ),
              lineView(),
              Padding(
                padding:
                    EdgeInsets.symmetric(vertical: DSCommonStyles.spacingSm),
                child: Column(
                  children: [
                    const Text(
                      "支付金额",
                      style: TextStyle(
                        color: Colors.grey,
                      ),
                    ),
                    Text(
                      "¥ ${Util.getPriceInFen2yuan(widget.data.amount)}",
                      maxLines: 1,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              lineView(),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "支付卡号",
                      style: TextStyle(
                          // fontSize: 12,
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
              Row(
                children: const [
                  Text(
                    "支付短信验证已发送",
                    style: TextStyle(
                      fontSize: 10,
                    ),
                  ),
                ],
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
                        hintText: "短信验证码",
                        fillColor: Colors.grey[50], //背景颜色，必须结合filled: true,才有效
                        filled: true, //重点，必须设置为true，fillColor才有效
                        isCollapsed:
                            true, //重点，相当于高度包裹的意思，必须设置为true，不然有默认奇妙的最小高度
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 8,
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
                  const SizedBox(
                    width: 8,
                  ),
                  GestureDetector(
                    onTap: () async {
                      var clipboardData = await Clipboard.getData(
                          Clipboard.kTextPlain); //获取粘贴板中的文本
                      if (clipboardData != null) {
                        print(clipboardData); //打印内容
                      }
                    },
                    child: Text(
                      "粘贴验证码",
                      style: TextStyle(
                        color: DSColors.blue,
                      ),
                    ),
                  ),
                ],
              ),
              GestureDetector(
                onTap: submit,
                child: Container(
                  height: 36,
                  margin: EdgeInsets.only(
                    top: 8,
                    bottom: DSCommonStyles.spacingMd,
                  ),
                  decoration: BoxDecoration(
                    color: DSColors.primaryColor,
                    borderRadius: BorderRadius.circular(8),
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
      child: Container(
        color: Colors.transparent,
        child: Padding(
          padding: EdgeInsets.only(
            left: DSCommonStyles.spcingLg,
            right: DSCommonStyles.spcingLg,
            top: kToolbarHeight + MediaQuery.of(context).padding.top,
          ),
          child: windowView(),
        ),
      ),
    );
  }

  /// 提交数据
  void submit() {
    if (_payController.inputController.value.text.length != 6) {
      DSToast.show(text: "请输入正确的验证码");
      return;
    }

    if (!Regular.isSixNum(_payController.inputController.value.text)) {
      DSToast.show(text: "请输入6位数字验证码");
      return;
    }

    FocusScope.of(context).requestFocus(FocusNode());

    Navigator.pop(context);

    _payController
        .verifyBankSms(
      orderCode: widget.data.orderCode,
      orderType: widget.data.orderType,
      payerName: widget.data.payerName,
      payerCardNo: widget.data.payerCardNo,
      payerBankCardNo: widget.data.payerBankCardNo,
      payerMobile: widget.data.payerMobile,
      smsCode: _payController.inputController.value.text,
    )
        .then((value) {
      if (value != null) {
        if (value.params != null && value.params!.raStatus == "100") {
          widget.callBack(true);
          return;
        }

        DSToast.show(text: value.params?.rbMsg ?? "支付失败");

        widget.callBack(false);
      }
      _payController.inputController.text = "";
    });
  }
}
