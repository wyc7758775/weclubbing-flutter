import 'package:flutter/material.dart';
import 'package:military_training/commons/styles/colors.dart';
import 'package:military_training/commons/styles/my_icon.dart';
import 'package:military_training/routes/user/controllers/user_controller.dart';
import 'package:military_training/routes/user/pages/register.dart';
import 'package:military_training/widgets/layout.dart';
import 'package:military_training/widgets/main_button.dart';
import 'package:military_training/widgets/navigator_ex.dart';
import 'package:military_training/widgets/page_widget.dart';
import 'package:get/get.dart';

///
class Login extends StatefulWidget {
  ///
  const Login({Key? key, this.isMain = false}) : super(key: key);

  /// 是否启动跳转
  final bool isMain;

  @override
  _LoginState createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final showPsd = false.obs;
  final isCheck = false.obs;
  final index = 0.obs;
  final count = 99.obs;

  /// 0：账号密码登陆，1：手机号验证码登陆
  final account = TextEditingController();
  final phone = TextEditingController();
  final password = TextEditingController();
  final code = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return PageWidget(
        showLeading: false,
        backgroundColor: DSColors.white,
        titleLabel: "登录",
        action: [
          if (!widget.isMain)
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
                IndexedStack(
                  index: index.value,
                  children: [
                    getAccountTab(),
                    getPhoneTab(),
                  ],
                ),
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
                  title: "登录",
                  onTap: accountLogin,
                )
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InkWell(
                  onTap: changeTab,
                  child: Obx(() {
                    return Text(
                      index.value == 0 ? "短信验证码登陆" : "账号密码登陆",
                      style: TextStyle(
                        color: DSColors.subTitle,
                        fontSize: 15,
                      ),
                    );
                  }),
                ),
                InkWell(
                  onTap: toRegister,
                  child: Text(
                    "快速注册",
                    style: TextStyle(
                      color: DSColors.subTitle,
                      fontSize: 15,
                    ),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  /// 账户登陆
  Widget getAccountTab() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            border:
                Border(bottom: BorderSide(width: 0.5, color: DSColors.divider)),
          ),
          child: Row(
            children: [Expanded(child: getTextField(account, "请输入账号"))],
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
              Expanded(child: getTextField(account, "请输入密码")),
              const SizedBox(width: 12),
              IconButton(
                  onPressed: changeEyes,
                  icon: Icon(
                    showPsd.value
                        ? MyIcon.icon_eyes_shut_outline
                        : MyIcon.icon_eyes_outline,
                    size: 15,
                  )),
              const SizedBox(width: 18),
              InkWell(
                onTap: forgetPsw,
                child: Text(
                  "忘记密码",
                  style: TextStyle(fontSize: 15, color: DSColors.describe),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// 手机号登陆
  Widget getPhoneTab() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            border:
                Border(bottom: BorderSide(width: 0.5, color: DSColors.divider)),
          ),
          child: Row(
            children: [Expanded(child: getTextField(phone, "请输入手机号"))],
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
              Expanded(child: getTextField(account, "请输入验证码")),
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
                        count.value == 99 ? "发送验证码" : "${count.value}s后重试",
                        style:
                            TextStyle(fontSize: 15, color: DSColors.describe),
                      ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// 切换手机号登录
  void changeTab() {
    index(index.value == 0 ? 1 : 0);
  }

  /// 发送验证码
  void sendCode() {
    if (count.value == 0 || count.value == 99) {
      count(59);
      countDown();
    }
  }

  void countDown() {
    Future.delayed(const Duration(seconds: 1), () {
      if (count.value > 0) {
        count(count.value -= 1);
        countDown();
      }
    });
  }

  /// 账户登陆
  void accountLogin() {
    UserController.instance.loginAccount();
    Navigator.pop(context);
  }

  /// 密码登陆
  void passwordLogin() {}

  /// 去注册
  void toRegister() {
    const Navigator().pushRoute<dynamic>(context, const Register());
  }

  /// 协议
  void toAgreement() {}

  /// 是否阅读
  void changeCheck() {
    isCheck(!isCheck.value);
  }

  /// 是否显示密码
  void changeEyes() {
    showPsd(!showPsd.value);
  }

  /// 忘记密码
  void forgetPsw() {}

  /// 文本框
  Widget getTextField(TextEditingController controller, String hint) {
    return TextField(
      controller: controller,
      style: TextStyle(fontSize: 18, color: DSColors.title),
      decoration: InputDecoration(
        hintText: hint,
        border: InputBorder.none,
        hintStyle: TextStyle(fontSize: 18, color: DSColors.describe),
      ),
    );
  }
}
