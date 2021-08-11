package com.easemob.im_flutter_sdk;

import androidx.annotation.NonNull;

import com.hyphenate.EMConversationListener;
import com.hyphenate.EMMessageListener;
import com.hyphenate.chat.EMClient;
import com.hyphenate.chat.EMConversation;
import com.hyphenate.chat.EMConversation.EMConversationType;
import com.hyphenate.chat.EMConversation.EMSearchDirection;
import com.hyphenate.chat.EMCursorResult;
import com.hyphenate.chat.EMMessage;
import com.hyphenate.exceptions.HyphenateException;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import io.flutter.embedding.engine.plugins.FlutterPlugin;
import io.flutter.plugin.common.JSONMethodCodec;
import io.flutter.plugin.common.MethodCall;
import io.flutter.plugin.common.MethodChannel;
import io.flutter.plugin.common.MethodChannel.Result;

public class EMChatManagerWrapper extends EMWrapper {
  private MethodChannel messageChannel;

  private EMMessageListener messageListener;

  private EMConversationListener conversationListener;

  public EMChatManagerWrapper() {
    super("em_chat_manager");
  }

  @Override
  public void onAttachedToEngine(@NonNull FlutterPlugin.FlutterPluginBinding binding) {
    super.onAttachedToEngine(binding);
    messageChannel =
        new MethodChannel(
            binding.getBinaryMessenger(), CHANNEL_PREFIX + "em_message", JSONMethodCodec.INSTANCE);
    setListener();
    registerListener();
  }

  @Override
  public void onDetachedFromEngine(@NonNull FlutterPlugin.FlutterPluginBinding binding) {
    super.onDetachedFromEngine(binding);
    messageChannel = null;
    unregisterListener();
    unsetListener();
  }

  @Override
  public void onMethodCall(@NonNull MethodCall call, @NonNull Result result) {
    JSONObject param = (JSONObject) call.arguments;
    try {
      if (EMSDKMethod.sendMessage.equals(call.method)) {
        sendMessage(param, result);
      } else if (EMSDKMethod.resendMessage.equals(call.method)) {
        resendMessage(param, result);
      } else if (EMSDKMethod.ackMessageRead.equals(call.method)) {
        ackMessageRead(param, result);
      } else if (EMSDKMethod.ackConversationRead.equals(call.method)) {
        ackConversationRead(param, result);
      } else if (EMSDKMethod.recallMessage.equals(call.method)) {
        recallMessage(param, result);
      } else if (EMSDKMethod.getConversation.equals(call.method)) {
        getConversation(param, result);
      } else if (EMSDKMethod.markAllChatMsgAsRead.equals(call.method)) {
        markAllChatMsgAsRead(result);
      } else if (EMSDKMethod.getUnreadMessageCount.equals(call.method)) {
        getUnreadMessageCount(result);
      } else if (EMSDKMethod.updateChatMessage.equals(call.method)) {
        updateChatMessage(param, result);
      } else if (EMSDKMethod.downloadAttachment.equals(call.method)) {
        downloadAttachment(param, result);
      } else if (EMSDKMethod.downloadThumbnail.equals(call.method)) {
        downloadThumbnail(param, result);
      } else if (EMSDKMethod.importMessages.equals(call.method)) {
        importMessages(param, result);
      } else if (EMSDKMethod.loadAllConversations.equals(call.method)) {
        loadAllConversations(result);
      } else if (EMSDKMethod.getConversationsFromServer.equals(call.method)) {
        getConversationsFromServer(result);
      } else if (EMSDKMethod.deleteConversation.equals(call.method)) {
        deleteConversation(param, result);
      } else if (EMSDKMethod.fetchHistoryMessages.equals(call.method)) {
        fetchHistoryMessages(param, result);
      } else if (EMSDKMethod.searchChatMsgFromDB.equals(call.method)) {
        searchChatMsgFromDB(param, result);
      } else if (EMSDKMethod.getMessage.equals(call.method)) {
        getMessage(param, result);
      } else {
        super.onMethodCall(call, result);
      }
    } catch (JSONException ignored) {

    }
  }

