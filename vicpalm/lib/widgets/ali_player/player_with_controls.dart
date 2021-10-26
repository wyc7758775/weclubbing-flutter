import 'package:com_weclubbing_vicpalm/widgets/ali_player/widgets/controls.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_aliplayer/flutter_aliplayer.dart';

import 'ali_player.dart';
import 'ali_player_controller.dart';

///
class AliPlayerWithControls extends StatefulWidget {
  ///
  const AliPlayerWithControls({Key? key}) : super(key: key);

  @override
  _AliPlayerWithControlsState createState() {
    return _AliPlayerWithControlsState();
  }
}

class _AliPlayerWithControlsState extends State<AliPlayerWithControls> {
  late AliPlayerController playerController;
  late AliPlayer parent;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    playerController = AliPlayerController.of(context);
    parent = AliPlayer.of(context);

    return Center(
      child: SizedBox(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        child: _buildPlayerWithControls(context),
      ),
    );
  }

  Widget _buildPlayerWithControls(BuildContext context) {
    return Stack(
      children: <Widget>[
        if (parent.placeholder != null) parent.placeholder!,
        LayoutBuilder(builder: (context, constraints) {
          final _width = constraints.maxWidth.isInfinite
              ? MediaQuery.of(context).size.width
              : constraints.maxWidth;
          final _height = constraints.maxHeight.isInfinite
              ? MediaQuery.of(context).size.height
              : constraints.maxHeight;
          return Center(
            child: AliPlayerView(
              key: Key(playerController.playerId),
              viewKey: Key('${playerController.playerId}_view'),
              x: parent.x,
              y: parent.y,
              width: _width,
              height: _height,
              onCreated: playerController.initialize,
            ),
          );
        }),
        if (parent.overlay != null) parent.overlay!,
        if (!playerController.isFullScreen)
          _buildControls(context)
        else
          SafeArea(
            bottom: false,
            child: _buildControls(context),
          ),
      ],
    );
  }

  Widget _buildControls(BuildContext context) {
    return parent.showControls
        ? parent.controls ?? const AliPlayerControls()
        : const SizedBox.shrink();
  }
}
