import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/base/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/base/pages/simple_web_view.dart';

/// 协议模型
class ProtocolUrlModel {
  /// 构造
  const ProtocolUrlModel({
    required this.title,
    required this.url,
  });

  /// 标题
  final String title;

  /// 链接
  final String url;
}

/// 扩展
extension ProtocolModelExtension on ProtocolUrlModel {
  /// 跳转
  void gotoSimpleWebView() {
    Get.toNamed<void>(
      BasePageKeys.simpleWebView,
      arguments: SimpleWebViewProps(
        title: title,
        url: url,
      ),
    );
  }
}

/// 协议类
class ProtocolUrls {
  /// 单例
  factory ProtocolUrls() {
    _singleton ??= ProtocolUrls._();
    return _singleton!;
  }

  /// 单例
  static ProtocolUrls? _singleton;

  /// 构造
  ProtocolUrls._();

  /// 用户协议
  static const userProtocol = ProtocolUrlModel(
    title: '用户协议',
    url:
        'https://oss.vicpalm.com/static/weclubbing/protocol-zcrs/user_agreement.html?id=allShow',
  );

  /// 隐私政策
  static const privacyProtocol = ProtocolUrlModel(
    title: '隐私政策',
    url:
        'https://oss.vicpalm.com/static/weclubbing/protocol-zcrs/privacyPolicy.html',
  );

  /// 预充值说明
  static const rechargeRuleProtocol = ProtocolUrlModel(
    title: '预充值说明',
    url:
        'https://oss.vicpalm.com/static/weclubbing/protocol-zcrs/RechargeRule.html',
  );

  /// 关于我们
  static const aboutUsProtocol = ProtocolUrlModel(
    title: '关于我们',
    url:
        'https://oss.vicpalm.com/static/weclubbing/protocol-zcrs/about_us.html',
  );
}