  private void  sendMessage(JSONObject param, Result result) throws JSONException {
    final EMMessage msg = EMMessageHelper.fromJson(param);
    msg.setMessageStatusCallback(
        new EMWrapperCallBack(result, EMSDKMethod.sendMessage, null) {
          @Override
          public void onSuccess() {
            post(
                () -> {
                  Map<String, Object> map = new HashMap<>();
                  map.put("message", EMMessageHelper.toJson(msg));
                  map.put("localTime", msg.localTime());
                  messageChannel.invokeMethod(EMSDKMethod.onMessageSuccess, map);
                });
          }

          @Override
          public void onProgress(int progress, String status) {
            post(
                () -> {
                  Map<String, Object> map = new HashMap<>();
                  map.put("progress", progress);
                  map.put("localTime", msg.localTime());
                  messageChannel.invokeMethod(EMSDKMethod.onMessageProgressUpdate, map);
                });
          }

          @Override
          public void onError(int code, String desc) {
            Map<String, Object> data = new HashMap<>();
            data.put("code", code);
            data.put("description", desc);
            post(
                () -> {
                  Map<String, Object> map = new HashMap<>();
                  map.put("message", EMMessageHelper.toJson(msg));
                  map.put("localTime", msg.localTime());
                  map.put("error", data);
                  messageChannel.invokeMethod(EMSDKMethod.onMessageError, map);
                });
          }
        });
    asyncRunnable(
        () -> {
          EMClient.getInstance().chatManager().sendMessage(msg);
          onSuccess(result, EMSDKMethod.sendMessage, EMMessageHelper.toJson(msg));
        });
  }

  private void resendMessage(JSONObject param, Result result) throws JSONException {
    EMMessage tempMsg = EMMessageHelper.fromJson(param);
    EMMessage msg = EMClient.getInstance().chatManager().getMessage(tempMsg.getMsgId());
    if (msg == null) {
      msg = tempMsg;
    }
    msg.setStatus(EMMessage.Status.CREATE);
    EMMessage finalMsg = msg;
    finalMsg.setMessageStatusCallback(
        new EMWrapperCallBack(result, EMSDKMethod.resendMessage, null) {
          @Override
          public void onSuccess() {
            post(
                () -> {
                  Map<String, Object> map = new HashMap<>();
                  map.put("message", EMMessageHelper.toJson(finalMsg));
                  map.put("localTime", finalMsg.localTime());
                  messageChannel.invokeMethod(EMSDKMethod.onMessageSuccess, map);
                });
          }

          @Override
          public void onProgress(int progress, String status) {
            post(
                () -> {
                  Map<String, Object> map = new HashMap<>();
                  map.put("progress", progress);
                  map.put("localTime", finalMsg.localTime());
                  messageChannel.invokeMethod(EMSDKMethod.onMessageProgressUpdate, map);
                });
          }

          @Override
          public void onError(int code, String desc) {
            post(
                () -> {
                  Map<String, Object> map = new HashMap<>();
                  map.put("message", EMMessageHelper.toJson(finalMsg));
                  map.put("localTime", finalMsg.localTime());
                  map.put("code", code);
                  map.put("description", desc);
                  messageChannel.invokeMethod(EMSDKMethod.onMessageError, map);
                });
          }
        });
    EMClient.getInstance().chatManager().sendMessage(msg);
    asyncRunnable(
        () -> onSuccess(result, EMSDKMethod.resendMessage, EMMessageHelper.toJson(finalMsg)));
  }

  private void ackMessageRead(JSONObject param, Result result) throws JSONException {
    String msgId = param.getString("msg_id");
    String to = param.getString("to");

    asyncRunnable(
        () -> {
          try {
            EMClient.getInstance().chatManager().ackMessageRead(to, msgId);
            onSuccess(result, EMSDKMethod.ackMessageRead, true);
          } catch (HyphenateException e) {
            onError(result, e);
          }
        });
  }

  private void ackConversationRead(JSONObject param, Result result) throws JSONException {
    String conversationId = param.getString("con_id");
    asyncRunnable(
        () -> {
          try {
            EMClient.getInstance().chatManager().ackConversationRead(conversationId);
            onSuccess(result, EMSDKMethod.ackConversationRead, true);
          } catch (HyphenateException e) {
            onError(result, e);
          }
        });
  }

  private void recallMessage(JSONObject param, Result result) throws JSONException {
    String msgId = param.getString("msg_id");

    asyncRunnable(
        () -> {
          try {
            EMMessage msg = EMClient.getInstance().chatManager().getMessage(msgId);
            if (msg != null) {
              EMClient.getInstance().chatManager().recallMessage(msg);
            }
            onSuccess(result, EMSDKMethod.recallMessage, true);
          } catch (HyphenateException e) {
            onError(result, e);
          }
        });
  }

