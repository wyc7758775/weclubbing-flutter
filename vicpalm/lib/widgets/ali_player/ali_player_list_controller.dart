import 'package:flutter_aliplayer/flutter_aliplayer.dart';
import 'package:flutter_aliplayer/flutter_aliplayer_factory.dart';
import 'package:uuid/uuid.dart';

import 'ali_player_controller.dart';

/// 播放器控制器
class AliPlayerListController extends AliPlayerController {
  /// 构造
  AliPlayerListController({
    required String url,
    String? playerId,
    bool? autoPlay,
    Duration? startAt,
    bool? looping,
    bool? fullScreenByDefault,
    bool? enableMobileNetworkRemind,
  }) : super(
          url: url,
          autoPlay: autoPlay ?? true,
          startAt: startAt,
          looping: looping ?? true,
          fullScreenByDefault: fullScreenByDefault ?? false,
          enableMobileNetworkRemind: enableMobileNetworkRemind ?? true,
          aliPlayer: FlutterAliPlayerFactory.createAliListPlayer(
            playerId: playerId ?? const Uuid().v4(),
          ),
        );

  /// 阿里云播放器控制器
  @override
  FlutterAliListPlayer get aliPlayer => super.aliPlayer as FlutterAliListPlayer;
}
