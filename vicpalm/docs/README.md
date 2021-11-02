# 掌创人生APP
```
com.weclubbing
```

# 运行环境
```
最新稳定版Flutter&Dart(latest stable)

编辑器(IntelliJ IDEA/Android Studio)
```

# 编辑器(Android Studio/IntelliJ IDEA)插件

- Flutter
- dart
- [FlutterJsonBeanFactory](https://github.com/zhangruiyu/FlutterJsonBeanFactory)

# 环境搭建
[中文文档](https://flutterchina.club/get-started/install)

[英文文档](https://flutter.dev/docs/get-started/install)

# 开发提示

- 开发前请先搭建好相关环境
- 开发时请先在命令行运行"bin"目录下"build-get-x-routes.sh"，生成路由表代码
- 编码时请打开 "Dart Analysis" 以检测是否符合代码规范

# 项目结构
```shell
.
├── README.md # 说明文档
├── analysis_options.yaml # 代码规范
├── android # android
├── assets # 静态资源
│   ├── fonts # 字体
│   ├── icons # 图标
│   └── images # 图片
├── bin # 命令
│   ├── build-lget-x-routes.sh # 生成路由表代码
│   ├── build-launcher-icons.sh # 生成启动图标
│   ├── build-runner-clean-watch.sh # 代码生成清理及监听
│   ├── build-runner-clean.sh # 代码生成清理
│   └── build-runner-watch.sh # 代码生成监听
├── docs # 文档
├── ios # ios
├── lib # 主目录
│   ├── commons # 公共模块
│   │   ├── api_client # api请求客户端
│   │   ├── dc # 数据通道
│   │   ├── get_x # 第三方get（路由，状态，依赖管理）
│   │   ├── get_x_routes # 路由表
│   │   ├── helpers # 常用工具
│   │   ├── l10n # 国际化
│   │   ├── logger # 日志
│   │   ├── models # 模型
│   │   ├── network # 网络详情
│   │   ├── router # 路由
│   │   └── styles # 主题
│   ├── constants # 常量
│   │   ├── app_config.dart # 设置
│   │   ├── cache_keys.dart # 缓存
│   │   ├── env.dart # 环境
│   │   └── urls.dart # 链接
│   ├── generated # 自动生成
│   ├── routes # 路由页面，模块
│   ├── widgets # 业务组件
│   ├── main.dart # 入口
│   └── run.dart # 入口
├── pubspec.lock # 依赖
├── pubspec.yaml # 依赖
└── test # 测试
```