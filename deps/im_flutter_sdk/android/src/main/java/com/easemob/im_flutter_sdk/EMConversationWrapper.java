package com.easemob.im_flutter_sdk;

import androidx.annotation.NonNull;

import com.hyphenate.chat.EMClient;
import com.hyphenate.chat.EMConversation;
import com.hyphenate.chat.EMMessage;

import org.json.JSONException;
import org.json.JSONObject;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

import io.flutter.embedding.engine.plugins.FlutterPlugin;
import io.flutter.plugin.common.MethodCall;
import io.flutter.plugin.common.MethodChannel.Result;

public class EMConversationWrapper extends EMWrapper {

  public EMConversationWrapper() {
    super("em_conversation");
  }

  @Override
  public void onAttachedToEngine(@NonNull FlutterPlugin.FlutterPluginBinding binding) {
    super.onAttachedToEngine(binding);
  }

  @Override
  public void onDetachedFromEngine(@NonNull FlutterPlugin.FlutterPluginBinding binding) {
    super.onDetachedFromEngine(binding);
  }

  @Override
  public void onMethodCall(@NonNull MethodCall call, @NonNull Result result) {
    JSONObject param = (JSONObject) call.arguments;
    try {
      if (EMSDKMethod.getUnreadMsgCount.equals(call.method)) {
        getUnreadMsgCount(param, result);
      } else if (EMSDKMethod.markAllMessagesAsRead.equals(call.method)) {
        markAllMessagesAsRead(param, result);
      } else if (EMSDKMethod.markMessageAsRead.equals(call.method)) {
        markMessageAsRead(param, result);
      } else if (EMSDKMethod.syncConversationExt.equals(call.method)) {
        syncConversationExt(param, result);
      } else if (EMSDKMethod.syncConversationName.equals(call.method)) {
        syncConversationName(param, result);
      } else if (EMSDKMethod.removeMessage.equals(call.method)) {
        removeMessage(param, result);
      } else if (EMSDKMethod.getLatestMessage.equals(call.method)) {
        getLatestMessage(param, result);
      } else if (EMSDKMethod.getLatestMessageFromOthers.equals(call.method)) {
        getLatestMessageFromOthers(param, result);
      } else if (EMSDKMethod.clearAllMessages.equals(call.method)) {
        clearAllMessages(param, result);
      } else if (EMSDKMethod.insertMessage.equals((call.method))) {
        insertMessage(param, result);
      } else if (EMSDKMethod.appendMessage.equals(call.method)) {
        appendMessage(param, result);
      } else if (EMSDKMethod.updateConversationMessage.equals(call.method)) {
        updateConversationMessage(param, result);
      } else if (EMSDKMethod.loadMsgWithId.equals(call.method)) {
        loadMsgWithId(param, result);
      } else if (EMSDKMethod.loadMsgWithStartId.equals(call.method)) {
        loadMsgWithStartId(param, result);
      } else if (EMSDKMethod.loadMsgWithKeywords.equals(call.method)) {
        loadMsgWithKeywords(param, result);
      } else if (EMSDKMethod.loadMsgWithMsgType.equals(call.method)) {
        loadMsgWithMsgType(param, result);
      } else if (EMSDKMethod.loadMsgWithTime.equals(call.method)) {
        loadMsgWithTime(param, result);
      } else {
        super.onMethodCall(call, result);
      }
    } catch (JSONException ignored) {
    }
  }

  private void getUnreadMsgCount(JSONObject params, Result result) throws JSONException {
    EMConversation conversation = conversationWithParam(params);

    asyncRunnable(
        () -> onSuccess(result, EMSDKMethod.getUnreadMsgCount, conversation.getUnreadMsgCount()));
  }

  private void markAllMessagesAsRead(JSONObject params, Result result) throws JSONException {
    EMConversation conversation = conversationWithParam(params);

    asyncRunnable(
        () -> {
          conversation.markAllMessagesAsRead();
          onSuccess(result, EMSDKMethod.markAllMessagesAsRead, true);
        });
  }

