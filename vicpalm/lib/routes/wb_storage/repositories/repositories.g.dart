// // GENERATED CODE - DO NOT MODIFY BY HAND
//
// part of 'repositories.dart';
//
// // **************************************************************************
// // RetrofitGenerator
// // **************************************************************************
//
// class _WBStorageApis implements WBStorageApis {
//   _WBStorageApis(this._dio, {this.baseUrl});
//
//   final Dio _dio;
//
//   String? baseUrl;
//
//   @override
//   Future<WbGetClerkListResponseEntity> getClerkList(asyncCacheVersion) async {
//     const _extra = <String, dynamic>{};
//     final queryParameters = <String, dynamic>{
//       r'async_cache_version': asyncCacheVersion
//     };
//     final _data = <String, dynamic>{};
//     final _result = await _dio.fetch<Map<String, dynamic>>(
//         _setStreamType<WbGetClerkListResponseEntity>(
//             Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
//                 .compose(_dio.options, '/cloud/async/user/clerk/list/simple',
//                     queryParameters: queryParameters, data: _data)
//                 .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
//     final value = WbGetClerkListResponseEntity.fromJson(_result.data!);
//     return value;
//   }
//
//   @override
//   Future<WbGetMerchantClerkListResponseEntity> getMerchantClerkList(
//       merchantCode, asyncCacheVersion) async {
//     const _extra = <String, dynamic>{};
//     final queryParameters = <String, dynamic>{
//       r'merchantCode': merchantCode,
//       r'async_cache_version': asyncCacheVersion
//     };
//     final _data = <String, dynamic>{};
//     final _result = await _dio.fetch<Map<String, dynamic>>(
//         _setStreamType<WbGetMerchantClerkListResponseEntity>(
//             Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
//                 .compose(
//                     _dio.options, '/cloud/async/merchant/clerk/list/simple',
//                     queryParameters: queryParameters, data: _data)
//                 .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
//     final value = WbGetMerchantClerkListResponseEntity.fromJson(_result.data!);
//     return value;
//   }
//
//   RequestOptions _setStreamType<T>(RequestOptions requestOptions) {
//     if (T != dynamic &&
//         !(requestOptions.responseType == ResponseType.bytes ||
//             requestOptions.responseType == ResponseType.stream)) {
//       if (T == String) {
//         requestOptions.responseType = ResponseType.plain;
//       } else {
//         requestOptions.responseType = ResponseType.json;
//       }
//     }
//     return requestOptions;
//   }
// }
