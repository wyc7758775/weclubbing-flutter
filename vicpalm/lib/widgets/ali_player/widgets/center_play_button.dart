import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

import 'animated_play_pause.dart';

///
class AliPlayerCenterPlayButton extends StatelessWidget {
  ///
  const AliPlayerCenterPlayButton({
    Key? key,
    required this.backgroundColor,
    required this.color,
    required this.show,
    required this.isPlaying,
    required this.isFinished,
    this.text,
    this.onPressed,
  }) : super(key: key);

  ///
  final Color backgroundColor;

  ///
  final Color color;

  ///
  final bool show;

  ///
  final bool isPlaying;

  ///
  final bool isFinished;

  ///
  final String? text;

  ///
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.transparent,
      child: Center(
        child: AnimatedOpacity(
          opacity: show ? 1.0 : 0.0,
          duration: const Duration(milliseconds: 300),
          child: GestureDetector(
            onTap: onPressed,
            child: Container(
              padding: const EdgeInsets.all(4.0),
              decoration: BoxDecoration(
                color: Colors.white12,
                borderRadius: BorderRadius.circular(8),
              ),
              constraints: const BoxConstraints(minWidth: 42, maxHeight: 42),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (isFinished)
                    Icon(Icons.replay, color: color, size: 24)
                  else
                    AliPlayerAnimatedPlayPause(
                        color: color, size: 24, playing: isPlaying),
                  if (text != null) ...[
                    const SizedBox(width: 4),
                    DSText(data: text, style: TextStyle(color: color)),
                    const SizedBox(width: 8),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