  private void getMessage(JSONObject param, Result result) throws JSONException {
    String msgId = param.getString("msg_id");

    asyncRunnable(
        () -> {
          EMMessage msg = EMClient.getInstance().chatManager().getMessage(msgId);
          onSuccess(result, EMSDKMethod.getMessage, EMMessageHelper.toJson(msg));
        });
  }

  private void getConversation(JSONObject param, Result result) throws JSONException {
    String conId = param.getString("con_id");
    EMConversationType type = EMConversationHelper.typeFromInt(param.getInt("type"));

    asyncRunnable(
        () -> {
          EMConversation conversation =
              EMClient.getInstance().chatManager().getConversation(conId, type, true);
          onSuccess(result, EMSDKMethod.getConversation, EMConversationHelper.toJson(conversation));
        });
  }

  private void markAllChatMsgAsRead(Result result) {
    EMClient.getInstance().chatManager().markAllConversationsAsRead();

    asyncRunnable(() -> onSuccess(result, EMSDKMethod.markAllChatMsgAsRead, true));
  }

  private void getUnreadMessageCount(Result result) {
    int count = EMClient.getInstance().chatManager().getUnreadMessageCount();

    asyncRunnable(() -> onSuccess(result, EMSDKMethod.getUnreadMessageCount, count));
  }

  private void updateChatMessage(JSONObject param, Result result) throws JSONException {
    EMMessage msg = EMMessageHelper.fromJson(param.getJSONObject("message"));

    asyncRunnable(
        () -> {
          EMClient.getInstance().chatManager().updateMessage(msg);
          onSuccess(result, EMSDKMethod.updateChatMessage, EMMessageHelper.toJson(msg));
        });
  }

  private void importMessages(JSONObject param, Result result) throws JSONException {
    JSONArray ary = param.getJSONArray("messages");
    List<EMMessage> messages = new ArrayList<>();
    for (int i = 0; i < ary.length(); i++) {
      JSONObject obj = ary.getJSONObject(i);
      messages.add(EMMessageHelper.fromJson(obj));
    }

    asyncRunnable(
        () -> {
          EMClient.getInstance().chatManager().importMessages(messages);
          onSuccess(result, EMSDKMethod.importMessages, true);
        });
  }

  private void downloadAttachment(JSONObject param, Result result) throws JSONException {
    EMMessage tempMsg = EMMessageHelper.fromJson(param.getJSONObject("message"));
    final EMMessage msg = EMClient.getInstance().chatManager().getMessage(tempMsg.getMsgId());
    msg.setMessageStatusCallback(
        new EMWrapperCallBack(result, EMSDKMethod.downloadAttachment, null) {
          @Override
          public void onSuccess() {
            post(
                () -> {
                  Map<String, Object> map = new HashMap<>();
                  map.put("message", EMMessageHelper.toJson(msg));
                  map.put("localTime", msg.localTime());
                  messageChannel.invokeMethod(EMSDKMethod.onMessageSuccess, map);
                });
          }

          @Override
          public void onProgress(int progress, String status) {
            post(
                () -> {
                  Map<String, Object> map = new HashMap<>();
                  map.put("progress", progress);
                  map.put("localTime", msg.localTime());
                  messageChannel.invokeMethod(EMSDKMethod.onMessageProgressUpdate, map);
                });
          }

          @Override
          public void onError(int code, String desc) {
            post(
                () -> {
                  Map<String, Object> map = new HashMap<>();
                  map.put("message", EMMessageHelper.toJson(msg));
                  map.put("localTime", msg.localTime());
                  map.put("code", code);
                  map.put("description", desc);
                  messageChannel.invokeMethod(EMSDKMethod.onMessageError, map);
                });
          }
        });
    asyncRunnable(
        () -> {
          EMClient.getInstance().chatManager().downloadAttachment(msg);
          onSuccess(result, EMSDKMethod.downloadAttachment, EMMessageHelper.toJson(msg));
        });
  }

