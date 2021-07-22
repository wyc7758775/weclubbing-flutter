// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'address_book_repository.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

class _AddressBookApis implements AddressBookApis {
  _AddressBookApis(this._dio, {this.baseUrl});

  final Dio _dio;

  String? baseUrl;

  RequestOptions _setStreamType<T>(RequestOptions requestOptions) {
    if (T != dynamic &&
        !(requestOptions.responseType == ResponseType.bytes ||
            requestOptions.responseType == ResponseType.stream)) {
      if (T == String) {
        requestOptions.responseType = ResponseType.plain;
      } else {
        requestOptions.responseType = ResponseType.json;
      }
    }
    return requestOptions;
  }
}
