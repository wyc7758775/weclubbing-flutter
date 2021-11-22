import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

import '../ali_player.dart';
import '../ali_player_controller.dart';
import '../widgets/animated_play_pause.dart';
import '../widgets/center_play_button.dart';

///
class AliPlayerControls extends StatefulWidget {
  ///
  const AliPlayerControls({
    this.backgroundColor = const Color(0x265ABDFF),
    this.color = Colors.white,
    Key? key,
  }) : super(key: key);

  ///
  final Color backgroundColor;

  ///
  final Color color;

  @override
  State<StatefulWidget> createState() {
    return _AliPlayerControlsState();
  }
}

class _AliPlayerControlsState extends State<AliPlayerControls>
    with SingleTickerProviderStateMixin {
  final marginSize = 5.0;
  bool _showControlsOnInitialize = false;
  Timer? _hideTimer;
  bool _dragging = false;

  ///
  AliPlayerController get playerController => _playerController!;
  AliPlayerController? _playerController;

  ///
  AliPlayer get parent => _parent!;
  AliPlayer? _parent;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _dispose();
    super.dispose();
  }

  void _dispose() {
    playerController.removeListener(_updateState);
    _hideTimer?.cancel();
  }

  @override
  void didChangeDependencies() {
    final _oldController = _playerController;
    _playerController = AliPlayerController.of(context);
    if (_oldController != _playerController) {
      _parent = AliPlayer.of(context);
      _dispose();
      _initialize();
    }
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    if (playerController.hasError &&
        !playerController.isPlaying &&
        !playerController.isLoading) {
      return parent.errorBuilder != null
          ? parent.errorBuilder!(context, playerController.error)
          : Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  DSText(
                    data: playerController.error,
                    style: TextStyle(color: widget.color),
                  ),
                  const SizedBox(height: 16),
                  DSButtonTheme.merge(
                    data: DSButtonThemeData(
                      buttonNormalTypeBackgroundColor: widget.color,
                    ),
                    child: DSButton(
                      text: '重试',
                      onPress: playerController.reload,
                    ),
                  )
                ],
              ),
            );
    }
    final backgroundColor = widget.backgroundColor;
    final iconColor = widget.color;
    final orientation = MediaQuery.of(context).orientation;
    final barHeight = orientation == Orientation.portrait ? 40.0 : 56.0;
    return GestureDetector(
      onTap: playerController.isLoading || !playerController.showControls
          ? null
          : () => _playPause(),
      child: AbsorbPointer(
        absorbing: playerController.isLoading || playerController.showControls,
        child: Stack(
          children: [
            if (!playerController.isInitialized ||
                !playerController.isPrepared ||
                playerController.position.inMilliseconds == 0)
              if (parent.firstFrame != null)
                parent.firstFrame!
              else if (parent.firstFrameImage != null)
                DSImage.network(
                  parent.firstFrameImage!,
                  width: double.infinity,
                  height: double.infinity,
                ),
            if (!playerController.shouldCheckAllowMobileNetwork)
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Expanded(
                    child: Center(
                      child: playerController.isLoading
                          ? DSLoadingTheme.merge(
                              data: DSLoadingThemeData(
                                  loadingColor: widget.color),
                              child: const DSLoading(),
                            )
                          : _buildHitArea(),
                    ),
                  ),
                  if (parent.showControlsBottomBar)
                    _buildBottomBar(backgroundColor, iconColor, barHeight),
                ],
              ),
            if (playerController.shouldCheckAllowMobileNetwork)
              AliPlayerCenterPlayButton(
                backgroundColor: widget.backgroundColor,
                color: widget.color,
                isFinished: false,
                isPlaying: playerController.isPlaying,
                show: !playerController.isPlaying && !_dragging,
                text: '流量播放',
                onPressed: playerController.allowMobileNetworkAndPlay,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomBar(
    Color backgroundColor,
    Color iconColor,
    double barHeight,
  ) {
    return SafeArea(
      bottom: playerController.isFullScreen,
      child: AnimatedOpacity(
        opacity: playerController.showControls ? 0.0 : 1.0,
        duration: const Duration(milliseconds: 150),
        child: Container(
          color: Colors.transparent,
          alignment: Alignment.bottomCenter,
          child: Container(
            height: barHeight,
            color: backgroundColor,
            child: parent.isLive
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      _buildPlayPause(iconColor, barHeight),
                    ],
                  )
                : Row(
                    children: <Widget>[
                      _buildPlayPause(iconColor, barHeight),
                      _buildPosition(iconColor),
                      _buildProgressBar(),
                      _buildRemaining(iconColor),
                      if (parent.allowFullScreen)
                        _buildExpandButton(
                            backgroundColor, iconColor, barHeight),
                    ],
                  ),
          ),
        ),
      ),
    );
  }

  GestureDetector _buildExpandButton(
    Color backgroundColor,
    Color iconColor,
    double barHeight,
  ) {
    return GestureDetector(
      onTap: _toggleFullscreen,
      child: Container(
        height: barHeight,
        padding: const EdgeInsets.only(
          left: 6.0,
          right: 8.0,
        ),
        margin: const EdgeInsets.only(
          right: 8.0,
        ),
        child: Center(
          child: Icon(
            playerController.isFullScreen
                ? Icons.fullscreen_exit
                : Icons.fullscreen,
            color: iconColor,
            size: 24,
          ),
        ),
      ),
    );
  }

  Widget _buildHitArea() {
    final bool isFinished = playerController.isInitialized &&
        playerController.isPlayCompleted &&
        playerController.duration.inMilliseconds > 0 &&
        playerController.position >= playerController.duration;
    return GestureDetector(
      onTap: playerController.isLoading ? null : () => _playPause(),
      child: AliPlayerCenterPlayButton(
        backgroundColor: widget.backgroundColor,
        color: widget.color,
        isFinished: isFinished,
        isPlaying: playerController.isPlaying,
        show: !playerController.showControls &&
            !playerController.isLoading &&
            !_dragging,
        onPressed: _playPause,
      ),
    );
  }

  GestureDetector _buildPlayPause(Color iconColor, double barHeight) {
    return GestureDetector(
      onTap: _playPause,
      child: Container(
        height: barHeight,
        color: Colors.transparent,
        padding: const EdgeInsets.only(
          left: 6.0,
          right: 6.0,
        ),
        child: AliPlayerAnimatedPlayPause(
          color: widget.color,
          size: 24,
          playing: playerController.isPlaying,
        ),
      ),
    );
  }

  Widget _buildPosition(Color iconColor) {
    final position = playerController.position;
    return SizedBox(
      width: 42,
      child: Text(
        formatDuration(position),
        style: TextStyle(
          color: iconColor,
          fontSize: 12.0,
        ),
      ),
    );
  }

  Widget _buildRemaining(Color iconColor) {
    return SizedBox(
      width: 42,
      child: Text(
        formatDuration(playerController.duration),
        style: TextStyle(color: iconColor, fontSize: 12.0),
      ),
    );
  }

  Widget _buildProgressBar() {
    final _position = playerController.position.inMilliseconds.toDouble();
    final _value = _position >= 0 ? _position : 0.0;
    final _duration = playerController.duration.inMilliseconds.toDouble();
    final _max = _duration > _value ? _duration : _value + 1;
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.only(right: 12.0),
        child: DSSlider(
          value: _value,
          max: _max,
          onChangeStart: (double newValue) {
            if (!playerController.isInitialized) {
              return;
            }
            if (playerController.isPlaying) {
              playerController.pause();
            }
            setState(() {
              _dragging = true;
            });
            _hideTimer?.cancel();
          },
          onChanged: (double newValue) {
            playerController.seekTo(Duration(milliseconds: newValue.toInt()));
          },
          onChangeEnd: (double newValue) {
            playerController.seekTo(Duration(milliseconds: newValue.toInt()),
                seekTo: true);
            if (!playerController.isPlaying) {
              playerController.play();
            }
            setState(() {
              _dragging = false;
            });
            _showAndStartHideTimer();
          },
        ),
      ),
    );
  }

  Future<void> _initialize() async {
    playerController.addListener(_updateState);
    _updateState();
    if (!_showControlsOnInitialize &&
        !playerController.isFullScreen &&
        parent.showControlsOnInitialize) {
      _showAndStartHideTimer();
    }
    _showControlsOnInitialize = true;
  }

  void _toggleFullscreen() {
    playerController.toggleFullScreen();
    if (playerController.isPlaying) {
      _showAndStartHideTimer();
    }
  }

  void _playPause() {
    final isFinished = playerController.isPlayCompleted &&
        playerController.position >= playerController.duration;
    setState(() {
      if (playerController.isPlaying) {
        _showAndCancelHideTimer();
        playerController.pause();
      } else {
        _showAndStartHideTimer();
        if (isFinished) {
          playerController.seekTo(Duration.zero, seekTo: true);
        }
        playerController.play();
      }
    });
  }

  void _showAndStartHideTimer() {
    _showAndCancelHideTimer();
    _startHideTimer();
  }

  void _showAndCancelHideTimer() {
    _hideTimer?.cancel();
    playerController.setShowControls(value: false);
  }

  void _startHideTimer() {
    _hideTimer?.cancel();
    _hideTimer = Timer(const Duration(seconds: 3), () {
      playerController.setShowControls(value: true);
    });
  }

  void _updateState() {
    if (!mounted) return;
    setState(() {
      final isFinished = playerController.isPlayCompleted &&
          playerController.position >= playerController.duration;
      if (isFinished &&
          !playerController.isLoading &&
          !playerController.looping) {
        _showAndCancelHideTimer();
        playerController.seekTo(Duration.zero, seekTo: true);
      }
    });
  }

  ///
  String formatDuration(Duration position) {
    final ms = position.inMilliseconds;

    int seconds = ms ~/ 1000;
    final int hours = seconds ~/ 3600;
    seconds = seconds % 3600;
    final minutes = seconds ~/ 60;
    seconds = seconds % 60;

    final hoursString = hours >= 10
        ? '$hours'
        : hours == 0
            ? '00'
            : '0$hours';

    final minutesString = minutes >= 10
        ? '$minutes'
        : minutes == 0
            ? '00'
            : '0$minutes';

    final secondsString = seconds >= 10
        ? '$seconds'
        : seconds == 0
            ? '00'
            : '0$seconds';

    final formattedTime =
        '${hoursString == '00' ? '' : '$hoursString:'}$minutesString:$secondsString';

    return formattedTime;
  }
}
