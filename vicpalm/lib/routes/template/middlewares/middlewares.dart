import 'package:flutter/material.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

/// 路由中间件
class TemplateMiddleware extends GetMiddleware {
  /// 构造
  TemplateMiddleware() : super(priority: -1);

  @override
  RouteSettings? redirect(String? route) {}
}