  private void downloadThumbnail(JSONObject param, Result result) throws JSONException {
    EMMessage tempMsg = EMMessageHelper.fromJson(param.getJSONObject("message"));
    final EMMessage msg = EMClient.getInstance().chatManager().getMessage(tempMsg.getMsgId());
    msg.setMessageStatusCallback(
        new EMWrapperCallBack(result, EMSDKMethod.downloadThumbnail, null) {
          @Override
          public void onSuccess() {
            post(
                () -> {
                  Map<String, Object> map = new HashMap<>();
                  map.put("message", EMMessageHelper.toJson(msg));
                  map.put("localTime", msg.localTime());
                  messageChannel.invokeMethod(EMSDKMethod.onMessageSuccess, map);
                });
          }

          @Override
          public void onProgress(int progress, String status) {
            post(
                () -> {
                  Map<String, Object> map = new HashMap<>();
                  map.put("progress", progress);
                  map.put("localTime", msg.localTime());
                  messageChannel.invokeMethod(EMSDKMethod.onMessageProgressUpdate, map);
                });
          }

          @Override
          public void onError(int code, String desc) {
            post(
                () -> {
                  Map<String, Object> map = new HashMap<>();
                  map.put("message", EMMessageHelper.toJson(msg));
                  map.put("localTime", msg.localTime());
                  map.put("code", code);
                  map.put("description", desc);
                  messageChannel.invokeMethod(EMSDKMethod.onMessageError, map);
                });
          }
        });
    asyncRunnable(
        () -> {
          EMClient.getInstance().chatManager().downloadThumbnail(msg);
          onSuccess(result, EMSDKMethod.downloadThumbnail, EMMessageHelper.toJson(msg));
        });
  }

  private void loadAllConversations(Result result) {
    asyncRunnable(
        () -> {
          List<EMConversation> list =
              new ArrayList<>(EMClient.getInstance().chatManager().getAllConversations().values());
          Collections.sort(
              list,
              (o1, o2) -> {
                if (o1.getLastMessage() == null) {
                  return 1;
                }

                if (o2.getLastMessage() == null) {
                  return -1;
                }
                long time = o2.getLastMessage().getMsgTime() - o1.getLastMessage().getMsgTime();
                if (time == 0) {
                  return 0;
                }
                return time > 0 ? 1 : -1;
              });
          List<Map<String, Object>> conversations = new ArrayList<>();
          for (EMConversation conversation : list) {
            conversations.add(EMConversationHelper.toJson(conversation));
          }
          onSuccess(result, EMSDKMethod.loadAllConversations, conversations);
        });
  }

  private void getConversationsFromServer(Result result) {
    asyncRunnable(
        () -> {
          try {
            List<EMConversation> list =
                new ArrayList<>(
                    EMClient.getInstance().chatManager().fetchConversationsFromServer().values());
            Collections.sort(
                list,
                (o1, o2) -> {
                  if (o1.getLastMessage() == null) {
                    return 1;
                  }

                  if (o2.getLastMessage() == null) {
                    return -1;
                  }
                  long time = o2.getLastMessage().getMsgTime() - o1.getLastMessage().getMsgTime();
                  if (time == 0) {
                    return 0;
                  }
                  return time > 0 ? 1 : -1;
                });
            List<Map<String, Object>> conversations = new ArrayList<>();
            for (EMConversation conversation : list) {
              conversations.add(EMConversationHelper.toJson(conversation));
            }
            onSuccess(result, EMSDKMethod.getConversationsFromServer, conversations);
          } catch (HyphenateException e) {
            onError(result, e);
          }
        });
  }

  private void deleteConversation(JSONObject param, Result result) throws JSONException {
    String conId = param.getString("con_id");
    boolean isDelete = param.getBoolean("deleteMessages");
    asyncRunnable(
        () -> {
          boolean ret = EMClient.getInstance().chatManager().deleteConversation(conId, isDelete);
          onSuccess(result, EMSDKMethod.deleteConversation, ret);
        });
  }

  private void fetchHistoryMessages(JSONObject param, Result result) throws JSONException {
    String conId = param.getString("con_id");
    EMConversationType type = EMConversationHelper.typeFromInt(param.getInt("type"));
    int pageSize = param.getInt("pageSize");
    String startMsgId = param.getString("startMsgId");
    try {
      EMCursorResult<EMMessage> cursorResult =
          EMClient.getInstance()
              .chatManager()
              .fetchHistoryMessages(conId, type, pageSize, startMsgId);
      onSuccess(
          result,
          EMSDKMethod.fetchHistoryMessages,
          new EMCursorResultHelper<EMMessage>().toJson(cursorResult));
    } catch (HyphenateException e) {
      onError(result, e);
    }
  }

