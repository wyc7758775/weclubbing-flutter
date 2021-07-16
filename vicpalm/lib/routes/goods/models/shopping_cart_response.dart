import 'package:json_annotation/json_annotation.dart';

part 'shopping_cart_response.g.dart';

///商品列表返回值
@JsonSerializable()
class ShoppingCartResponse extends Object {
  ///返回结果
  bool? result;

  ///返回code
  String? resultCode;

  ///返回信息
  String? message;

  ///返回数据
  List<dynamic>? data;

  ///构造
  ShoppingCartResponse(
    // ignore: avoid_positional_boolean_parameters
    this.result,
    this.resultCode,
    this.message,
    this.data,
  );

  ///序列化
  factory ShoppingCartResponse.fromJson(Map<String, dynamic> srcJson) =>
      _$ShoppingCartResponseFromJson(srcJson);

  ///序列化
  Map<String, dynamic> toJson() => _$ShoppingCartResponseToJson(this);
}
