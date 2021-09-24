import 'dart:async';

import 'package:flutter/material.dart';

///
enum DSTooltipControllerAction {
  ///
  none,

  ///
  show,

  ///
  hide,
}

///
class DSTooltipControllerState {
  ///
  final AnimationStatus status;

  ///
  final DSTooltipControllerAction action;

  ///
  final Completer<void>? completer;

  ///
  final bool immediately;

  ///
  const DSTooltipControllerState({
    required this.status,
    required this.action,
    required this.completer,
    required this.immediately,
  });

  ///
  factory DSTooltipControllerState.empty() {
    return const DSTooltipControllerState(
      status: AnimationStatus.dismissed,
      action: DSTooltipControllerAction.none,
      completer: null,
      immediately: false,
    );
  }

  ///
  DSTooltipControllerState copyWith({
    AnimationStatus? status,
    DSTooltipControllerAction? action,
    Completer<void>? completer,
    bool? immediately,

    /// You cannot set something to null using a copyWith constructor. `Freezed`
    /// gets around this limitation but I rather not depend on it for that small
    /// reason.
    bool setCompleterToNull = false,
  }) {
    return DSTooltipControllerState(
      status: status ?? this.status,
      action: action ?? this.action,
      immediately: immediately ?? this.immediately,
      completer: setCompleterToNull ? null : completer ?? this.completer,
    );
  }
}

/// This controller provides basic controls over the Tooltip widget.
class DSTooltipController extends ValueNotifier<DSTooltipControllerState> {
  ///
  DSTooltipController({DSTooltipControllerState? value})
      : super(value ?? DSTooltipControllerState.empty());

  ///
  bool get isShowing => value.status == AnimationStatus.completed;

  ///
  bool get isHidden => value.status == AnimationStatus.dismissed;

  ///
  bool get isAnimating =>
      value.status == AnimationStatus.forward ||
      value.status == AnimationStatus.reverse;

  /// Shows the tooltip. Completes when the tooltip is fully visible.
  Future<void> showTooltip({bool immediately = false}) async {
    if (value.action == DSTooltipControllerAction.show) return;

    final completer = Completer<void>();

    value = value.copyWith(
      action: DSTooltipControllerAction.show,
      completer: completer,
      immediately: immediately,
    );

    return completer.future;
  }

  /// Hides the tooltip. Completes when the tooltip is fully hidden.
  Future<void> hideTooltip({bool immediately = false}) async {
    if (value.action == DSTooltipControllerAction.hide) return;

    final completer = Completer<void>();

    value = value.copyWith(
      action: DSTooltipControllerAction.hide,
      completer: completer,
      immediately: immediately,
    );

    return completer.future;
  }
}
