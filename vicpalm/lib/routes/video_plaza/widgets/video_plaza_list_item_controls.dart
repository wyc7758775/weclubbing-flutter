import 'dart:async';

import 'package:com_weclubbing_vicpalm/widgets/ali_player/index.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

///
class VideoPlazaListItemControls extends StatefulWidget {
  ///
  const VideoPlazaListItemControls({
    required this.playerController,
    required this.index,
    required this.active,
    this.backgroundColor = const Color(0x265ABDFF),
    this.color = Colors.white,
    Key? key,
  }) : super(key: key);

  ///
  final AliPlayerController playerController;

  ///
  final int index;

  ///
  final bool active;

  ///
  final Color backgroundColor;

  ///
  final Color color;

  @override
  _VideoPlazaListItemControlsState createState() =>
      _VideoPlazaListItemControlsState();
}

class _VideoPlazaListItemControlsState extends State<VideoPlazaListItemControls>
    with SingleTickerProviderStateMixin {
  bool _pressed = false;

  Timer? _hideTimer;

  ///
  AliPlayerController get _playerController => widget.playerController;

  @override
  void initState() {
    super.initState();
    _initialize();
  }

  @override
  void dispose() {
    super.dispose();
    _dispose();
  }

  void _dispose() {
    _playerController.removeListener(_updateState);
    _hideTimer?.cancel();
  }

  @override
  void didUpdateWidget(oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.active && !widget.active) {
      _dispose();
    }
    if (!oldWidget.active && widget.active) {
      _dispose();
      _initialize();
    }
  }

  @override
  Widget build(BuildContext context) {
    final _w = MediaQuery.of(context).size.width;
    final _h = MediaQuery.of(context).size.height;
    return GestureDetector(
      onTap: _playPause,
      child: Container(
        width: _w,
        height: _h,
        alignment: Alignment.center,
        child: Stack(
          children: [
            if (!_playerController.shouldCheckAllowMobileNetwork)
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Expanded(
                    child: Center(
                      child:
                          // _playerController.isLoading
                          //     ? DSLoadingTheme.merge(
                          //         data: DSLoadingThemeData(
                          //             loadingColor: widget.color),
                          //         child: const DSLoading(),
                          //       )
                          //     :
                          _buildHitArea(),
                    ),
                  ),
                ],
              ),
            if (_playerController.shouldCheckAllowMobileNetwork)
              AliPlayerCenterPlayButton(
                backgroundColor: widget.backgroundColor,
                color: widget.color,
                isFinished: false,
                isPlaying: _playerController.isPlaying,
                show: !_playerController.isPlaying,
                text: '流量播放',
                onPressed: _playerController.allowMobileNetworkAndPlay,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildHitArea() {
    return AliPlayerCenterPlayButton(
      backgroundColor: widget.backgroundColor,
      color: widget.color,
      isFinished: false,
      isPlaying: _playerController.isPlaying,
      show: _pressed && !_playerController.isPlaying,
      onPressed: _playPause,
    );
  }

  Future<void> _initialize() async {
    _playerController.addListener(_updateState);
    _updateState();
  }

  void _playPause() {
    // if (_playerController.isLoading) {
    //   return;
    // }
    _pressed = true;
    final isFinished = _playerController.isPlayCompleted &&
        _playerController.position >= _playerController.duration;
    setState(() {
      if (_playerController.isPlaying) {
        _playerController.pause();
      } else {
        if (isFinished) {
          _playerController.seekTo(Duration.zero, seekTo: true);
        }
        _playerController.play();
      }
    });
  }

  void _updateState() {
    if (!mounted || !widget.active) return;
    setState(() {});
  }
}
