import 'package:flutter/material.dart';
import 'package:military_training/commons/styles/colors.dart';
import 'package:military_training/widgets/layout.dart';
import 'package:military_training/widgets/main_button.dart';
import 'package:military_training/widgets/page_widget.dart';
import 'package:get/get.dart';

///
class Register extends StatefulWidget {
  ///
  const Register({Key? key}) : super(key: key);

  @override
  _RegisterState createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  final isCheck = false.obs;
  final count = 99.obs;

  /// 0：账号密码登陆，1：手机号验证码登陆
  final phone = TextEditingController();
  final password = TextEditingController();
  final code = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return PageWidget(
        showLeading: false,
        backgroundColor: DSColors.white,
        titleLabel: "注册",
        action: [
          InkWell(
            onTap: () {
              Navigator.pop(context);
            },
            child: Icon(
              Icons.clear,
              size: 25,
              color: DSColors.title,
            ),
          ),
        ],
        body: getContent());
  }

  Widget getContent() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Layout.column().marginSymmetric(horizontal: 28).children([
            const SizedBox(height: 40),
            Text(
              "你好，\n欢迎使用一代精兵",
              style: TextStyle(
                  color: DSColors.title,
                  fontSize: 24,
                  fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 62),
            Obx(() {
              return Layout.column().children([
                getInput(),
                const SizedBox(height: 16.5),
                Row(
                  children: [
                    InkWell(
                      onTap: changeCheck,
                      child: isCheck.value
                          ? Icon(
                              Icons.check_circle,
                              color: DSColors.primaryColor,
                              size: 16,
                            )
                          : Icon(
                              Icons.radio_button_unchecked,
                              color: DSColors.describe,
                              size: 16,
                            ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      "已阅读并同意",
                      style: TextStyle(color: DSColors.title, fontSize: 13),
                    ),
                    InkWell(
                      onTap: toAgreement,
                      child: Text(
                        "《一代精兵xx协议》",
                        style: TextStyle(
                            color: DSColors.primaryColor, fontSize: 14),
                      ),
                    ),
                    Text(
                      "。",
                      style: TextStyle(color: DSColors.title, fontSize: 13),
                    ),
                  ],
                )
              ]).build();
            }),
          ]).build(),
          Container(
            margin:
                const EdgeInsets.only(left: 12, right: 12, bottom: 18, top: 34),
            child: Column(
              children: [
                MainButton(
                  title: "注册",
                  onTap: register,
                )
              ],
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              InkWell(
                onTap: toLogin,
                child: Text(
                  "快速登录",
                  style: TextStyle(
                    color: DSColors.subTitle,
                    fontSize: 15,
                  ),
                ),
              )
            ],
          )
        ],
      ),
    );
  }

  /// 手机号登陆
  Widget getInput() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            border:
                Border(bottom: BorderSide(width: 0.5, color: DSColors.divider)),
          ),
          child: Row(
            children: [
              Expanded(
                  child: getTextField(phone, "请输入手机号",
                      keyboardType: TextInputType.number))
            ],
          ),
        ),
        const SizedBox(height: 24.5),
        Container(
          decoration: BoxDecoration(
              border: Border(
                  bottom: BorderSide(color: DSColors.divider, width: 0.5))),
          child: Row(
            children: [
              Expanded(
                  child: getTextField(code, "请输入验证码",
                      keyboardType: TextInputType.number)),
              const SizedBox(width: 12),
              InkWell(
                onTap: sendCode,
                child: count.value == 0
                    ? Text(
                        "重新获取验证码",
                        style: TextStyle(
                            fontSize: 15, color: DSColors.primaryColor),
                      )
                    : Text(
                        count.value == 99 ? "获取验证码" : "${count.value}s后重试",
                        style:
                            TextStyle(fontSize: 15, color: DSColors.subTitle),
                      ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24.5),
        Container(
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
              border: Border(
                  bottom: BorderSide(color: DSColors.divider, width: 0.5))),
          child: Row(
            children: [
              Expanded(
                  child: getTextField(password, "请输入密码",
                      isPassword: true, keyboardType: TextInputType.number)),
            ],
          ),
        ),
      ],
    );
  }

  /// 发送验证码
  void sendCode() {
    if (count.value == 0 || count.value == 99) {
      count(59);
      countDown();
    }
  }

  /// 倒计时
  void countDown() {
    Future.delayed(const Duration(seconds: 1), () {
      if (count.value > 0) {
        count(count.value -= 1);
        countDown();
      }
    });
  }

  /// 去注册
  void toLogin() {
    Navigator.pop(context);
  }

  /// 注册
  void register() {}

  /// 协议
  void toAgreement() {}

  /// 是否阅读
  void changeCheck() {
    isCheck(!isCheck.value);
  }

  /// 文本框
  Widget getTextField(
    TextEditingController controller,
    String hint, {
    bool isPassword = false,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextField(
      controller: controller,
      obscureText: isPassword,
      keyboardType: keyboardType,
      style: TextStyle(fontSize: 18, color: DSColors.title),
      decoration: InputDecoration(
        hintText: hint,
        border: InputBorder.none,
        hintStyle: TextStyle(fontSize: 18, color: DSColors.describe),
      ),
    );
  }
}
