import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

/// create by 韦斌 on 2021/11/25 20:16
/// 说明: 二维码
class QrCodePage extends StatelessWidget {
  /// 二维码
  const QrCodePage({
    required this.qrData,
    Key? key,
  }) : super(key: key);

  /// 数据源
  final String qrData;

  @override
  Widget build(BuildContext context) {
    return QrImage(
      data: qrData,
      version: QrVersions.auto,
      padding: EdgeInsets.zero,
      size: 100,
      gapless: false,
    );
  }
}
