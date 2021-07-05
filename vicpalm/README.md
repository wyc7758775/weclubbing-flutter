# 掌创人生APP
```
com.weclubbing
```

# 运行环境
```
Flutter&Dart(latest stable)，最新稳定版

Editor(IntelliJ IDEA/Android Studio)
```

# 编辑器(IntelliJ IDEA/Android Studio)插件

- Flutter
- dart
- [Json2json_serializable](https://github.com/liujingtech/IntelliJ-Json2json_serializable)

# 环境搭建
[中文文档](https://flutterchina.club/get-started/install)

[英文文档](https://flutter.dev/docs/get-started/install)

# 开发提示

- 开发前请先搭建好相关环境
- 开发时请先在命令行运行"bin"目录下"xxx-clean-watch.sh"或者"xxx-watch.sh"文件，以自动生成路由，模型等相关代码
- 编码时请打开 "Dart Analysis" 以检测是否符合代码规范
- IOS 编译请确保每次编译前，改动下 ios/PodFile 文件，然后 pod install
```
// pub get、Android编译切换IOS编译、出现以下错误，因使用 mmkv/weclubbing_storage，需要 pod install
fatal error: module 'mmkv' not found
@import mmkv;
     ~~~~~~~^~~~
    1 error generated.
```

# 注意
- 禁止使用FlatButton、RaisedButton、OutlineButton，[迁移参考](https://flutter.dev/go/material-button-migration-guide)
```
/// Please use one or more of the new buttons and their themes instead:
///
///  * [TextButton], [TextButtonTheme], [TextButtonThemeData],
///  * [ElevatedButton], [ElevatedButtonTheme], [ElevatedButtonThemeData],
///  * [OutlinedButton], [OutlinedButtonTheme], [OutlinedButtonThemeData]
///
/// FlatButton, RaisedButton, and OutlineButton have been replaced by
/// TextButton, ElevatedButton, and OutlinedButton respectively.
/// ButtonTheme has been replaced by TextButtonTheme,
/// ElevatedButtonTheme, and OutlinedButtonTheme. The original classes
/// will be deprecated soon, please migrate code that uses them.
/// There's a detailed migration guide for the new button and button
/// theme classes in
/// [flutter.dev/go/material-button-migration-guide](https://flutter.dev/go/material-button-migration-guide).
```

# 项目结构
```shell
.
├── README.md # 说明文档
├── analysis_options.yaml # 代码规定
├── android # android
├── assets # 静态资源
│   ├── fonts # 字体
│   ├── icons # 图标
│   └── images # 图片
├── bin # 命令
│   ├── build-launcher-icons.sh # 生成启动图标
│   ├── build-runner-clean-watch.sh # 代码生成清理及监听
│   ├── build-runner-clean.sh # 代码生成清理
│   └── build-runner-watch.sh # 代码生成监听
├── generators # 代码生成器依赖（注解）
├── ios # ios
├── lib # 主目录
│   ├── business_widgets # 业务组件
│   ├── commons # 公共模块
│   │   ├── api_client
│   │   │   ├── api_client.dart # api客户端
│   │   │   ├── api_client.dart # dio客户端
│   │   │   ├── api_errors # api错误
│   │   │   ├── interceptors # api拦截器
│   │   │   └── transformer # api适配器
│   │   ├── dc # 数据通道
│   │   ├── exceptions # 异常
│   │   ├── get_x # 第三方get（路由，状态，依赖管理）
│   │   ├── helpers.dart # 常用工具
│   │   ├── l10n # 国际化
│   │   ├── m_logger # 日志
│   │   ├── models # 模型
│   │   ├── network # 网络详情
│   │   ├── router # 路由
│   │   ├── sp # 缓存
│   │   └── theme # 主题
│   ├── constants # 常量
│   ├── design_widgets # 设计组件
│   ├── main.dart # 入口
│   └── routes # 路由模块
│       ├── app # app模块
│       ├── home # 主页模块
│       ├── sign # 登录模块
│       ├── template # 模块通用模板
│       │   ├── README.md # 模板说明
│       │   ├── bindings # 绑定类
│       │   ├── constants # 常量
│       │   ├── controllers # 控制器
│       │   ├── l10n # 国际化
│       │   └── pages # 页面
│       └── user # 用户模块
├── pubspec.lock # 依赖
├── pubspec.yaml # 依赖
└── test # 测试
```