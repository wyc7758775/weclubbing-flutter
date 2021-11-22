import 'package:aliyun_oss/aliyun_oss.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/aliyun_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/bank_card_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/bank_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/profit_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/widgets/payment_password_dailog.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/regular.dart';

export 'package:com_weclubbing_vicpalm/routes/user/bindings/bank_card_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';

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

  /// 收益控制器
  final profitController = Get.find<ProfitController>();

  /// 卡号
  final cardNo = TextEditingController();

  /// 对公卡号
  final companyCardNo = TextEditingController();

  /// 身份证号
  final id = TextEditingController();

  /// 姓名
  final name = TextEditingController();

  /// 预留手机号
  final phone = TextEditingController();

  /// 对公预留手机号
  final companyPhone = TextEditingController();

  /// 公司名称
  final merchantName = TextEditingController();

  /// 联行号
  final businessCode = TextEditingController();

  /// 银行名称
  final bankName = TextEditingController();

  /// 是否默认银行卡
  final isDefault = false.obs;

  /// 是否默认对公银行卡
  final isDefaultCompany = false.obs;

  /// tabIndex
  final tabIndex = 0.obs;

  bool isPersonal = true;

  @override
  void initState() {
    super.initState();

    if (Get.arguments != null) {
      cardId = Get.arguments.toString();
      if (controller.bankCard.isCompanyAccount == 0) {
        cardNo.text = controller.bankCard.bankCard ?? "";
        id.text = controller.bankCard.idCard ?? "";
        name.text = controller.bankCard.name ?? "";
        phone.text = controller.bankCard.phone ?? "";
        isDefault(controller.bankCard.isDefault == 1);
        isPersonal = true;
      } else {
        bankName.text = controller.bankCard.bankName ?? "";
        companyCardNo.text = controller.bankCard.bankCard ?? "";
        merchantName.text = controller.bankCard.name ?? "";
        companyPhone.text = controller.bankCard.phone ?? "";
        businessCode.text = controller.bankCard.bankCode ?? "";
        isDefaultCompany(controller.bankCard.isDefault == 1);
        isPersonal = false;
      }
    } else {
      isPersonal = tabIndex.value == 0;
    }
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
        titleLabel: Get.arguments == null ? "添加银行卡" : "编辑银行卡",
        backgroundColor: DSColors.color_F8,
        body: SingleChildScrollView(
          child: Column(
            children: [
              if (cardId == null) getTab(),
              if (controller.userInfo.merchantCode == null)

                /// 不是企业
                getPersonal()
              else if (controller.bankCard.id != null)
                controller.bankCard.isCompanyAccount == 1
                    ? getMerchant()
                    : getPersonal()
              else
                Obx(() {
                  if (tabIndex.value == 0) {
                    return getPersonal();
                  } else {
                    return getMerchant();
                  }
                }),
              const SizedBox(height: 24),
              DSTouchable(
                  onPress: action,
                  child: Container(
                    height: 44,
                    margin: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: DSColors.primaryColor,
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: Center(
                      child: Text(
                        "确定",
                        style: TextStyle(color: DSColors.white, fontSize: 15),
                      ),
                    ),
                  ))
            ],
          ),
        ));
  }

  /// 个人
  Widget getPersonal() {
    isPersonal = true;
    return Column(
      children: [
        Container(
          color: DSColors.white,
          child: Column(
            children: [
              getRow(
                title: "银行卡号",
                hint: "请输入银行卡卡号",
                textEditingController: cardNo,
                action: DSTouchable(
                  onPress: cardNoScan,
                  child: Image.asset(
                    "assets/images/icon_scan@3x.png",
                    width: 25,
                  ),
                ),
                isNum: true,
              ),
              getRow(
                title: "身份证号",
                hint: "请输入身份证号",
                textEditingController: id,
                action: DSTouchable(
                  onPress: idScan,
                  child: Image.asset(
                    "assets/images/icon_scan@3x.png",
                    width: 25,
                  ),
                ),
                isNum: true,
              ),
              getRow(
                title: "持卡人",
                hint: "请输入持卡人姓名",
                textEditingController: name,
                inputType: TextInputType.text,
              ),
              getRow(
                color: DSColors.red,
                title: "手机号码",
                hint: "请输入银行卡预留的手机号",
                textEditingController: phone,
                isNum: true,
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          margin: const EdgeInsets.only(top: 21),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "设置默认银行卡",
                style: TextStyle(fontSize: 15, color: DSColors.black3),
              ),
              Obx(() {
                return CupertinoSwitch(
                    activeColor: DSColors.primaryColor,
                    value: isDefault.value,
                    onChanged: (value) {
                      isDefault(value);
                    });
              })
            ],
          ),
        ),
      ],
    );
  }

  /// 对公
  Widget getMerchant() {
    isPersonal = false;
    return Column(
      children: [
        Container(
          color: DSColors.white,
          child: Column(
            children: [
              getRow(
                title: "银行卡号",
                hint: "请输入银行卡卡号",
                textEditingController: companyCardNo,
                action: DSTouchable(
                  onPress: cardNoScan,
                  child: Image.asset(
                    "assets/images/icon_scan@3x.png",
                    width: 25,
                  ),
                ),
                isNum: true,
              ),
              getRow(
                title: "公司名称",
                hint: "请输入公司名称",
                textEditingController: merchantName,
                inputType: TextInputType.text,
              ),
              getRow(
                title: "联行号",
                hint: "请输入联行号",
                textEditingController: businessCode,
                isNum: true,
              ),
              getRow(
                title: "银行名称",
                hint: "请输入银行名称",
                textEditingController: bankName,
                inputType: TextInputType.text,
              ),
              getRow(
                color: DSColors.red,
                title: "手机号码",
                hint: "请输入银行卡预留的手机号",
                textEditingController: companyPhone,
                isNum: true,
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          margin: const EdgeInsets.only(top: 21),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "设置默认银行卡",
                style: TextStyle(fontSize: 15, color: DSColors.black3),
              ),
              Obx(() {
                return CupertinoSwitch(
                    activeColor: DSColors.primaryColor,
                    value: isDefaultCompany.value,
                    onChanged: (value) {
                      isDefaultCompany(value);
                    });
              })
            ],
          ),
        ),
      ],
    );
  }

  Widget getTab() {
    final titles = ["个人账户", "对公账户"];
    return Container(
      color: DSColors.white,
      padding: const EdgeInsets.symmetric(vertical: 10),
      margin: const EdgeInsets.only(bottom: 10),
      child: IntrinsicHeight(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: titles.asMap().keys.map((index) {
            return Obx(() {
              return DSTouchable(
                onPress: () {
                  cardNo.text = "";
                  companyCardNo.text = "";
                  id.text = "";
                  phone.text = "";
                  companyPhone.text = "";
                  name.text = "";
                  businessCode.text = "";
                  merchantName.text = "";
                  bankName.text = "";
                  isDefault(false);
                  isDefaultCompany(false);

                  tabIndex(index);
                  isPersonal = index == 0;
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      titles[index],
                      style: TextStyle(
                          color: tabIndex.value == index
                              ? DSColors.primaryColor
                              : DSColors.black3,
                          fontSize: 15),
                    ),
                    const SizedBox(height: 4),
                    if (index == tabIndex.value)
                      Container(
                        height: 3,
                        width: 20,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(3),
                          color: DSColors.primaryColor,
                        ),
                      ),
                  ],
                ),
              );
            });
          }).toList(),
        ),
      ),
    );
  }

  /// 内容行
  Widget getRow(
      {required String title,
      required String hint,
      required TextEditingController textEditingController,
      bool isNum = false,
      Widget? action,
      TextInputType inputType = TextInputType.number,
      Color? color}) {
    return Container(
      height: 48,
      padding: const EdgeInsets.only(right: 12),
      margin: const EdgeInsets.only(left: 12),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: DSColors.borderColor)),
        color: DSColors.white,
      ),
      child: Row(
        children: [
          SizedBox(
            width: 88,
            child: Text(
              title,
              style: TextStyle(fontSize: 15, color: DSColors.black3),
            ),
          ),
          Expanded(
            child: TextField(
              controller: textEditingController,
              keyboardType: inputType,
              inputFormatters: isNum
                  ? <TextInputFormatter>[
                      FilteringTextInputFormatter.digitsOnly, // 限制输入为数字
                    ]
                  : null,
              decoration: InputDecoration(
                  isDense: true,
                  border: InputBorder.none,
                  hintText: hint,
                  hintStyle: TextStyle(fontSize: 15, color: DSColors.black9),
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
  Future<void> cardNoScan() async {
    AliyunController().pickerFile(
        context: context,
        max: 1,
        pickBack: (urls) {
          if (urls.isNotEmpty) {
            controller.getScanBankcard(url: urls[0]).then((value) {
              if (value.containsKey("card_num")) {
                if (isPersonal) {
                  cardNo.text = value["card_num"].toString();
                } else {
                  companyCardNo.text = value["card_num"].toString();
                }
              }
            });
          }
        });
  }

  /// 身份证扫描
  void idScan() {
    AliyunController().pickerFile(
        context: context,
        max: 1,
        pickBack: (urls) {
          if (urls.isNotEmpty) {
            if (urls.isNotEmpty) {
              profitController.getIdMsgByImage(urls[0], 0).then((value) {
                id.text = value?.num ?? "";
              });
            }
            /*
            AliyunController().upload(
                urls[0],
                AliyunListener(
                    onCreate: (String taskId) {},
                    onProgress: (String uploadId, int done, int total) {},
                    onSuccess: (String uploadId, String url, String objectKey) {
                      if (url.isNotEmpty) {
                        profitController.getIdMsgByImage(url, 0).then((value) {
                          id.text = value?.num ?? "";
                        });
                      }
                    },
                    onError: (String uploadId, String error) {}),);

             */
          }
        });
  }

  /// 操作
  void action() {
    if (isPersonal) {
      if (cardNo.text.isEmpty) {
        DSToast.show(text: "请输入银行卡号");
        return;
      } else if (id.text.isEmpty || !Regular.isIdCard(id.text)) {
        DSToast.show(text: "请输入正确的身份证号");
        return;
      } else if (name.text.isEmpty) {
        DSToast.show(text: "请输入持卡人姓名");
        return;
      } else if (phone.text.isEmpty || !Regular.isChinaPhoneLegal(phone.text)) {
        DSToast.show(text: "请输入正确的预留的手机号");
        return;
      }
    } else {
      if (companyCardNo.text.isEmpty) {
        DSToast.show(text: "请输入银行卡号");
        return;
      } else if (merchantName.text.isEmpty) {
        DSToast.show(text: "请输入公司名称");
        return;
      } else if (businessCode.text.isEmpty) {
        DSToast.show(text: "请输入联行号");
        return;
      } else if (bankName.text.isEmpty) {
        DSToast.show(text: "请输入正确的银行名称");
        return;
      } else if (companyPhone.text.isEmpty ||
          !Regular.isChinaPhoneLegal(companyPhone.text)) {
        DSToast.show(text: "请输入正确的预留的手机号");
        return;
      }
    }

    checkPassword();
  }

  /// 判断是否有密码
  void checkPassword() {
    controller.hadPassword().then((value) {
      if (value) {
        showPassword();
      } else {
        /// 跳转去设置
        DSToast.show(text: "请先设置支付密码");
      }
    });
  }

  /// 弹出密码输入
  void showPassword() {
    PaymentPassword.show(
        message: "绑定银行卡",
        result: (value, pin) {
          if (value) {
            submit();
          }
        });
  }

  /// 提交
  Future<void> submit() async {
    bool result = false;
    if (isPersonal) {
      result = await controller.editBankCard(
        cardNo: cardNo.text,
        idNo: id.text,
        phone: phone.text,
        name: name.text,
        cardId: cardId,
        isDefault: isDefault.value,
      );
    } else {
      result = await controller.editMerchantBankCard(
          merchantName: merchantName.text,
          bankCard: cardNo.text,
          phone: phone.text,
          bankCode: businessCode.text,
          bankName: bankName.text,
          id: cardId);
    }
    if (result) {
      Get.until((route) {
        return Get.currentRoute == UserPageKeys.bankCardList;
      });
    }
  }
}