  private void markMessageAsRead(JSONObject params, Result result) throws JSONException {
    EMConversation conversation = conversationWithParam(params);
    String msg_id = params.getString("msg_id");

    asyncRunnable(
        () -> {
          conversation.markMessageAsRead(msg_id);
          onSuccess(result, EMSDKMethod.markMessageAsRead, true);
        });
  }

  private void syncConversationName(JSONObject params, Result result) throws JSONException {
    EMConversation conversation = conversationWithParam(params);
    String conName = params.getString("con_name");
    String extField = conversation.getExtField();
    JSONObject jsonObject = new JSONObject();
    if (!extField.isEmpty()) {
      jsonObject = new JSONObject(extField);
    }
    jsonObject.put("con_name", conName);
    String jsonStr = jsonObject.toString();
    conversation.setExtField(jsonStr);
    asyncRunnable(() -> onSuccess(result, EMSDKMethod.syncConversationName, true));
  }

  private void syncConversationExt(JSONObject params, Result result) throws JSONException {
    EMConversation conversation = conversationWithParam(params);
    JSONObject ext = params.getJSONObject("ext");
    String jsonStr = "";
    if (ext.length() != 0) {
      jsonStr = ext.toString();
    }
    conversation.setExtField(jsonStr);

    asyncRunnable(() -> onSuccess(result, EMSDKMethod.syncConversationExt, true));
  }

  private void removeMessage(JSONObject params, Result result) throws JSONException {
    EMConversation conversation = conversationWithParam(params);
    String msg_id = params.getString("msg_id");

    asyncRunnable(
        () -> {
          conversation.removeMessage(msg_id);
          onSuccess(result, EMSDKMethod.removeMessage, true);
        });
  }

  private void getLatestMessage(JSONObject params, Result result) throws JSONException {
    EMConversation conversation = conversationWithParam(params);

    asyncRunnable(
        () -> {
          EMMessage msg = conversation.getLastMessage();
          onSuccess(result, EMSDKMethod.getLatestMessage, EMMessageHelper.toJson(msg));
        });
  }

  private void getLatestMessageFromOthers(JSONObject params, Result result) throws JSONException {
    EMConversation conversation = conversationWithParam(params);

    asyncRunnable(
        () -> {
          EMMessage msg = conversation.getLatestMessageFromOthers();
          onSuccess(result, EMSDKMethod.getLatestMessageFromOthers, EMMessageHelper.toJson(msg));
        });
  }

  private void clearAllMessages(JSONObject params, Result result) throws JSONException {
    EMConversation conversation = conversationWithParam(params);

    asyncRunnable(
        () -> {
          conversation.clearAllMessages();
          onSuccess(result, EMSDKMethod.clearAllMessages, true);
        });
  }

  private void insertMessage(JSONObject params, Result result) throws JSONException {
    EMConversation conversation = conversationWithParam(params);
    JSONObject msg = params.getJSONObject("msg");
    EMMessage message = EMMessageHelper.fromJson(msg);

    asyncRunnable(
        () -> {
          conversation.insertMessage(message);
          onSuccess(result, EMSDKMethod.insertMessage, true);
        });
  }

  private void appendMessage(JSONObject params, Result result) throws JSONException {
    EMConversation conversation = conversationWithParam(params);
    JSONObject msg = params.getJSONObject("msg");
    EMMessage message = EMMessageHelper.fromJson(msg);

    asyncRunnable(
        () -> {
          conversation.appendMessage(message);
          onSuccess(result, EMSDKMethod.appendMessage, true);
        });
  }

  private void updateConversationMessage(JSONObject params, Result result) throws JSONException {
    EMConversation conversation = conversationWithParam(params);
    JSONObject msg = params.getJSONObject("msg");
    EMMessage message = EMMessageHelper.fromJson(msg);

    asyncRunnable(
        () -> {
          conversation.updateMessage(message);
          onSuccess(result, EMSDKMethod.updateConversationMessage, true);
        });
  }

  private void loadMsgWithId(JSONObject params, Result result) throws JSONException {
    String msgId = params.getString("msg_id");
    asyncRunnable(
        () -> {
          EMMessage msg = EMClient.getInstance().chatManager().getMessage(msgId);
          onSuccess(result, EMSDKMethod.loadMsgWithId, EMMessageHelper.toJson(msg));
        });
  }