  private void searchChatMsgFromDB(JSONObject param, Result result) throws JSONException {
    String keywords = param.getString("keywords");
    long timeStamp = param.getLong("timeStamp");
    int count = param.getInt("maxCount");
    String from = param.getString("from");
    EMSearchDirection direction = searchDirectionFromString(param.getString("direction"));
    asyncRunnable(
        () -> {
          List<EMMessage> msgList =
              EMClient.getInstance()
                  .chatManager()
                  .searchMsgFromDB(keywords, timeStamp, count, from, direction);
          List<Map<String, Object>> messages = new ArrayList<>();
          for (EMMessage msg : msgList) {
            messages.add(EMMessageHelper.toJson(msg));
          }
          onSuccess(result, EMSDKMethod.searchChatMsgFromDB, messages);
        });
  }

  private void unsetListener() {
    messageChannel = null;
    messageListener = null;
    conversationListener = null;
  }

  private void setListener() {
    if (messageListener == null) {
      messageListener =
          new EMMessageListener() {
            @Override
            public void onMessageReceived(List<EMMessage> messages) {
              ArrayList<Map<String, Object>> msgList = new ArrayList<>();
              for (EMMessage message : messages) {
                msgList.add(EMMessageHelper.toJson(message));
              }
              post(() -> channel.invokeMethod(EMSDKMethod.onMessagesReceived, msgList));
            }

            @Override
            public void onCmdMessageReceived(List<EMMessage> messages) {

              ArrayList<Map<String, Object>> msgList = new ArrayList<>();
              for (EMMessage message : messages) {
                msgList.add(EMMessageHelper.toJson(message));
              }
              post(() -> channel.invokeMethod(EMSDKMethod.onCmdMessagesReceived, msgList));
            }

            @Override
            public void onMessageRead(List<EMMessage> messages) {
              ArrayList<Map<String, Object>> msgList = new ArrayList<>();
              for (EMMessage message : messages) {
                msgList.add(EMMessageHelper.toJson(message));
                post(
                    () ->
                        messageChannel.invokeMethod(
                            EMSDKMethod.onMessageReadAck, EMMessageHelper.toJson(message)));
              }

              post(() -> channel.invokeMethod(EMSDKMethod.onMessagesRead, msgList));
            }

            @Override
            public void onMessageDelivered(List<EMMessage> messages) {
              ArrayList<Map<String, Object>> msgList = new ArrayList<>();
              for (EMMessage message : messages) {
                msgList.add(EMMessageHelper.toJson(message));
                post(
                    () ->
                        messageChannel.invokeMethod(
                            EMSDKMethod.onMessageDeliveryAck, EMMessageHelper.toJson(message)));
              }
              post(() -> channel.invokeMethod(EMSDKMethod.onMessagesDelivered, msgList));
            }

            @Override
            public void onMessageRecalled(List<EMMessage> messages) {
              ArrayList<Map<String, Object>> msgList = new ArrayList<>();
              for (EMMessage message : messages) {
                msgList.add(EMMessageHelper.toJson(message));
              }
              post(() -> channel.invokeMethod(EMSDKMethod.onMessagesRecalled, msgList));
            }

            @Override
            public void onMessageChanged(EMMessage message, Object change) {
              Map<String, Object> data = new HashMap<>();
              data.put("message", EMMessageHelper.toJson(message));
              post(() -> channel.invokeMethod(EMSDKMethod.onMessageStatusChanged, data));
            }
          };
    }
    if (conversationListener == null) {
      conversationListener =
          new EMConversationListener() {
            @Override
            public void onCoversationUpdate() {
              Map<String, Object> data = new HashMap<>();
              post(() -> channel.invokeMethod(EMSDKMethod.onConversationUpdate, data));
            }

            @Override
            public void onConversationRead(String from, String to) {
              Map<String, Object> data = new HashMap<>();
              data.put("from", from);
              data.put("to", to);
              post(() -> channel.invokeMethod(EMSDKMethod.onConversationHasRead, data));
            }
          };
    }
  }

  private void registerListener() {
    EMClient.getInstance().chatManager().addMessageListener(messageListener);
    EMClient.getInstance().chatManager().addConversationListener(conversationListener);
  }

  private void unregisterListener() {
    EMClient.getInstance().chatManager().removeMessageListener(messageListener);
    EMClient.getInstance().chatManager().addConversationListener(conversationListener);
  }

  private EMConversation.EMSearchDirection searchDirectionFromString(String direction) {
    return direction.equals("up")
        ? EMConversation.EMSearchDirection.UP
        : EMConversation.EMSearchDirection.DOWN;
  }
}
