import 'dart:ui';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/im/controllers/chat_detail_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/im/widgets/voice_recorder.dart';
import 'package:com_weclubbing_vicpalm/widgets/special_text/emoji_text.dart';
import 'package:com_weclubbing_vicpalm/widgets/special_text/special_text_span_builder.dart';
import 'package:extended_text_field/extended_text_field.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';
import 'package:weclubbing_storage/weclubbing_storage.dart';

const _cacheKeyboardHeightKey = 'IM_CACHE_KEYBOARD_HEIGHT_KEY';
const _defaultDuration = Duration(milliseconds: 150);

/// 聊天详情发送组件
class IMChatSendWidget extends StatefulWidget {
  ///
  const IMChatSendWidget({Key? key}) : super(key: key);

  @override
  IMChatSendWidgetState createState() => IMChatSendWidgetState();
}

///
class IMChatSendWidgetState extends State<IMChatSendWidget>
    with WidgetsBindingObserver {
  final _chatDetailController = Get.find<IMChatDetailController>();

  final _textFieldKey = UniqueKey();
  final _voicedKey = UniqueKey();

  // 延迟加载
  bool _isInit = false;

  // 从缓存获取键盘高度
  double _cacheKeyboardHeight = 0.0.fromCache(_cacheKeyboardHeightKey);
  final double _emojiPanelHeight = 250;
  final double _morePanelHeight = 250;
  double _animationCurrentHeight = 0;

  bool _focus = false;
  bool _pressButton = false;
  bool _keyboardVisible = false;
  bool _voiceVisible = false;
  bool _emojiVisible = false;
  bool _moreVisible = false;
  bool _sendVisible = false;

  ///
  bool get panelVisible => _emojiVisible || _moreVisible || _keyboardVisible;

  @override
  void initState() {
    WidgetsBinding.instance!.addObserver(this);
    _chatDetailController.sendState = this;
    _chatDetailController.focusNode.addListener(_handleFocus);
    super.initState();
    // 延迟加载
    WidgetsBinding.instance!.addPostFrameCallback((timeStamp) {
      Future<void>.delayed(const Duration(milliseconds: 500)).then((value) {
        setState(() {
          _isInit = true;
        });
      });
    });
  }

  @override
  void didChangeMetrics() {
    WidgetsBinding.instance!.addPostFrameCallback((_) {
      _handleKeyboard();
    });
    super.didChangeMetrics();
  }

  @override
  void dispose() {
    WidgetsBinding.instance!.removeObserver(this);
    _chatDetailController.sendState = null;
    _chatDetailController.focusNode.removeListener(_handleFocus);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: CustomTheme.gray_4,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 8),
            constraints: const BoxConstraints(minHeight: 48),
            decoration: const BoxDecoration(
              border: Border.symmetric(
                horizontal: BorderSide(
                  width: CustomTheme.borderWidthHairline,
                  color: CustomTheme.gray_3,
                ),
              ),
            ),
            child: DSButtonTheme.merge(
              data: const DSButtonThemeData(
                buttonNormalTypeBackgroundColor: Colors.transparent,
                buttonMediumSizePaddingHorizontal: 0,
                buttonMediumSizePaddingVertical: 0,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  DSButton(
                    onPress: _showVoice,
                    child: const SizedBox(
                      width: 32,
                      height: 32,
                      child: DSIcon(
                        size: 30,
                        icon: WBIcons.icon_chat_share,
                      ),
                    ),
                  ),
                  const SizedBox(
                    width: 8,
                    height: 32,
                  ),
                  Expanded(
                    child: IndexedStack(
                      index: _voiceVisible ? 1 : 0,
                      children: [
                        _getTextField(),
                        _getVoiceField(),
                      ],
                    ),
                  ),
                  const SizedBox(
                    width: 8,
                    height: 32,
                  ),
                  DSButton(
                    onPress: _showEmoji,
                    child: const SizedBox(
                      width: 48,
                      height: 36,
                      child: DSIcon(
                        size: 30,
                        icon: WBIcons.icon_emoji_pack,
                      ),
                    ),
                  ),
                  Offstage(
                    offstage: _sendVisible && !_voiceVisible,
                    child: DSButton(
                      onPress: _showMore,
                      child: const SizedBox(
                        width: 32,
                        height: 32,
                        child: DSIcon(
                          size: 30,
                          icon: WBIcons.icon_add_to,
                        ),
                      ),
                    ),
                  ),
                  Offstage(
                    offstage: !_sendVisible || _voiceVisible,
                    child: DSButtonTheme.merge(
                      data: const DSButtonThemeData(
                        buttonMediumSizePaddingHorizontal: 12,
                        buttonMediumSizePaddingVertical: 4,
                      ),
                      child: DSButton(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4)),
                        type: DSButtonType.primary,
                        round: false,
                        onPress: _handleSend,
                        text: '发送',
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
          if (_isInit) _getPanel(),
        ],
      ),
    );
  }

  Widget _getTextField() {
    // TextField
    return ExtendedTextField(
      key: _textFieldKey,
      focusNode: _chatDetailController.focusNode,
      controller: _chatDetailController.textController,
      style: CustomTheme.title3,
      textAlignVertical: TextAlignVertical.center,
      selectionWidthStyle: BoxWidthStyle.max,
      selectionHeightStyle: BoxHeightStyle.max,
      minLines: 1,
      maxLines: 5,
      textInputAction: TextInputAction.send,
      keyboardType: TextInputType.multiline,
      decoration: const InputDecoration(
        isDense: true,
        filled: true,
        fillColor: CustomTheme.white,
        contentPadding: EdgeInsets.all(5),
        border: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.all(Radius.circular(8)),
        ),
      ),
      selectionControls: _chatDetailController.textSelectionControls,
      specialTextSpanBuilder:
          CustomSpecialTextSpanBuilder.defaultCustomSpecialTextSpanBuilder,
      onChanged: _handleTextChanged,
    );
  }

  Widget _getVoiceField() {
    return Container(
      key: _voicedKey,
      height: 32,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.all(Radius.circular(8)),
      ),
      clipBehavior: Clip.hardEdge,
      child: IMVoiceRecorder(
        onStartRecord: _handleStartRecord,
        onStopRecord: _handleStopRecord,
        onCancelRecord: _handleCancelRecord,
        height: 32,
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(8)),
        ),
        margin: EdgeInsets.zero,
      ),
    );
  }

  Widget _getPanel() {
    final _safeHeight = MediaQuery.of(context).padding.bottom;
    if (_safeHeight != 0 && _animationCurrentHeight == 0) {
      _animationCurrentHeight = _safeHeight;
    }
    int _index = 0;
    if (_emojiVisible) {
      _index = 1;
    }
    if (_moreVisible) {
      _index = 2;
    }
    return DSGridTheme.merge(
      data: const DSGridThemeData(
        itemContentBackgroundColor: CustomTheme.gray_4,
        itemContentPadding: EdgeInsets.zero,
      ),
      child: AnimatedContainer(
        duration: _defaultDuration,
        width: double.infinity,
        height: _animationCurrentHeight,
        child: IndexedStack(
          index: _index,
          children: [
            const SizedBox.shrink(),
            _getEmojiPanel(),
            _getMorePanel(),
          ],
        ),
      ),
    );
  }

  Widget _getEmojiPanel() {
    final _width = MediaQuery.of(context).size.width;
    const _columns = 8;
    final _columnSize = _width / _columns;
    final _itemSize = _columnSize - 24;
    final _items = <DSGridItem>[];
    for (final i in EmojiUtil().emojiFilePathMap.keys) {
      _items.add(
        DSGridItem(
          iconWidget: Image.asset(
            EmojiUtil().emojiFilePathMap[i]!,
            width: _itemSize,
            height: _itemSize,
            fit: BoxFit.cover,
          ),
          onPress: () => _handlePressEmoji(i),
        ),
      );
    }
    return Container(
      constraints: BoxConstraints(
        minWidth: double.infinity,
        maxHeight: _animationCurrentHeight,
      ),
      child: Stack(
        alignment: Alignment.bottomRight,
        children: [
          SingleChildScrollView(
            child: DSGrid(
              square: true,
              columnNum: _columns,
              children: _items,
            ),
          ),
          DSButtonTheme.merge(
            data: const DSButtonThemeData(
              buttonNormalTypeBackgroundColor: CustomTheme.white,
              buttonMediumSizePaddingHorizontal: 0,
              buttonMediumSizePaddingVertical: 0,
            ),
            child: DSButton(
              round: false,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4)),
              onPress: _manualDelete,
              child: SizedBox(
                width: _columnSize,
                height: _columnSize,
                child: DSIcon(
                  icon: WBIcons.icon_delete,
                  size: _columnSize - 12,
                  color: CustomTheme.secondary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _getMorePanel() {
    return Container(
      constraints: BoxConstraints(
        minWidth: double.infinity,
        maxHeight: _animationCurrentHeight,
      ),
      child: DSGrid(
        children: [
          DSGridItem(text: '相册', onPress: _pickAndSendAssets),
          DSGridItem(
            text: '拍摄',
            onPress: _pickFromCameraAndSendAsset,
          ),
        ],
      ),
    );
  }

  void _handleTextChanged(String text) {
    if (text.isNotEmpty) {
      if (!_sendVisible) {
        _sendVisible = true;
        setState(() {});
      }
    } else {
      if (_sendVisible) {
        _sendVisible = false;
        setState(() {});
      }
    }
  }

  void _handleSend() {
    DebounceHelper.debounce('im_send_message', () {
      _chatDetailController
          .sendTextMessage(_chatDetailController.textController.text);
      _chatDetailController.textController.clear();
      _sendVisible = false;
      setState(() {});
    });
  }

  void _handleFocus() {
    _focus = _chatDetailController.focusNode.hasFocus;
  }

  void _handleKeyboard() {
    final _keyboardHeight = MediaQuery.of(context).viewInsets.bottom;
    _keyboardVisible = _keyboardHeight != 0;
    if (_keyboardVisible) {
      if (_cacheKeyboardHeight != _keyboardHeight) {
        _cacheKeyboardHeight = _keyboardHeight;
        // 缓存键盘高度
        _cacheKeyboardHeight.toCache(_cacheKeyboardHeightKey);
      }
      _voiceVisible = false;
      _emojiVisible = false;
      _moreVisible = false;
      _animationCurrentHeight = _keyboardHeight;
      _chatDetailController.scrollToFirst();
      setState(() {});
    } else if (!_keyboardVisible &&
        !_voiceVisible &&
        !_emojiVisible &&
        !_moreVisible &&
        !_pressButton &&
        _focus) {
      _animationCurrentHeight = MediaQuery.of(context).padding.bottom;
      setState(() {});
    }
  }

  void _showVoice() {
    if (!_voiceVisible) {
      _keyboardVisible = false;
      _voiceVisible = true;
      _emojiVisible = false;
      _moreVisible = false;
      _chatDetailController.focusNode.unfocus();
      _animationCurrentHeight = MediaQuery.of(context).padding.bottom;
    } else {
      _voiceVisible = false;
      _chatDetailController.focusNode.requestFocus();
      if (_cacheKeyboardHeight > 0) {
        _animationCurrentHeight = _cacheKeyboardHeight;
      }
    }
    _pressButton = true;
    setState(() {
      _pressButton = false;
    });
  }

  void _showEmoji() {
    if (!_emojiVisible) {
      _keyboardVisible = false;
      _voiceVisible = false;
      _emojiVisible = true;
      _moreVisible = false;
      _chatDetailController.focusNode.unfocus();
      // 是否键盘高度，否则使用默认高度
      if (_cacheKeyboardHeight > 200) {
        _animationCurrentHeight = _cacheKeyboardHeight;
      } else {
        _animationCurrentHeight = _emojiPanelHeight;
      }
      _chatDetailController.scrollToFirst();
    } else {
      _emojiVisible = false;
      _chatDetailController.focusNode.requestFocus();
      if (_cacheKeyboardHeight > 0) {
        _animationCurrentHeight = _cacheKeyboardHeight;
      }
    }
    _pressButton = true;
    setState(() {
      _pressButton = false;
    });
  }

  void _showMore() {
    if (!_moreVisible) {
      _keyboardVisible = false;
      _emojiVisible = false;
      _moreVisible = true;
      _chatDetailController.focusNode.unfocus();
      // 是否键盘高度，否则使用默认高度
      if (_cacheKeyboardHeight > 200) {
        _animationCurrentHeight = _cacheKeyboardHeight;
      } else {
        _animationCurrentHeight = _morePanelHeight;
      }
      _chatDetailController.scrollToFirst();
    } else {
      _moreVisible = false;
      _chatDetailController.focusNode.requestFocus();
      if (_cacheKeyboardHeight > 0) {
        _animationCurrentHeight = _cacheKeyboardHeight;
      }
    }
    _pressButton = true;
    setState(() {
      _pressButton = false;
    });
  }

  void _handlePressEmoji(String key) {
    if (EmojiUtil().emojiMap.containsKey(key)) {
      final _emojiValue = EmojiUtil().emojiMap[key]!;
      _insertText(_emojiValue);
      _handleTextChanged(_chatDetailController.textController.text);
    }
  }

  void _insertText(String text) {
    final TextEditingValue _value = _chatDetailController.textController.value;
    final int _start = _value.selection.baseOffset;
    int _end = _value.selection.extentOffset;
    if (_value.selection.isValid) {
      String newText = '';
      if (_value.selection.isCollapsed) {
        if (_end > 0) {
          newText += _value.text.substring(0, _end);
        }
        newText += text;
        if (_value.text.length > _end) {
          newText += _value.text.substring(_end, _value.text.length);
        }
      } else {
        newText = _value.text.replaceRange(_start, _end, text);
        _end = _start;
      }
      _chatDetailController.textController.value = _value.copyWith(
        text: newText,
        selection: _value.selection.copyWith(
          baseOffset: _end + text.length,
          extentOffset: _end + text.length,
        ),
      );
    } else {
      final _text = _value.text + text;
      _chatDetailController.textController.value = TextEditingValue(
        text: _text,
        selection: TextSelection.fromPosition(
          TextPosition(offset: _text.length),
        ),
      );
    }
  }

  void _manualDelete() {
    // delete by code
    final TextEditingValue _value = _chatDetailController.textController.value;
    final TextSelection selection = _value.selection;
    if (!selection.isValid) {
      return;
    }
    TextEditingValue value;
    final String actualText = _value.text;
    if (selection.isCollapsed && selection.start == 0) {
      return;
    }
    final int start =
        selection.isCollapsed ? selection.start - 1 : selection.start;
    final int end = selection.end;
    value = TextEditingValue(
      text: actualText.replaceRange(start, end, ''),
      selection: TextSelection.collapsed(offset: start),
    );
    final TextSpan oldTextSpan = CustomSpecialTextSpanBuilder
        .defaultCustomSpecialTextSpanBuilder
        .build(_value.text);
    value = handleSpecialTextSpanDelete(value, _value, oldTextSpan, null);
    _chatDetailController.textController.value = value;
    _handleTextChanged(_chatDetailController.textController.text);
  }

  ///
  void hidePanel() {
    if (panelVisible) {
      _keyboardVisible = false;
      _emojiVisible = false;
      _moreVisible = false;
      _chatDetailController.focusNode.unfocus();
      _animationCurrentHeight = MediaQuery.of(context).padding.bottom;
      setState(() {});
    }
  }

  ///
  void hideKeyboard() {
    _chatDetailController.focusNode.unfocus();
    if (_keyboardVisible) {
      _animationCurrentHeight = MediaQuery.of(context).padding.bottom;
      setState(() {});
    }
  }

  void _handleStartRecord() {}

  void _handleStopRecord(String path, double time) {
    debugPrint("record path: $path time:${time.toString()} ");
    DebounceHelper.debounce('im_send_voice', () {
      _chatDetailController.sendVoiceMessage(path, time);
    });
  }

  void _handleCancelRecord() {}

  void _pickAndSendAssets() {
    DebounceHelper.debounce('im_pick_and_send_assets', () async {
      final _success = await _chatDetailController.pickAndSendAssets();
      if (_success) {
        hidePanel();
      }
    });
  }

  void _pickFromCameraAndSendAsset() {
    DebounceHelper.debounce('im_pick_from_camera_and_send_asset', () async {
      final _success = await _chatDetailController.pickFromCameraAndSendAsset();
      if (_success) {
        hidePanel();
      }
    });
  }
}
