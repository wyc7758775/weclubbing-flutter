/// create by 韦斌 on 2021/10/27 20:12
/// 说明: 留档保存
// import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
// import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
// import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
// import 'package:com_weclubbing_vicpalm/commons/styles/promote_common.dart';
// import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
// import 'package:com_weclubbing_vicpalm/routes/user/bindings/certification_binding.dart';
// import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
// import 'package:com_weclubbing_vicpalm/routes/user/controllers/certification_controller.dart';
// import 'package:com_weclubbing_vicpalm/routes/user/widgets/camera_page.dart';
// import 'package:com_weclubbing_vicpalm/widgets/uploader/aliyun_oss_uploader.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:get_x_route_annotation/get_x_route_annotation.dart';
// import 'package:wechat_assets_picker/wechat_assets_picker.dart';
// import 'package:wechat_camera_picker/wechat_camera_picker.dart';
// import 'package:weclubbing_design/weclubbing_design.dart';
// import 'package:weclubbing_design/widgets/field/field.dart';
// import 'package:weclubbing_design/widgets/field/field_theme.dart';
// import 'package:weclubbing_helper/weclubbing_helper.dart';
//
// export 'package:com_weclubbing_vicpalm/routes/user/bindings/certification_binding.dart';
// export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
//
// /// create by 韦斌 on 2021/8/17 17:01
// /// 说明: 资质认证
// @GetXRouteGetPage(
//   name: UserPageKeys.certificationPage,
//   binding: CertificationBinding,
// )
// class CertificationPage extends StatefulWidget {
//   /// 构造函数
//   const CertificationPage({Key? key}) : super(key: key);
//
//   @override
//   _CertificationPageState createState() => _CertificationPageState();
// }
//
// class _CertificationPageState extends State<CertificationPage> {
//   /// 控制器
//   final _certificationController = Get.find<CertificationController>();
//
//   /// 输入框控制器，一般用于获取文本、修改文本等
//   final TextEditingController _inputController = TextEditingController();
//
//   ///焦点节点，一般用于自动获取焦点，取消焦点以便隐藏键盘等
//   final FocusNode _inputFocusNode = FocusNode();
//
//   final _outlineInputBorder = const OutlineInputBorder(
//     gapPadding: 0,
//     // borderSide: BorderSide(
//     //   color: Colors.grey,
//     // ),
//     borderSide: BorderSide.none,
//   );
//
//   /// 基础信息item
//   Widget basicInfoItemView({
//     String? title,
//     double? titleWidth = 60,
//     String? hint,
//     TextInputType? keyboarType,
//     String? value,
//     Function(String text)? onChange,
//     bool? isShowBorder = true,
//   }) {
//     return Column(
//       children: [
//         SizedBox(
//           height: 45,
//           child: DSFieldTheme(
//             data: DSFieldThemeData(
//               paddingHorizontal: 0,
//               titleWidth: titleWidth,
//               titleSize: 14,
//               titleColor: DSColors.black3,
//             ),
//             child: DSField.input(
//               textAlign: TextAlign.end,
//               title: title ?? "",
//               hint: hint ?? "",
//               value: value,
//               keyboarType: keyboarType,
//               change: onChange,
//             ),
//           ),
//         ),
//         if (isShowBorder!)
//           Container(
//             width: MediaQuery.of(context).size.width,
//             height: 1,
//             color: DSColors.color_E5,
//           ),
//       ],
//     );
//   }
//
//   /// 选择提示框
//   Widget selectPromptBoxItem({
//     String? hint,
//     double? height = 160,
//   }) {
//     return Container(
//       width: MediaQuery.of(context).size.width,
//       height: height,
//       decoration: BoxDecoration(
//         color: Colors.grey.withAlpha(30),
//         borderRadius: BorderRadius.circular(DSCommonStyles.borderSm),
//       ),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Container(
//             padding: EdgeInsets.all(height! / 20),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               border: Border.all(color: Colors.grey.withAlpha(100)),
//               borderRadius: BorderRadius.circular(10),
//             ),
//             child: const Icon(
//               Icons.add,
//               color: Colors.blue,
//             ),
//           ),
//           if (hint != null)
//             const SizedBox(
//               height: 10,
//             ),
//           Text(
//             hint ?? "",
//             style: const TextStyle(
//               color: Colors.blue,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   /// 营业执照
//   Widget businessLicenseView() {
//     return Container(
//       padding: const EdgeInsets.symmetric(
//         horizontal: 16,
//         vertical: 16,
//       ),
//       child: Column(
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               InkWell(
//                 onTap: () async {
//                   var clipboardData =
//                       await Clipboard.getData(Clipboard.kTextPlain); //获取粘贴板中的文本
//
//                   if (clipboardData != null && clipboardData.text != null) {
//                     print(clipboardData.text);
//                   }
//                 },
//                 child: const Text(
//                   "营业执照",
//                   style: TextStyle(
//                     fontSize: 16,
//                   ),
//                 ),
//               ),
//               Obx(() {
//                 return _certificationController.creditCodeRelated.max != null
//                     ? Text(
//                         "一张营业执照只能绑定${_certificationController.creditCodeRelated.max}个掌创人生账户",
//                         style: const TextStyle(
//                           color: Colors.blue,
//                         ),
//                       )
//                     : Container();
//               }),
//             ],
//           ),
//           Padding(
//             padding: const EdgeInsets.only(
//               top: 12,
//             ),
//             child: Obx(() {
//               return Container(
//                 height: 45,
//                 child: Center(
//                   child: DSFieldTheme(
//                     data: DSFieldThemeData(
//                       paddingHorizontal: 0,
//                       titleColor: DSColors.black3,
//                       inputColor: DSColors.black3,
//                       hintColor: DSColors.black9,
//                       titleWidth: 120,
//                     ),
//                     child: DSField.input(
//                       textAlign: TextAlign.end,
//                       title: "统一信用代码",
//                       hint: "请输入统一信用代码",
//                       value: _certificationController.licenseNum,
//                       change: (value) {
//                         _certificationController.licenseNum = value;
//                       },
//                     ),
//                   ),
//                 ),
//               );
//             }),
//           ),
//           Row(
//             children: [
//               const Text(
//                 "统一信用代码",
//                 style: TextStyle(),
//               ),
//               const SizedBox(
//                 width: 12,
//               ),
//               Expanded(
//                 child: TextField(
//                   // controller: _certificationController.operatorsInfo[0], //控制器
//                   controller: _certificationController.licenseNumController,
//                   // style: TextStyle(
//                   //   fontSize: 14,
//                   //   color: Colors.black87,
//                   // ), //文字大小、颜色
//                   maxLines: 1, //最多多少行
//                   minLines: 1, //最少多少行
//                   textAlign: TextAlign.start,
//                   textDirection: TextDirection.rtl,
//                   inputFormatters: <TextInputFormatter>[
//                     LengthLimitingTextInputFormatter(18),
//                     // FilteringTextInputFormatter.digitsOnly, // 限制输入为数字
//                     FilteringTextInputFormatter(
//                       RegExp("^[a-z0-9A-Z]+"),
//                       allow: true,
//                     ), //只允许输入数字，字母
//                   ],
//
//                   // keyboardType: TextInputType.number,
//                   decoration: InputDecoration(
//                     hintTextDirection: TextDirection.rtl,
//                     hintText: "请输入统一信用代码",
//                     hintStyle: const TextStyle(
//                       fontSize: 14,
//                     ),
//                     fillColor: Colors.grey[50], //背景颜色，必须结合filled: true,才有效
//                     filled: true, //重点，必须设置为true，fillColor才有效
//                     isCollapsed: true, //重点，相当于高度包裹的意思，必须设置为true，不然有默认奇妙的最小高度
//                     contentPadding: const EdgeInsets.symmetric(
//                       // horizontal: 8,
//                       vertical: 10,
//                     ), //内容内边距，影响高度
//                     border: _outlineInputBorder, //边框，一般下面的几个边框一起设置
//                     focusedBorder: _outlineInputBorder,
//                     enabledBorder: _outlineInputBorder,
//                     disabledBorder: _outlineInputBorder,
//                     focusedErrorBorder: _outlineInputBorder,
//                     errorBorder: _outlineInputBorder,
//                   ),
//                   onChanged: (value) {},
//                 ),
//               ),
//             ],
//           ),
//           // SizedBox(
//           //   width: 400,
//           //   height: 100,
//           //   child: Container(
//           //     color: Colors.white24,
//           //     padding: EdgeInsets.all(10),
//           //
//           //     ///Alignment 用来对齐 Widget
//           //     alignment: Alignment(0, 0),
//           //
//           //     ///文本输入框
//           //     child: TextField(
//           //       ///输入框内输入文本 居中对齐
//           //       ///设置文本的对齐方式
//           //       //   TextAlign.center 居中
//           //       //   TextAlign.left 靠左对齐 TextField默认使用
//           //       //   TextAlign.right 靠右对齐
//           //       //   TextAlign.justify 拉伸以结束的文本行以填充容器的宽度。即使用了decorationStyle才起效
//           //       //   TextAlign.start  针对 文字方向来使用 textDirection
//           //       //        TextDirection.ltr  TextAlign.start 左对齐
//           //       //        TextDirection.rtl  TextAlign.start 右对齐
//           //       //   TextAlign.end
//           //       //       TextDirection.ltr  TextAlign.end 右对齐
//           //       //       TextDirection.rtl  TextAlign.end 左对齐
//           //       textAlign: TextAlign.start,
//           //
//           //       /// 用来设置文字的绘制方向的
//           //       /// TextDirection.ltr left to  right 文字从左向右
//           //       /// TextDirection.rtl right to left  文字从右向左
//           //       textDirection: TextDirection.rtl,
//           //     ),
//           //   ),
//           // ),
//           AliyunOssUploader(
//             controller: _certificationController.controller[0],
//             props: DSUploaderProps(
//               gutter: 0,
//               columnNum: 1,
//               showUploadWhenMaxCount: false,
//               value: [],
//               maxCount: 1,
//               uploadWidget: selectPromptBoxItem(hint: "上传营业执照"),
//               gridThemeData: const DSGridThemeData(
//                 itemHeight: 160,
//                 itemContentPadding: EdgeInsets.zero,
//                 itemContentSpacer: 0,
//               ),
//             ),
//             onRemove: (value, item) {
//               _certificationController.license = "";
//             },
//             onChangeItem: (value, index) {
//               if (value.url != null) {
//                 _certificationController.license = value.url!;
//               }
//             },
//           ),
//           Padding(
//             padding: const EdgeInsets.only(top: 10),
//             child: Obx(() {
//               return Text(
//                 "当前已绑定账号: ${_certificationController.creditCodeRelated.count ?? 0}",
//                 style: const TextStyle(
//                   color: Colors.red,
//                   fontSize: 12,
//                 ),
//               );
//             }),
//           ),
//         ],
//       ),
//     );
//   }
//
//   /// 法人信息
//   Widget corporateInformationView() {
//     return Container(
//       padding: const EdgeInsets.only(
//         left: 16,
//         top: 16,
//         right: 16,
//       ),
//       child: DSFieldTheme(
//         data: DSFieldThemeData(
//           paddingHorizontal: 0,
//           titleColor: DSColors.black3,
//           inputColor: DSColors.black3,
//           hintColor: DSColors.black9,
//         ),
//         child: Column(
//           children: [
//             Row(
//               children: const [
//                 Text(
//                   "法人/经营者信息",
//                   style: TextStyle(
//                     fontSize: 16,
//                   ),
//                 ),
//               ],
//             ),
//             Padding(
//               padding: const EdgeInsets.only(
//                 top: 12,
//               ),
//               child: Row(
//                 children: [
//                   Expanded(
//                     child: Column(
//                       children: [
//                         const Text(
//                           "拍照/上传身份证国徽面",
//                           style: TextStyle(
//                             color: Colors.grey,
//                           ),
//                         ),
//                         Padding(
//                           padding: const EdgeInsets.only(top: 10),
//                           child: AliyunOssUploader(
//                             controller: _certificationController.controller[1],
//                             props: DSUploaderProps(
//                               gutter: 0,
//                               columnNum: 1,
//                               showUploadWhenMaxCount: false,
//                               value: [],
//                               maxCount: 1,
//                               uploadWidget: selectPromptBoxItem(height: 100),
//                               gridThemeData: const DSGridThemeData(
//                                 itemHeight: 100,
//                                 itemContentPadding: EdgeInsets.zero,
//                                 itemContentSpacer: 0,
//                               ),
//                             ),
//                             onRemove: (value, item) {
//                               _certificationController.idCardFront = "";
//                               _certificationController.validST = "";
//                               _certificationController.validET = "";
//                             },
//                             onChangeItem: (value, index) {
//                               if (value.url != null) {
//                                 _certificationController.idCardFront =
//                                     value.url!;
//                                 _certificationController.handleScanIdCard(
//                                   url: value.url!,
//                                   configure: 1,
//                                 );
//                               }
//                             },
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   const SizedBox(
//                     width: 12,
//                   ),
//                   Expanded(
//                     child: Column(
//                       children: [
//                         const Text(
//                           "拍照/上传身份证人像面",
//                           style: TextStyle(
//                             color: Colors.grey,
//                           ),
//                         ),
//                         Padding(
//                           padding: const EdgeInsets.only(top: 10),
//                           child: AliyunOssUploader(
//                             controller: _certificationController.controller[2],
//                             props: DSUploaderProps(
//                               gutter: 0,
//                               columnNum: 1,
//                               showUploadWhenMaxCount: false,
//                               value: [],
//                               maxCount: 1,
//                               uploadWidget: selectPromptBoxItem(height: 100),
//                               gridThemeData: const DSGridThemeData(
//                                 itemHeight: 100,
//                                 itemContentPadding: EdgeInsets.zero,
//                                 itemContentSpacer: 0,
//                               ),
//                             ),
//                             onRemove: (value, item) {
//                               _certificationController.idCardBack = "";
//                               _certificationController.idCardName = "";
//                               _certificationController.idCardNumber = "";
//                             },
//                             onChangeItem: (value, index) {
//                               if (value.url != null) {
//                                 _certificationController.idCardBack =
//                                     value.url!;
//                                 _certificationController.handleScanIdCard(
//                                   url: value.url!,
//                                   configure: 0,
//                                 );
//                               }
//                             },
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.only(
//                 top: 12,
//               ),
//               child: Obx(() {
//                 return Container(
//                   height: 45,
//                   decoration: BoxDecoration(
//                     border:
//                         Border(bottom: BorderSide(color: DSColors.color_EE)),
//                   ),
//                   child: Center(
//                     child: DSField.input(
//                       textAlign: TextAlign.end,
//                       title: "姓名",
//                       hint: "请输入真实姓名",
//                       value: _certificationController.idCardName,
//                       change: (value) {
//                         _certificationController.idCardName = value;
//                       },
//                     ),
//                   ),
//                 );
//               }),
//             ),
//             Obx(() {
//               return Container(
//                 height: 45,
//                 decoration: BoxDecoration(
//                   border: Border(
//                       bottom: BorderSide(
//                     color: DSColors.color_EE,
//                   )),
//                 ),
//                 child: Center(
//                   child: DSField.input(
//                     textAlign: TextAlign.end,
//                     title: "证件号码",
//                     hint: "请输入证件号码",
//                     value: _certificationController.idCardNumber,
//                     change: (value) {
//                       _certificationController.idCardNumber = value;
//                     },
//                   ),
//                 ),
//               );
//             }),
//             Container(
//               decoration: BoxDecoration(
//                 border: Border(
//                   bottom: BorderSide(
//                     color: DSColors.borderColor,
//                   ),
//                 ),
//               ),
//               child: Row(
//                 children: [
//                   const Text(
//                     "姓名",
//                     style: TextStyle(),
//                   ),
//                   const SizedBox(
//                     width: 12,
//                   ),
//                   Expanded(
//                     child: TextField(
//                       // controller: _payController.inputController, //控制器
//                       controller:
//                           _certificationController.operatorsInfo[0], //控制器
//                       // style: TextStyle(
//                       //   fontSize: 14,
//                       //   color: Colors.black87,
//                       // ), //文字大小、颜色
//                       maxLines: 1, //最多多少行
//                       minLines: 1, //最少多少行
//                       textAlign: TextAlign.start,
//                       textDirection: TextDirection.rtl,
//                       // inputFormatters: <TextInputFormatter>[
//                       //   // LengthLimitingTextInputFormatter(18),
//                       //   // FilteringTextInputFormatter.digitsOnly, // 限制输入为数字
//                       //   // FilteringTextInputFormatter(
//                       //   //   RegExp("^[a-z0-9A-Z]+"),
//                       //   //   allow: true,
//                       //   // ), //只允许输入数字，字母
//                       // ],
//
//                       // keyboardType: TextInputType.number,
//                       decoration: InputDecoration(
//                         hintTextDirection: TextDirection.rtl,
//                         hintText: "请输入真实姓名",
//                         hintStyle: const TextStyle(
//                           fontSize: 14,
//                         ),
//                         fillColor:
//                             Colors.transparent, //背景颜色，必须结合filled: true,才有效
//                         filled: true, //重点，必须设置为true，fillColor才有效
//                         isCollapsed:
//                             true, //重点，相当于高度包裹的意思，必须设置为true，不然有默认奇妙的最小高度
//                         contentPadding: const EdgeInsets.symmetric(
//                           // horizontal: 8,
//                           vertical: 10,
//                         ), //内容内边距，影响高度
//                         border: _outlineInputBorder, //边框，一般下面的几个边框一起设置
//                         focusedBorder: _outlineInputBorder,
//                         enabledBorder: _outlineInputBorder,
//                         disabledBorder: _outlineInputBorder,
//                         focusedErrorBorder: _outlineInputBorder,
//                         errorBorder: _outlineInputBorder,
//                       ),
//                       onChanged: (value) {},
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             Container(
//               decoration: BoxDecoration(
//                 border: Border(
//                   bottom: BorderSide(
//                     color: DSColors.color_EE,
//                   ),
//                 ),
//               ),
//               child: Row(
//                 children: [
//                   const Text(
//                     "证件号码",
//                     style: TextStyle(),
//                   ),
//                   const SizedBox(
//                     width: 12,
//                   ),
//                   Expanded(
//                     child: TextField(
//                       // controller: _payController.inputController, //控制器
//                       controller:
//                           _certificationController.operatorsInfo[1], //控制器
//                       // style: TextStyle(
//                       //   fontSize: 14,
//                       //   color: Colors.black87,
//                       // ), //文字大小、颜色
//                       maxLines: 1, //最多多少行
//                       minLines: 1, //最少多少行
//                       textAlign: TextAlign.start,
//                       textDirection: TextDirection.rtl,
//                       // inputFormatters: <TextInputFormatter>[
//                       //   // LengthLimitingTextInputFormatter(18),
//                       //   // FilteringTextInputFormatter.digitsOnly, // 限制输入为数字
//                       //   FilteringTextInputFormatter(
//                       //     RegExp(
//                       //         r"^[1-9]\d{7}((0\d)|(1[0-2]))(([0|1|2]\d)|3[0-1])\d{3}$|^[1-9]\d{5}[1-9]\d{3}((0\d)|(1[0-2]))(([0|1|2]\d)|3[0-1])\d{3}([0-9]|X)$"),
//                       //     allow: true,
//                       //   ), //只允许输入数字，字母
//                       // ],
//
//                       // keyboardType: TextInputType.number,
//                       decoration: InputDecoration(
//                         hintTextDirection: TextDirection.rtl,
//                         hintText: "请输入证件号码",
//                         hintStyle: const TextStyle(
//                           fontSize: 14,
//                         ),
//                         fillColor: Colors.grey[50], //背景颜色，必须结合filled: true,才有效
//                         filled: true, //重点，必须设置为true，fillColor才有效
//                         isCollapsed:
//                             true, //重点，相当于高度包裹的意思，必须设置为true，不然有默认奇妙的最小高度
//                         contentPadding: const EdgeInsets.symmetric(
//                           // horizontal: 8,
//                           vertical: 10,
//                         ), //内容内边距，影响高度
//                         border: _outlineInputBorder, //边框，一般下面的几个边框一起设置
//                         focusedBorder: _outlineInputBorder,
//                         enabledBorder: _outlineInputBorder,
//                         disabledBorder: _outlineInputBorder,
//                         focusedErrorBorder: _outlineInputBorder,
//                         errorBorder: _outlineInputBorder,
//                       ),
//                       onChanged: (value) {},
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             SizedBox(
//               height: 45,
//               // color: Colors.orange,
//               // margin: EdgeInsets.only(top: 12),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   const Text("证件有效期"),
//                   Obx(() {
//                     return Row(
//                       children: [
//                         Text(_certificationController.validST),
//                         if (_certificationController.validST != "")
//                           const Text("至"),
//                         Text(_certificationController.validET),
//                       ],
//                     );
//                   }),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   /// 银行卡信息
//   Widget bankCard() {
//     return Container(
//       padding: const EdgeInsets.only(
//         top: 16,
//         left: 16,
//         right: 16,
//       ),
//       child: DSFieldTheme(
//         data: DSFieldThemeData(
//           paddingHorizontal: 0,
//           titleColor: DSColors.black3,
//           inputColor: DSColors.black3,
//           hintColor: DSColors.black9,
//           titleWidth: 120,
//         ),
//         child: Column(
//           children: [
//             Row(
//               children: const [
//                 Text(
//                   "绑定法人/委托代理人银行卡",
//                   style: TextStyle(
//                     fontSize: 16,
//                   ),
//                 ),
//               ],
//             ),
//             Padding(
//               padding: const EdgeInsets.only(
//                 top: 12,
//               ),
//               child: Obx(() {
//                 return Container(
//                   height: 45,
//                   decoration: BoxDecoration(
//                     border: Border(
//                         bottom: BorderSide(
//                       color: DSColors.color_EE,
//                     )),
//                   ),
//                   child: Center(
//                     child: DSField.input(
//                       textAlign: TextAlign.end,
//                       title: "持卡人姓名",
//                       hint: "请输入法人或委托代理",
//                       value: _certificationController.bankCardName,
//                       change: (value) {
//                         _certificationController.bankCardName = value;
//                       },
//                     ),
//                   ),
//                 );
//               }),
//             ),
//             Obx(() {
//               return Container(
//                 height: 45,
//                 decoration: BoxDecoration(
//                   border: Border(
//                       bottom: BorderSide(
//                     color: DSColors.color_EE,
//                   )),
//                 ),
//                 child: Center(
//                   child: DSField.input(
//                     textAlign: TextAlign.end,
//                     title: "身份证号码",
//                     hint: "请输入姓名对应身份证号",
//                     value: _certificationController.bankCardIdCardNum,
//                     change: (value) {
//                       _certificationController.bankCardIdCardNum = value;
//                     },
//                   ),
//                 ),
//               );
//             }),
//             Obx(() {
//               return Container(
//                 height: 45,
//                 decoration: BoxDecoration(
//                   border: Border(
//                       bottom: BorderSide(
//                     color: DSColors.color_EE,
//                   )),
//                 ),
//                 child: Center(
//                   child: DSField.input(
//                     textAlign: TextAlign.end,
//                     title: "银行卡卡号",
//                     hint: "持卡人银行卡卡号",
//                     keyboarType: TextInputType.number,
//                     rightWidget: GestureDetector(
//                       onTap: () {
//                         CameraPage.normal(
//                           context: context,
//                           callback: (value) {
//                             _certificationController.handleOssUpload(
//                               entityList: value,
//                             );
//                           },
//                         );
//                       },
//                       child: Icon(
//                         Icons.fullscreen,
//                         color: DSColors.black9,
//                       ),
//                     ),
//                     value: _certificationController.bankCardNum,
//                     change: (value) {
//                       _certificationController.bankCardNum = value;
//                     },
//                   ),
//                 ),
//               );
//             }),
//             Obx(() {
//               return Container(
//                 height: 45,
//                 decoration: BoxDecoration(
//                   border: Border(
//                       bottom: BorderSide(
//                     color: DSColors.color_EE,
//                   )),
//                 ),
//                 child: Center(
//                   child: DSField.input(
//                     textAlign: TextAlign.end,
//                     title: "银行预留手机号",
//                     hint: "请输入预留手机号",
//                     keyboarType: TextInputType.phone,
//                     value: _certificationController.bankCardPhone,
//                     change: (value) {
//                       _certificationController.bankCardPhone = value;
//                     },
//                   ),
//                 ),
//               );
//             }),
//             Container(
//               decoration: BoxDecoration(
//                 border: Border(
//                   bottom: BorderSide(
//                     color: DSColors.color_EE,
//                   ),
//                 ),
//               ),
//               child: Row(
//                 children: [
//                   const Text(
//                     "持卡人姓名",
//                     style: TextStyle(),
//                   ),
//                   const SizedBox(
//                     width: 12,
//                   ),
//                   Expanded(
//                     child: TextField(
//                       // controller: _payController.inputController, //控制器
//                       controller:
//                           _certificationController.operatorsBank[0], //控制器
//
//                       // style: TextStyle(
//                       //   fontSize: 14,
//                       //   color: Colors.black87,
//                       // ), //文字大小、颜色
//                       maxLines: 1, //最多多少行
//                       minLines: 1, //最少多少行
//                       textAlign: TextAlign.start,
//                       textDirection: TextDirection.rtl,
//                       // inputFormatters: <TextInputFormatter>[
//                       //   // LengthLimitingTextInputFormatter(18),
//                       //   // FilteringTextInputFormatter.digitsOnly, // 限制输入为数字
//                       //   FilteringTextInputFormatter(
//                       //     RegExp("^[a-z0-9A-Z]+"),
//                       //     allow: true,
//                       //   ), //只允许输入数字，字母
//                       // ],
//
//                       // keyboardType: TextInputType.number,
//                       decoration: InputDecoration(
//                         hintTextDirection: TextDirection.rtl,
//                         hintText: "请输入法人或委托代理",
//                         hintStyle: const TextStyle(
//                           fontSize: 14,
//                         ),
//                         fillColor: Colors.grey[50], //背景颜色，必须结合filled: true,才有效
//                         filled: true, //重点，必须设置为true，fillColor才有效
//                         isCollapsed:
//                             true, //重点，相当于高度包裹的意思，必须设置为true，不然有默认奇妙的最小高度
//                         contentPadding: const EdgeInsets.symmetric(
//                           // horizontal: 8,
//                           vertical: 10,
//                         ), //内容内边距，影响高度
//                         border: _outlineInputBorder, //边框，一般下面的几个边框一起设置
//                         focusedBorder: _outlineInputBorder,
//                         enabledBorder: _outlineInputBorder,
//                         disabledBorder: _outlineInputBorder,
//                         focusedErrorBorder: _outlineInputBorder,
//                         errorBorder: _outlineInputBorder,
//                       ),
//                       onChanged: (value) {},
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             Container(
//               decoration: BoxDecoration(
//                 border: Border(
//                   bottom: BorderSide(
//                     color: DSColors.color_EE,
//                   ),
//                 ),
//               ),
//               child: Row(
//                 children: [
//                   const Text(
//                     "身份证号码",
//                     style: TextStyle(),
//                   ),
//                   const SizedBox(
//                     width: 12,
//                   ),
//                   Expanded(
//                     child: TextField(
//                       // controller: _payController.inputController, //控制器
//                       controller:
//                           _certificationController.operatorsBank[1], //控制器
//                       // style: TextStyle(
//                       //   fontSize: 14,
//                       //   color: Colors.black87,
//                       // ), //文字大小、颜色
//                       maxLines: 1, //最多多少行
//                       minLines: 1, //最少多少行
//                       textAlign: TextAlign.start,
//                       textDirection: TextDirection.rtl,
//                       // inputFormatters: <TextInputFormatter>[
//                       //   // LengthLimitingTextInputFormatter(18),
//                       //   // FilteringTextInputFormatter.digitsOnly, // 限制输入为数字
//                       //   FilteringTextInputFormatter(
//                       //     RegExp("^[a-z0-9A-Z]+"),
//                       //     allow: true,
//                       //   ), //只允许输入数字，字母
//                       // ],
//
//                       // keyboardType: TextInputType.number,
//                       decoration: InputDecoration(
//                         hintTextDirection: TextDirection.rtl,
//                         hintText: "请输入姓名对应身份证号",
//                         hintStyle: const TextStyle(
//                           fontSize: 14,
//                         ),
//                         fillColor: Colors.grey[50], //背景颜色，必须结合filled: true,才有效
//                         filled: true, //重点，必须设置为true，fillColor才有效
//                         isCollapsed:
//                             true, //重点，相当于高度包裹的意思，必须设置为true，不然有默认奇妙的最小高度
//                         contentPadding: const EdgeInsets.symmetric(
//                           // horizontal: 8,
//                           vertical: 10,
//                         ), //内容内边距，影响高度
//                         border: _outlineInputBorder, //边框，一般下面的几个边框一起设置
//                         focusedBorder: _outlineInputBorder,
//                         enabledBorder: _outlineInputBorder,
//                         disabledBorder: _outlineInputBorder,
//                         focusedErrorBorder: _outlineInputBorder,
//                         errorBorder: _outlineInputBorder,
//                       ),
//                       onChanged: (value) {},
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             Container(
//               decoration: BoxDecoration(
//                 border: Border(
//                   bottom: BorderSide(
//                     color: DSColors.color_EE,
//                   ),
//                 ),
//               ),
//               child: Row(
//                 children: [
//                   const Text(
//                     "银行卡卡号",
//                     style: TextStyle(),
//                   ),
//                   const SizedBox(
//                     width: 12,
//                   ),
//                   Expanded(
//                     child: TextField(
//                       // controller: _payController.inputController, //控制器
//                       controller:
//                           _certificationController.operatorsBank[2], //控制器
//                       // style: TextStyle(
//                       //   fontSize: 14,
//                       //   color: Colors.black87,
//                       // ), //文字大小、颜色
//                       maxLines: 1, //最多多少行
//                       minLines: 1, //最少多少行
//                       textAlign: TextAlign.start,
//                       textDirection: TextDirection.rtl,
//                       // inputFormatters: <TextInputFormatter>[
//                       //   // LengthLimitingTextInputFormatter(18),
//                       //   // FilteringTextInputFormatter.digitsOnly, // 限制输入为数字
//                       //   FilteringTextInputFormatter(
//                       //     RegExp("^[a-z0-9A-Z]+"),
//                       //     allow: true,
//                       //   ), //只允许输入数字，字母
//                       // ],
//
//                       // keyboardType: TextInputType.number,
//                       decoration: InputDecoration(
//                         hintTextDirection: TextDirection.rtl,
//                         hintText: "持卡人银行卡卡号",
//                         hintStyle: const TextStyle(
//                           fontSize: 14,
//                         ),
//                         fillColor: Colors.grey[50], //背景颜色，必须结合filled: true,才有效
//                         filled: true, //重点，必须设置为true，fillColor才有效
//                         isCollapsed:
//                             true, //重点，相当于高度包裹的意思，必须设置为true，不然有默认奇妙的最小高度
//                         contentPadding: const EdgeInsets.symmetric(
//                           // horizontal: 8,
//                           vertical: 10,
//                         ), //内容内边距，影响高度
//                         border: _outlineInputBorder, //边框，一般下面的几个边框一起设置
//                         focusedBorder: _outlineInputBorder,
//                         enabledBorder: _outlineInputBorder,
//                         disabledBorder: _outlineInputBorder,
//                         focusedErrorBorder: _outlineInputBorder,
//                         errorBorder: _outlineInputBorder,
//                       ),
//                       onChanged: (value) {},
//                     ),
//                   ),
//                   Icon(
//                     Icons.fullscreen,
//                     color: DSColors.black9,
//                   ),
//                 ],
//               ),
//             ),
//             Row(
//               children: [
//                 const Text(
//                   "银行卡预留手机号",
//                   style: TextStyle(),
//                 ),
//                 const SizedBox(
//                   width: 12,
//                 ),
//                 Expanded(
//                   child: TextField(
//                     // controller: _payController.inputController, //控制器
//                     controller: _certificationController.operatorsBank[3], //控制器
//                     // style: TextStyle(
//                     //   fontSize: 14,
//                     //   color: Colors.black87,
//                     // ), //文字大小、颜色
//                     maxLines: 1, //最多多少行
//                     minLines: 1, //最少多少行
//                     textAlign: TextAlign.start,
//                     textDirection: TextDirection.rtl,
//                     // inputFormatters: <TextInputFormatter>[
//                     //   // LengthLimitingTextInputFormatter(18),
//                     //   // FilteringTextInputFormatter.digitsOnly, // 限制输入为数字
//                     //   FilteringTextInputFormatter(
//                     //     RegExp("^[a-z0-9A-Z]+"),
//                     //     allow: true,
//                     //   ), //只允许输入数字，字母
//                     // ],
//
//                     // keyboardType: TextInputType.number,
//                     decoration: InputDecoration(
//                       hintTextDirection: TextDirection.rtl,
//                       hintText: "请输入法人或委托代理",
//                       hintStyle: const TextStyle(
//                         fontSize: 14,
//                       ),
//                       fillColor: Colors.grey[50], //背景颜色，必须结合filled: true,才有效
//                       filled: true, //重点，必须设置为true，fillColor才有效
//                       isCollapsed: true, //重点，相当于高度包裹的意思，必须设置为true，不然有默认奇妙的最小高度
//                       contentPadding: const EdgeInsets.symmetric(
//                         // horizontal: 8,
//                         vertical: 10,
//                       ), //内容内边距，影响高度
//                       border: _outlineInputBorder, //边框，一般下面的几个边框一起设置
//                       focusedBorder: _outlineInputBorder,
//                       enabledBorder: _outlineInputBorder,
//                       disabledBorder: _outlineInputBorder,
//                       focusedErrorBorder: _outlineInputBorder,
//                       errorBorder: _outlineInputBorder,
//                     ),
//                     onChanged: (value) {},
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   /// 委托书
//   Widget powerAttorneyView() {
//     return Container(
//       padding: const EdgeInsets.symmetric(
//         horizontal: 16,
//         vertical: 16,
//       ),
//       child: Column(
//         children: [
//           Row(
//             children: const [
//               Text(
//                 "授权委托书",
//                 style: TextStyle(
//                   fontSize: 16,
//                 ),
//               ),
//             ],
//           ),
//           Padding(
//             padding: const EdgeInsets.only(top: 12),
//             child: Stack(
//               children: [
//                 AliyunOssUploader(
//                   controller: _certificationController.controller[3],
//                   props: DSUploaderProps(
//                     gutter: 0,
//                     columnNum: 1,
//                     showUploadWhenMaxCount: false,
//                     value: [],
//                     maxCount: 1,
//                     uploadWidget: selectPromptBoxItem(
//                       hint: "上传授权委托书",
//                     ),
//                     gridThemeData: const DSGridThemeData(
//                       itemHeight: 160,
//                     ),
//                   ),
//                   onRemove: (value, item) {
//                     _certificationController.authorization = "";
//                   },
//                   onChangeItem: (value, index) {
//                     if (value.url != null) {
//                       _certificationController.authorization = value.url!;
//                     }
//                   },
//                 ),
//                 GestureDetector(
//                   // onTap: onExamplePress,
//                   onTap: () {
//                     Get.toNamed<dynamic>(UserPageKeys.powerAttorneyPage);
//                   },
//                   child: Container(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 5,
//                     ),
//                     margin: const EdgeInsets.only(
//                       top: 10,
//                       left: 10,
//                     ),
//                     decoration: BoxDecoration(
//                       color: Colors.grey,
//                       borderRadius: BorderRadius.circular(100),
//                     ),
//                     child: Text(
//                       '实例模板',
//                       style: TextStyle(
//                         fontSize: 12,
//                         color: DSColors.white,
//                       ),
//                     ),
//                   ),
//                 )
//               ],
//             ),
//           ),
//           Obx(() {
//             return GestureDetector(
//               onTap: () {
//                 DSDatetimePicker.show(
//                   defaultDate: _certificationController.authorizationDate,
//                   type: DSDatetimePickerType.date,
//                   onConfirm: (DateTime date) {
//                     _certificationController.authorizationDate = date;
//                   },
//                   title: '选择年月日',
//                 );
//               },
//               child: Container(
//                 height: 45,
//                 // color: Colors.orange,
//                 // margin: const EdgeInsets.only(top: 12),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     const Text("授权日期"),
//                     Row(
//                       children: [
//                         Text(
//                           _certificationController.authorizationDate
//                               .format(format: "yyyy-MM-dd"),
//                         ),
//                         const Padding(
//                           padding: EdgeInsets.only(
//                             left: 10,
//                           ),
//                           child: Icon(
//                             Icons.arrow_forward_ios,
//                             size: 15,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             );
//           }),
//         ],
//       ),
//     );
//   }
//
//   /// 提交按钮
//   Widget submitButtonView() {
//     return Container(
//       padding: const EdgeInsets.symmetric(
//         horizontal: 16,
//       ),
//       child: DSButtonTheme(
//         data: const DSButtonThemeData.light(),
//         child: DSButton(
//           onPress: () async {
//             _certificationController.createSubmit().then((value) {
//               if (value) {
//                 Navigator.of(context).pop();
//                 DSToast.show(text: "保存成功");
//               }
//             });
//           },
//           mainAxisSize: MainAxisSize.max,
//           type: DSButtonType.primary,
//           size: DSButtonSize.large,
//           text: "提交审核",
//         ),
//       ),
//     );
//   }
//
//   /// 分割线
//   Widget splitLine() {
//     return Container(
//       height: 8,
//       color: Colors.grey.withAlpha(50),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return PageWidget(
//       titleLabel: "资质认证",
//       body: SingleChildScrollView(
//         child: Container(
//           margin: EdgeInsets.only(
//             bottom: MediaQuery.of(context).padding.bottom,
//           ),
//           child: Column(
//             children: [
//               splitLine(),
//               businessLicenseView(),
//               splitLine(),
//               corporateInformationView(),
//               splitLine(),
//               bankCard(),
//               splitLine(),
//               powerAttorneyView(),
//               submitButtonView(),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
