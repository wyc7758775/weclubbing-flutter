import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/bank_card_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/bank_card_controller.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/field/field.dart';

/// 编辑银行卡
@GetXRouteGetPage(name: UserPageKeys.editBankCard, binding: BankCardBinding)
class BankCardEdit extends StatefulWidget {
  ///
  const BankCardEdit({Key? key}) : super(key: key);

  @override
  _BankCardEditState createState() => _BankCardEditState();
}

class _BankCardEditState extends State<BankCardEdit> {
  /// 卡ID
  String? cardId;

  /// 控制器
  BankCardController controller = Get.find<BankCardController>();

  /// 卡号
  final cardNo = TextEditingController();

  /// 身份证号
  final id = TextEditingController();

  /// 姓名
  final name = TextEditingController();

  /// 预留手机号
  final phone = TextEditingController();

  /// 是否默认银行卡
  final isDefault = false.obs;

  @override
  void initState() {
    super.initState();

    if (Get.arguments != null) {
      cardId = Get.arguments.toString();
      cardNo.text = controller.bankCard.bankCard;
      id.text = controller.bankCard.idCard;
      name.text = controller.bankCard.name;
      phone.text = controller.bankCard.phone;
      isDefault(controller.bankCard.isDefault == 1);
    }
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
        titleLabel: Get.arguments == null ? "添加银行卡" : "编辑银行卡",
        appBarColor: DSColors.white,
        leadingColor: DSColors.black,
        backgroundColor: DSColors.white,
        titleStyle: TextStyle(color: DSColors.black),
        body: Container(
          padding: const EdgeInsets.only(left: 12),
          child: Column(
            children: [
              getRow(
                title: "卡号",
                hint: "请输入银行卡卡号",
                textEditingController: cardNo,
                action: DSTouchable(
                  onPress: cardNoScan,
                  child: Icon(
                    Icons.settings_overscan_sharp,
                    size: 25,
                    color: DSColors.black6,
                  ),
                ),
              ),
              getRow(
                title: "身份证号",
                hint: "请输入身份证号",
                textEditingController: id,
                action: DSTouchable(
                  onPress: idScan,
                  child: Icon(
                    Icons.settings_overscan_sharp,
                    size: 25,
                    color: DSColors.black6,
                  ),
                ),
              ),
              getRow(
                title: "持卡人",
                hint: "请输入持卡人姓名",
                textEditingController: name,
              ),
              getRow(
                color: DSColors.red,
                title: "银行卡预留的手机号",
                hint: "请输入银行卡预留的手机号",
                textEditingController: phone,
              ),
              Container(
                padding: const EdgeInsets.only(right: 12),
                height: 40,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    DSText(
                      data: "设置默认银行卡",
                      style: TextStyle(fontSize: 14, color: DSColors.black3),
                    ),
                    Obx(() {
                      return Switch(
                          activeColor: DSColors.primaryColor,
                          value: isDefault.value,
                          onChanged: (value) {
                            isDefault(value);
                          });
                    })
                  ],
                ),
              ),
              const SizedBox(
                height: 40,
              ),
              DSTouchable(
                  onPress: action,
                  child: Container(
                    height: 40,
                    margin: const EdgeInsets.only(right: 12),
                    color: DSColors.primaryColor,
                    child: Center(
                      child: DSText(
                        data: "同意协议并绑定",
                        style: TextStyle(color: DSColors.white),
                      ),
                    ),
                  ))
            ],
          ),
        ));
  }

  /// 内容行
  Widget getRow(
      {required String title,
      required String hint,
      required TextEditingController textEditingController,
      Widget? action,
      Color? color}) {
    return Container(
      height: 40,
      padding: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: DSColors.color_EE))),
      child: Row(
        children: [
          DSText(
            data: title,
            style: TextStyle(fontSize: 14, color: color ?? DSColors.black3),
          ),
          const SizedBox(
            width: 12,
          ),
          Expanded(
            child: TextField(
              textAlign: TextAlign.right,
              controller: textEditingController,
              decoration: InputDecoration(
                  isDense: true,
                  border: InputBorder.none,
                  hintText: hint,
                  hintStyle: const TextStyle(fontSize: 14),
                  contentPadding: EdgeInsets.zero),
            ),
          ),
          if (action != null)
            const SizedBox(
              width: 12,
            ),
          if (action != null) action
        ],
      ),
    );
  }

  /// 银行卡扫描
  void cardNoScan() {}

  /// 身份证扫描
  void idScan() {}

  /// 操作
  void action() {
    if (cardNo.text.isEmpty ||
        id.text.isEmpty ||
        name.text.isEmpty ||
        phone.text.isEmpty) {
      DSToast.show(text: "请输入正确的信息");
      return;
    }
    if (cardId == null) {
      controller.editBankCard(
        cardNo: cardNo.text,
        idNo: id.text,
        phone: phone.text,
        name: name.text,
        cardId: cardId,
        isDefault: isDefault.value,
      );
    } else {
      controller.editBankCard(
        cardNo: cardNo.text,
        idNo: id.text,
        phone: phone.text,
        name: name.text,
        cardId: cardId,
        isDefault: isDefault.value,
      );
      // showPassWord();
    }
  }

  /// 弹出密码输入
  void showPassWord() {
    final res = DSTouchable(
      onPress: () {
        Navigator.pop(context);
      },
      child: SizedBox(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: Column(
          children: [
            Container(
              height: 260,
              margin: EdgeInsets.only(
                  left: 24,
                  right: 24,
                  top: kToolbarHeight + MediaQuery.of(context).padding.top),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                  borderRadius: const BorderRadius.all(Radius.circular(12)),
                  color: DSColors.white),
              child: Column(
                children: [
                  Row(
                    children: [
                      DSTouchable(
                          onPress: () {
                            Navigator.pop(context);
                          },
                          child: Icon(
                            Icons.close,
                            size: 20,
                            color: DSColors.black3,
                          )),
                      const SizedBox(width: 8),
                      DSText(
                        data: "输入支付密码",
                        style: TextStyle(fontSize: 12, color: DSColors.black3),
                      ),
                      const SizedBox(width: 20, height: 20),
                    ],
                  ),
                  const SizedBox(
                    height: 25,
                  ),
                  DSText(
                    data: "绑定银行卡",
                    style: TextStyle(fontSize: 16, color: DSColors.black),
                  ),
                  const SizedBox(
                    height: 25,
                  ),
                  DSText(
                    data: "请输入支付密码验证身份",
                    style: TextStyle(fontSize: 12, color: DSColors.black),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  DSField.password(
                    maxLength: 6,
                    change: (value) {
                      confirmPassword(value);
                    },
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  DSTouchable(
                    onPress: forgetPassword,
                    child: DSText(
                      data: "忘记密码",
                      style: TextStyle(fontSize: 10, color: DSColors.black9),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );

    showMaterialModalBottomSheet<dynamic>(
        context: context,
        backgroundColor: DSColors.black.withOpacity(0.3),
        builder: (BuildContext context) {
          return res;
        });
  }

  /// 验证密码
  void confirmPassword(String password) {}

  /// 忘记密码
  void forgetPassword() {
    Get.toNamed<dynamic>(UserPageKeys.resetPaymentPassword);
  }
}
