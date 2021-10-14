# 相关模块 template 模板

### 模块以路由为界限分割，统一结构，通过注解及 [getx](https://github.com/jonataslaw/getx/blob/master/README.zh-cn.md) 完全解耦

# 模块说明

### 路由(Pages)、状态(Controllers)、依赖（Bindings）管理请参考 [getx](https://github.com/jonataslaw/getx/blob/master/README.zh-cn.md)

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
```shell
x@x vicpalm % sh bin/build-get-x-routes.sh
or
x@x vicpalm % pub global activate -s path ../deps/get_x_route/builder
x@x vicpalm % get_x_route -o commons/get_x_routes -r commons/get_x_routes
```

# 结构

```shell
.
├── README.md # 说明
├── bindings # 绑定类目录，与 pages 下相关路由页面进行绑定，设计控制器
│   └── bindings.dart # 绑定类文件集合
│   └── (...).dart # 相关路由页面绑定类
├── constants # 静态变量目录，统一放置模块相关静态变量，涉及路由等
│   └── page_keys.dart # 路由页面相关静态变量
│   └── (...).dart # 其它静态变量
├── controllers # 控制器，统一放置模块相关控制器，涉及mvvm状态管理，请求，数据处理等
│   └── template_controller.dart # 控制器
│   └── (...).dart # 其它控制器
├── l10n # 国际化
│   ├── intl_en_US.dart # 国际化英语
│   └── intl_zh_CN.dart # 国际化简体中文
│   └── (...).dart # 其它国际化语言
├── modles # 模型
├── pages # 路由页面
│   ├── template_page.dart # 路由页面
│   └── (...).dart # 其它路由页面
└── repositories # API接口
    └── repositories.dart # API接口
```

# 参考

1、路由，mvvm状态管理，依赖管理等，参考[getx](https://github.com/jonataslaw/getx/blob/master/README.zh-cn.md)