  private void loadMsgWithStartId(JSONObject params, Result result) throws JSONException {
    EMConversation conversation = conversationWithParam(params);
    String startId = params.getString("startId");
    int pageSize = params.getInt("count");
    asyncRunnable(
        () -> {
          List<EMMessage> msgList = conversation.loadMoreMsgFromDB(startId, pageSize);
          List<Map<String, Object>> messages = new ArrayList<>();
          for (EMMessage msg : msgList) {
            messages.add(EMMessageHelper.toJson(msg));
          }
          onSuccess(result, EMSDKMethod.loadMsgWithStartId, messages);
        });
  }

  private void loadMsgWithKeywords(JSONObject params, Result result) throws JSONException {
    EMConversation conversation = conversationWithParam(params);
    String keywords = params.getString("keywords");
    String sender = params.getString("sender");
    int count = params.getInt("count");
    long timestamp = params.getLong("timestamp");
    EMConversation.EMSearchDirection direction =
        searchDirectionFromString(params.getString("direction"));
    asyncRunnable(
        () -> {
          List<EMMessage> msgList =
              conversation.searchMsgFromDB(keywords, timestamp, count, sender, direction);
          List<Map<String, Object>> messages = new ArrayList<>();
          for (EMMessage msg : msgList) {
            messages.add(EMMessageHelper.toJson(msg));
          }
          onSuccess(result, EMSDKMethod.loadMsgWithKeywords, messages);
        });
  }

  private void loadMsgWithMsgType(JSONObject params, Result result) throws JSONException {
    EMConversation conversation = conversationWithParam(params);
    long timestamp = params.getLong("timestamp");
    String sender = params.getString("sender");
    int count = params.getInt("count");
    EMConversation.EMSearchDirection direction =
        searchDirectionFromString(params.getString("direction"));
    String typeStr = params.getString("type");
    EMMessage.Type type = EMMessage.Type.TXT;
    switch (typeStr) {
      case "txt":
        type = EMMessage.Type.TXT;
        break;
      case "loc":
        type = EMMessage.Type.LOCATION;
        break;
      case "cmd":
        type = EMMessage.Type.CMD;
        break;
      case "custom":
        type = EMMessage.Type.CUSTOM;
        break;
      case "file":
        type = EMMessage.Type.FILE;
        break;
      case "img":
        type = EMMessage.Type.IMAGE;
        break;
      case "video":
        type = EMMessage.Type.VIDEO;
        break;
      case "voice":
        type = EMMessage.Type.VOICE;
        break;
    }

    EMMessage.Type finalType = type;
    asyncRunnable(
        () -> {
          List<EMMessage> msgList =
              conversation.searchMsgFromDB(finalType, timestamp, count, sender, direction);
          List<Map<String, Object>> messages = new ArrayList<>();
          for (EMMessage msg : msgList) {
            messages.add(EMMessageHelper.toJson(msg));
          }
          onSuccess(result, EMSDKMethod.loadMsgWithMsgType, messages);
        });
  }

  private void loadMsgWithTime(JSONObject params, Result result) throws JSONException {
    EMConversation conversation = conversationWithParam(params);
    long startTime = params.getLong("startTime");
    long endTime = params.getLong("endTime");
    int count = params.getInt("count");

    asyncRunnable(
        () -> {
          List<EMMessage> msgList = conversation.searchMsgFromDB(startTime, endTime, count);
          List<Map<String, Object>> messages = new ArrayList<>();
          for (EMMessage msg : msgList) {
            messages.add(EMMessageHelper.toJson(msg));
          }
          onSuccess(result, EMSDKMethod.loadMsgWithTime, messages);
        });
  }

  private EMConversation conversationWithParam(JSONObject params) throws JSONException {
    String con_id = params.getString("con_id");
    EMConversation.EMConversationType type =
        EMConversationHelper.typeFromInt(params.getInt("type"));
    return EMClient.getInstance().chatManager().getConversation(con_id, type, true);
  }

  private EMConversation.EMSearchDirection searchDirectionFromString(String direction) {
    return direction.equals("up")
        ? EMConversation.EMSearchDirection.UP
        : EMConversation.EMSearchDirection.DOWN;
  }
}
