# ApiClient 请求类使用指南

## ApiClientResult 公共请求结果
```dart
// 实例化，DataType 泛型为实体类类型
// 如GetProductDetailResponseModelEntity
final _result = ApiClientResult<DataType>();
// 请求返回是否成功，非空
print(_result.result); // true/false

// 请求返回代码，可空
print(_result.resultCode); // String?

// 请求返回消息，可空
print(_result.message); // String?

// 请求返回结果，可空
print(_result.data); // DataType?

// 是否成功，非空
// bool get success => result;
print(_result.success); // true/false

// 是否含有数据
// bool get hasData => data != null;
print(_result.hasData); // true/false

// 是否含有数据
// bool get isDataValid => success && hasData;
print(_result.isDataValid); // true/false

// 拷贝当前实例并生成新实例
_result = _result.copyWith({
    result: _result.result,
    resultCode: _result.resultCode,
    message: _result.message,
    data: _result.data,
});

// 合并当前实例并生成新实例
_result = _result.merge(_result);

// json 序列化为实例
_result = ApiClientResult<DataType>.fromJson(<String, dynamic>{});

// 实例序列化为 json
print(_result.toJson()); // Map<String, dynamic>

// 读取缓存，cacheKey为缓存键，返回实例
print(_result.dataFromCache(cacheKey: 'key')); // ApiClientResult<DataType>

// 缓存实例，cacheKey为缓存键，返回是否成功
print(_result.toCache(cacheKey: 'key')); // true/false

// 清除缓存，cacheKey为缓存键，返回是否成功
print(_result.removeCache(cacheKey: 'key')); // true/false
```

## ApiClient 请求类
### 单例模式，支持自定义配置
### 默认配置服务端相关参数，超时时间，打印器等
```dart
// 单例
final _apiClient = ApiClient();

// 自定义配置
final _apiClient2 = ApiClient(
    // 配置
    options: BaseOptions(
        // 连接失效时间
        connectTimeout: const Duration(seconds: 20).inMilliseconds,
        // 返回失效时间
        receiveTimeout: const Duration(seconds: 20).inMilliseconds,
        // 服务器接口前缀
        baseUrl: 'https:xx.com',
    ),
);

// get 请求
// 参考 ApiClientResult 公共请求结果
try {
    final _result = _apiClient<DataType>.getResult(
        // 请求路径
        path: '/api/xxx',
        // 请求参数
        query: <String, dynamic>{
            'aaa': 'aaa',
            'bbb': 'bbb',
        },
        // 请求 http body
        // dynamic body,
        // 自定义请求参数
        // Options? options,
        // 取消请求
        // CancelToken? cancelToken,
        // 请求进度回调
        // ProgressCallback? onSendProgress,
        // 返回进度回调
        // ProgressCallback? onReceiveProgress,
        // 成功回调，不建议使用
        // Function? onSuccess,
        // 失败回调，不建议使用
        // Function? onError,
        // 显示 loading，不建议使用
        // bool showLoading = false,
        // 显示错误提示，不建议使用
        // bool showErrorToast = false,
    );
} catch(error, stackTrace) {
    Logger().debug(
        'error',
        error: error,
        stackTrace: stackTrace,
    );
}

// post 请求
// 参考 get 请求
// 参考 ApiClientResult 公共请求结果
try {
    final _result = _apiClient<DataType>.postResult(
        // 请求路径
        path: '/api/xxx',
        // 请求参数
        query: <String, dynamic>{
            'aaa': 'aaa',
            'bbb': 'bbb',
        },
        // ...忽略
    );
} catch(error, stackTrace) {
    Logger().debug(
        'error',
        error: error,
        stackTrace: stackTrace,
    );
}
```

# 注意事项
- 每个请求必须添加 try catch
- 如非必要，请勿使用
```dart
_apiClient<DataType>.get(
    // ...忽略
);

_apiClient<DataType>.post(
    // ...忽略
);
```