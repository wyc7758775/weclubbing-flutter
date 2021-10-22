# Template 工程模板指南

### 模块以路由为界限分割，统一结构，通过注解及 [getx](https://github.com/jonataslaw/getx/blob/master/README.zh-cn.md) 完全解耦

# 模块说明

### 路由(Pages)、状态控制器(Controllers)、依赖绑定控制器（Bindings）管理请参考 [getx](https://github.com/jonataslaw/getx/blob/master/README.zh-cn.md)

### 通过注解的形式，将路由、状态、依赖串联，如
```dart
import '../routes/template/constants/page_keys.dart';
import '../routes/template/bindings/bindings.dart';
import '../routes/template/middlewares/middlewares.dart';

export '../routes/template/constants/page_keys.dart';
export '../routes/template/bindings/bindings.dart';
export '../routes/template/middlewares/middlewares.dart';

@GetXRouteGetPage(
  name: TemplatePageKeys.template,
  binding: TemplateBinding,
  middlewares: [
    someMiddleware,
  ],
)
```

### 生成路由
- 必须配置好相关环境变量
- [参考链接1](https://dart.cn/tools/pub/environment-variables)
- [参考链接1](https://dart.cn/tools/pub/cmd/pub-get#the-system-package-cache)
```shell
x@x vicpalm % sh bin/build-get-x-routes.sh
```
或者
```shell
x@x vicpalm % pub global activate -s path ../deps/get_x_route/builder
x@x vicpalm % get_x_route -o commons/get_x_routes -r commons/get_x_routes
```

# 结构

```shell
.
├── README.md # 说明
├── bindings # 绑定类目录
│   └── bindings.dart # 绑定类
│   └── (...).dart # 其它绑定类
├── commons # 工具类目录
│   └── commons.dart # 工具类
│   └── (...).dart # 其它工具类
├── constants # 静态变量目录
│   └── api_keys.dart # 服务器接口相关静态变量
│   └── page_keys.dart # 路由页面相关静态变量
│   └── cache_keys.dart # 缓存相关静态变量
│   └── (...).dart # 其它静态变量
├── controllers # 控制器目录
│   └── controller.dart # 控制器
│   └── (...).dart # 其它控制器
├── l10n # 国际化
│   ├── intl_en_US.dart # 国际化英语
│   └── intl_zh_CN.dart # 国际化简体中文
│   └── (...).dart # 其它国际化语言
├── middlewares # 路由中间件目录
│   ├── middlewares.dart # 路由中间件
│   └── (...).dart # 其它路由中间件
├── models # 模型目录
│   ├── model.dart # 模型
│   └── (...).dart # 其它模型
├── pages # 路由页面目录
│   ├── template_page.dart # 路由页面
│   └── (...).dart # 其它路由页面
├── services # 服务器接口目录
│   ├── service.dart # 服务器接口
│   └── (...).dart # 其它服务器接口
└── widgets # API接口
│   ├── widget.dart # 组件
    └── (...).dart # 其它组件
```

# 参考

1、路由，mvvm状态管理，依赖管理等，参考[getx](https://github.com/jonataslaw/getx/blob/master/README.zh-cn.md)