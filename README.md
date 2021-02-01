# 掌创人生APP
```
com.weclubbing
```

# 运行环境
```
Flutter(1.22.5)
Dart(2.10.4)
```

# 环境搭建
[中文文档](https://flutterchina.club/get-started/install)

[英文文档](https://flutter.dev/docs/get-started/install)

# 项目结构
```shell
.
├── README.md
├── analysis_options.yaml
├── android
├── assets
│   ├── fonts
│   ├── icons
│   └── images
├── bin
│   ├── build-launcher-icons.sh
│   ├── build-runner-clean-watch.sh
│   ├── build-runner-clean.sh
│   └── build-runner-watch.sh
├── ios
├── lib
│   ├── business_widgets
│   ├── commons
│   │   ├── api_client
│   │   │   ├── api_client.dart
│   │   │   ├── api_dio.dart
│   │   │   ├── api_errors
│   │   │   │   ├── api_error_message_error.dart
│   │   │   │   ├── api_error_message_error.g.dart
│   │   │   │   ├── bad_network_api_error.dart
│   │   │   │   ├── internal_server_api_error.dart
│   │   │   │   └── unauthorized_api_error.dart
│   │   │   ├── interceptors
│   │   │   │   ├── api_error_message_interceptor.dart
│   │   │   │   ├── auth_interceptor.dart
│   │   │   │   ├── bad_network_error_interceptor.dart
│   │   │   │   ├── common_headers_interceptor.dart
│   │   │   │   ├── internal_server_error_interceptor.dart
│   │   │   │   └── unauthorized_interceptor.dart
│   │   │   └── transformer
│   │   │       └── isolate_transformer.dart
│   │   ├── dc
│   │   │   └── dc.dart
│   │   ├── exceptions
│   │   │   └── exceptions.dart
│   │   ├── get_x
│   │   │   └── get_x.dart
│   │   ├── helpers
│   │   │   └── util_helper.dart
│   │   ├── l10n
│   │   │   ├── intl_en_US.dart
│   │   │   ├── intl_zh_CN.dart
│   │   │   └── l10n.dart
│   │   ├── m_logger
│   │   │   └── m_logger.dart
│   │   ├── models
│   │   │   ├── language_model.dart
│   │   │   ├── language_model.g.dart
│   │   │   ├── theme_model.dart
│   │   │   └── theme_model.g.dart
│   │   ├── network
│   │   │   └── network_info.dart
│   │   ├── router
│   │   │   ├── navigation.dart
│   │   │   ├── router.dart
│   │   │   └── router.get_x_route.dart
│   │   ├── sp
│   │   │   └── sp.dart
│   │   └── theme
│   │       ├── base_theme_config.dart
│   │       ├── dark_theme_config.dart
│   │       ├── light_theme_config.dart
│   │       ├── theme.dart
│   │       └── util.dart
│   ├── constants
│   │   ├── app_config.dart
│   │   ├── cache_keys.dart
│   │   ├── env.dart
│   │   └── urls.dart
│   ├── design_widgets
│   ├── main.dart
│   └── routes
│       ├── app
│       │   ├── bindings
│       │   │   └── app_binding.dart
│       │   ├── constants
│       │   │   └── cache_keys.dart
│       │   ├── controllers
│       │   │   └── app_controller.dart
│       │   ├── l10n
│       │   │   ├── intl_en_US.dart
│       │   │   └── intl_zh_CN.dart
│       │   ├── models
│       │   │   ├── rsa_response_model.dart
│       │   │   └── rsa_response_model.g.dart
│       │   ├── pages
│       │   │   └── app.dart
│       │   └── repositories
│       │       ├── app_repository.dart
│       │       └── app_repository.g.dart
│       ├── home
│       │   ├── bindings
│       │   │   └── home_binding.dart
│       │   ├── constants
│       │   │   └── page_keys.dart
│       │   ├── controllers
│       │   │   └── home_controller.dart
│       │   ├── l10n
│       │   │   ├── intl_en_US.dart
│       │   │   └── intl_zh_CN.dart
│       │   └── pages
│       │       └── home_page.dart
│       ├── sign
│       │   ├── bindings
│       │   │   └── sign_binding.dart
│       │   ├── constants
│       │   │   ├── cache_keys.dart
│       │   │   └── page_keys.dart
│       │   ├── controllers
│       │   │   └── sign_controller.dart
│       │   ├── l10n
│       │   │   ├── intl_en_US.dart
│       │   │   └── intl_zh_CN.dart
│       │   ├── models
│       │   │   ├── sign_in_request_model.dart
│       │   │   ├── sign_in_request_model.g.dart
│       │   │   ├── sign_in_response_model.dart
│       │   │   ├── sign_in_response_model.g.dart
│       │   │   └── user_model.dart
│       │   ├── pages
│       │   │   └── sign_in.dart
│       │   └── repositories
│       │       ├── sign_repository.dart
│       │       └── sign_repository.g.dart
│       ├── template
│       │   ├── README.md
│       │   ├── bindings
│       │   │   └── bindings.dart
│       │   ├── constants
│       │   │   ├── cache_keys.dart
│       │   │   └── page_keys.dart
│       │   ├── controllers
│       │   │   └── template_controller.dart
│       │   ├── l10n
│       │   │   ├── intl_en_US.dart
│       │   │   └── intl_zh_CN.dart
│       │   └── pages
│       │       └── template_page.dart
│       └── user
│           ├── bindings
│           │   └── user_binding.dart
│           ├── constants
│           │   ├── cache_keys.dart
│           │   └── page_keys.dart
│           ├── controllers
│           │   └── user_controller.dart
│           ├── l10n
│           │   ├── intl_en.dart
│           │   └── intl_zh_Hans.dart
│           ├── models
│           │   ├── user_info_request_model.dart
│           │   ├── user_info_request_model.g.dart
│           │   ├── user_info_response_model.dart
│           │   └── user_info_response_model.g.dart
│           ├── pages
│           │   └── user_page.dart
│           └── repositories
│               ├── user_repository.dart
│               └── user_repository.g.dart
├── pubspec.lock
├── pubspec.yaml
└── test
```