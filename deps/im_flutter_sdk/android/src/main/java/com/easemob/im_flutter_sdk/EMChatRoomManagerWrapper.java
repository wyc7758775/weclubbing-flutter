package com.easemob.im_flutter_sdk;

import androidx.annotation.NonNull;

import com.hyphenate.EMChatRoomChangeListener;
import com.hyphenate.chat.EMChatRoom;
import com.hyphenate.chat.EMClient;
import com.hyphenate.chat.EMCursorResult;
import com.hyphenate.chat.EMPageResult;
import com.hyphenate.exceptions.HyphenateException;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import io.flutter.embedding.engine.plugins.FlutterPlugin;
import io.flutter.plugin.common.MethodCall;
import io.flutter.plugin.common.MethodChannel;

public class EMChatRoomManagerWrapper extends EMWrapper {
  private EMChatRoomChangeListener chatRoomChangeListener;

  public EMChatRoomManagerWrapper() {
    super("em_chat_room_manager");
  }

  @Override
  public void onAttachedToEngine(@NonNull FlutterPlugin.FlutterPluginBinding binding) {
    super.onAttachedToEngine(binding);
    setListener();
    registerListener();
  }

  @Override
  public void onDetachedFromEngine(@NonNull FlutterPlugin.FlutterPluginBinding binding) {
    super.onDetachedFromEngine(binding);
    unregisterListener();
    unsetListener();
  }

  @Override
  public void onMethodCall(@NonNull MethodCall methodCall, @NonNull MethodChannel.Result result) {

    JSONObject param = (JSONObject) methodCall.arguments;
    try {
      if (EMSDKMethod.joinChatRoom.equals(methodCall.method)) {
        joinChatRoom(param, result);
      } else if (EMSDKMethod.leaveChatRoom.equals(methodCall.method)) {
        leaveChatRoom(param, result);
      } else if (EMSDKMethod.createChatRoom.equals(methodCall.method)) {
        createChatRoom(param, result);
      } else if (EMSDKMethod.destroyChatRoom.equals(methodCall.method)) {
        destroyChatRoom(param, result);
      } else if (EMSDKMethod.getAllChatRooms.equals(methodCall.method)) {
        getAllChatRooms(result);
      } else if (EMSDKMethod.fetchPublicChatRoomsFromServer.equals(methodCall.method)) {
        fetchPublicChatRoomsFromServer(param, result);
      } else if (EMSDKMethod.fetchChatRoomFromServer.equals(methodCall.method)) {
        fetchChatRoomFromServer(param, result);
      } else if (EMSDKMethod.getChatRoomFromLocal.equals(methodCall.method)) {
        getChatRoomFromLocal(param, result);
      } else if (EMSDKMethod.changeChatRoomSubject.equals(methodCall.method)) {
        changeChatRoomSubject(param, result);
      } else if (EMSDKMethod.changeChatRoomDescription.equals(methodCall.method)) {
        changeChatRoomDescription(param, result);
      } else if (EMSDKMethod.muteChatRoomMembers.equals(methodCall.method)) {
        muteChatRoomMembers(param, result);
      } else if (EMSDKMethod.unMuteChatRoomMembers.equals(methodCall.method)) {
        unMuteChatRoomMembers(param, result);
      } else if (EMSDKMethod.fetchChatRoomMuteList.equals(methodCall.method)) {
        fetchChatRoomMuteList(param, result);
      } else if (EMSDKMethod.muteChatRoomAllMembers.equals(methodCall.method)) {
        muteChatRoomAllMembers(param, result);
      } else if (EMSDKMethod.unMuteChatRoomAllMembers.equals(methodCall.method)) {
        unMuteChatRoomAllMembers(param, result);
      } else if (EMSDKMethod.addToChatRoomWhiteList.equals(methodCall.method)) {
        addToChatRoomWhiteList(param, result);
      } else if (EMSDKMethod.removeFromChatRoomWhiteList.equals(methodCall.method)) {
        removeFromChatRoomWhiteList(param, result);
      } else if (EMSDKMethod.checkIfInChatRoomWhiteList.equals(methodCall.method)) {
        checkIfInChatRoomWhiteList(param, result);
      } else if (EMSDKMethod.fetchChatRoomWhiteList.equals(methodCall.method)) {
        fetchChatRoomWhiteList(param, result);
      } else if (EMSDKMethod.addChatRoomAdmin.equals(methodCall.method)) {
        addChatRoomAdmin(param, result);
      } else if (EMSDKMethod.removeChatRoomAdmin.equals(methodCall.method)) {
        removeChatRoomAdmin(param, result);
      } else if (EMSDKMethod.fetchChatRoomMembers.equals(methodCall.method)) {
        fetchChatRoomMembers(param, result);
      } else if (EMSDKMethod.removeChatRoomMembers.equals(methodCall.method)) {
        removeChatRoomMembers(param, result);
      } else if (EMSDKMethod.blockChatRoomMembers.equals(methodCall.method)) {
        blockChatRoomMembers(param, result);
      } else if (EMSDKMethod.unBlockChatRoomMembers.equals(methodCall.method)) {
        unBlockChatRoomMembers(param, result);
      } else if (EMSDKMethod.fetchChatRoomBlockList.equals(methodCall.method)) {
        fetchChatRoomBlockList(param, result);
      } else if (EMSDKMethod.fetchChatRoomAnnouncement.equals(methodCall.method)) {
        fetchChatRoomAnnouncement(param, result);
      } else if (EMSDKMethod.updateChatRoomAnnouncement.equals(methodCall.method)) {
        updateChatRoomAnnouncement(param, result);
      } else if (EMSDKMethod.changeChatRoomOwner.equals(methodCall.method)) {
        changeChatRoomOwner(param, result);
      } else {
        super.onMethodCall(methodCall, result);
      }
    } catch (JSONException ignored) {

    }
  }

  private void joinChatRoom(JSONObject param, MethodChannel.Result result) throws JSONException {
    String roomId = param.getString("roomId");
    EMValueWrapperCallBack<EMChatRoom> callBack =
        new EMValueWrapperCallBack<EMChatRoom>(result, EMSDKMethod.joinChatRoom) {
          @Override
          public void onSuccess(EMChatRoom object) {
            updateObject(EMChatRoomHelper.toJson(object));
          }

          @Override
          public void onError(int code, String desc) {
            super.onError(code, desc);
          }
        };

    EMClient.getInstance().chatroomManager().joinChatRoom(roomId, callBack);
  }

  private void leaveChatRoom(JSONObject param, MethodChannel.Result result) throws JSONException {
    String roomId = param.getString("roomId");

    asyncRunnable(
        () -> {
          EMClient.getInstance().chatroomManager().leaveChatRoom(roomId);
          onSuccess(result, EMSDKMethod.joinChatRoom, true);
        });
  }

  private void createChatRoom(JSONObject param, MethodChannel.Result result) throws JSONException {
    String subject = param.getString("subject");
    String description = param.getString("desc");
    String welcomeMessage = param.getString("welcomeMsg");
    int maxUserCount = param.getInt("maxUserCount");
    JSONArray members = param.getJSONArray("members");
    List<String> membersList = new ArrayList<>();
    for (int i = 0; i < members.length(); i++) {
      membersList.add((String) members.get(i));
    }
    asyncRunnable(
        () -> {
          try {
            EMChatRoom room =
                EMClient.getInstance()
                    .chatroomManager()
                    .createChatRoom(
                        subject, description, welcomeMessage, maxUserCount, membersList);
            onSuccess(result, EMSDKMethod.createChatRoom, EMChatRoomHelper.toJson(room));
          } catch (HyphenateException e) {
            onError(result, e);
          }
        });
  }

  private void destroyChatRoom(JSONObject param, MethodChannel.Result result) throws JSONException {
    String roomId = param.getString("roomId");

    asyncRunnable(
        () -> {
          try {
            EMClient.getInstance().chatroomManager().destroyChatRoom(roomId);
            onSuccess(result, EMSDKMethod.destroyChatRoom, true);
          } catch (HyphenateException e) {
            onError(result, e);
          }
        });
  }

  private void getAllChatRooms(MethodChannel.Result result) {
    asyncRunnable(
        () -> {
          List<EMChatRoom> list = EMClient.getInstance().chatroomManager().getAllChatRooms();
          List<Map<String, Object>> roomList = new ArrayList<>();
          for (EMChatRoom room : list) {
            roomList.add(EMChatRoomHelper.toJson(room));
          }
          onSuccess(result, EMSDKMethod.getAllChatRooms, roomList);
        });
  }

  private void fetchPublicChatRoomsFromServer(JSONObject param, MethodChannel.Result result)
      throws JSONException {
    int pageNum = param.getInt("pageNum");
    int pageSize = param.getInt("pageSize");

    EMClient.getInstance()
        .chatroomManager()
        .asyncFetchPublicChatRoomsFromServer(
            pageNum,
            pageSize,
            new EMValueWrapperCallBack<EMPageResult<EMChatRoom>>(
                result, EMSDKMethod.fetchPublicChatRoomsFromServer) {
              @Override
              public void onSuccess(EMPageResult<EMChatRoom> object) {
                updateObject(new EMPageResultHelper<EMChatRoom>().toJson(object));
              }

              @Override
              public void onError(int code, String desc) {
                super.onError(code, desc);
              }
            });
  }

  private void fetchChatRoomFromServer(JSONObject param, MethodChannel.Result result)
      throws JSONException {
    String roomId = param.getString("roomId");

    asyncRunnable(
        () -> {
          try {
            EMChatRoom room =
                EMClient.getInstance().chatroomManager().fetchChatRoomFromServer(roomId);
            onSuccess(result, EMSDKMethod.fetchChatRoomFromServer, EMChatRoomHelper.toJson(room));
          } catch (HyphenateException e) {
            onError(result, e);
          }
        });
  }

  private void getChatRoomFromLocal(JSONObject param, MethodChannel.Result result)
      throws JSONException {
    String roomId = param.getString("roomId");

    asyncRunnable(
        () -> {
          EMChatRoom room = EMClient.getInstance().chatroomManager().getChatRoom(roomId);
          onSuccess(result, EMSDKMethod.getChatRoomFromLocal, EMChatRoomHelper.toJson(room));
        });
  }

  private void changeChatRoomSubject(JSONObject param, MethodChannel.Result result)
      throws JSONException {
    String roomId = param.getString("roomId");
    String subject = param.getString("subject");

    asyncRunnable(
        () -> {
          try {
            EMChatRoom room =
                EMClient.getInstance().chatroomManager().changeChatRoomSubject(roomId, subject);
            onSuccess(result, EMSDKMethod.changeChatRoomSubject, EMChatRoomHelper.toJson(room));
          } catch (HyphenateException e) {
            onError(result, e);
          }
        });
  }

  private void changeChatRoomDescription(JSONObject param, MethodChannel.Result result)
      throws JSONException {
    String roomId = param.getString("roomId");
    String description = param.getString("description");

    asyncRunnable(
        () -> {
          try {
            EMChatRoom room =
                EMClient.getInstance()
                    .chatroomManager()
                    .changeChatroomDescription(roomId, description);
            onSuccess(result, EMSDKMethod.changeChatRoomDescription, EMChatRoomHelper.toJson(room));
          } catch (HyphenateException e) {
            onError(result, e);
          }
        });
  }

  private void muteChatRoomMembers(JSONObject param, MethodChannel.Result result)
      throws JSONException {
    String roomId = param.getString("roomId");
    long duration = Long.parseLong(param.getString("duration"));
    JSONArray muteMembers = param.getJSONArray("muteMembers");
    List<String> muteMembersList = new ArrayList<>();
    for (int i = 0; i < muteMembers.length(); i++) {
      muteMembersList.add((String) muteMembers.get(i));
    }

    asyncRunnable(
        () -> {
          try {
            EMChatRoom room =
                EMClient.getInstance()
                    .chatroomManager()
                    .muteChatRoomMembers(roomId, muteMembersList, duration);
            onSuccess(result, EMSDKMethod.muteChatRoomMembers, EMChatRoomHelper.toJson(room));
          } catch (HyphenateException e) {
            onError(result, e);
          }
        });
  }

  private void unMuteChatRoomMembers(JSONObject param, MethodChannel.Result result)
      throws JSONException {
    String roomId = param.getString("roomId");
    JSONArray muteMembers = param.getJSONArray("unMuteMembers");
    List<String> unMuteMembersList = new ArrayList<>();
    for (int i = 0; i < muteMembers.length(); i++) {
      unMuteMembersList.add((String) muteMembers.get(i));
    }

    asyncRunnable(
        () -> {
          try {
            EMChatRoom room =
                EMClient.getInstance()
                    .chatroomManager()
                    .unMuteChatRoomMembers(roomId, unMuteMembersList);
            onSuccess(result, EMSDKMethod.unMuteChatRoomMembers, EMChatRoomHelper.toJson(room));
          } catch (HyphenateException e) {
            onError(result, e);
          }
        });
  }

  private void fetchChatRoomMuteList(JSONObject param, MethodChannel.Result result)
      throws JSONException {
    String roomId = param.getString("roomId");
    int pageNum = param.getInt("pageNum");
    int pageSize = param.getInt("pageSize");

    asyncRunnable(
        () -> {
          try {
            Map<String, Long> map =
                EMClient.getInstance()
                    .chatroomManager()
                    .fetchChatRoomMuteList(roomId, pageNum, pageSize);
            onSuccess(result, EMSDKMethod.fetchChatRoomMuteList, map);
          } catch (HyphenateException e) {
            onError(result, e);
          }
        });
  }

  private void muteChatRoomAllMembers(JSONObject param, MethodChannel.Result result)
      throws JSONException {
    String roomId = param.getString("roomId");

    EMValueWrapperCallBack<EMChatRoom> callBack =
        new EMValueWrapperCallBack<EMChatRoom>(result, EMSDKMethod.muteChatRoomAllMembers) {
          @Override
          public void onSuccess(EMChatRoom object) {
            super.updateObject(EMChatRoomHelper.toJson(object));
          }

          @Override
          public void onError(int code, String desc) {
            super.onError(code, desc);
          }
        };

    EMClient.getInstance().chatroomManager().muteAllMembers(roomId, callBack);
  }

  private void unMuteChatRoomAllMembers(JSONObject param, MethodChannel.Result result)
      throws JSONException {
    String roomId = param.getString("roomId");

    EMValueWrapperCallBack<EMChatRoom> callBack =
        new EMValueWrapperCallBack<EMChatRoom>(result, EMSDKMethod.unMuteChatRoomAllMembers) {
          @Override
          public void onSuccess(EMChatRoom object) {
            super.updateObject(EMChatRoomHelper.toJson(object));
          }

          @Override
          public void onError(int code, String desc) {
            super.onError(code, desc);
          }
        };

    EMClient.getInstance().chatroomManager().unmuteAllMembers(roomId, callBack);
  }

  private void addToChatRoomWhiteList(JSONObject param, MethodChannel.Result result)
      throws JSONException {
    String roomId = param.getString("roomId");
    JSONArray members = param.getJSONArray("members");
    List<String> membersList = new ArrayList<>();
    for (int i = 0; i < members.length(); i++) {
      membersList.add((String) members.get(i));
    }

    EMValueWrapperCallBack<EMChatRoom> callBack =
        new EMValueWrapperCallBack<EMChatRoom>(result, EMSDKMethod.addToChatRoomWhiteList) {
          @Override
          public void onSuccess(EMChatRoom object) {
            super.updateObject(EMChatRoomHelper.toJson(object));
          }

          @Override
          public void onError(int code, String desc) {
            super.onError(code, desc);
          }
        };

    EMClient.getInstance().chatroomManager().addToChatRoomWhiteList(roomId, membersList, callBack);
  }

  private void removeFromChatRoomWhiteList(JSONObject param, MethodChannel.Result result)
      throws JSONException {
    String roomId = param.getString("roomId");
    JSONArray members = param.getJSONArray("members");
    List<String> membersList = new ArrayList<>();
    for (int i = 0; i < members.length(); i++) {
      membersList.add((String) members.get(i));
    }

    EMValueWrapperCallBack<EMChatRoom> callBack =
        new EMValueWrapperCallBack<EMChatRoom>(result, EMSDKMethod.removeFromChatRoomWhiteList) {
          @Override
          public void onSuccess(EMChatRoom object) {
            super.updateObject(EMChatRoomHelper.toJson(object));
          }

          @Override
          public void onError(int code, String desc) {
            super.onError(code, desc);
          }
        };

    EMClient.getInstance()
        .chatroomManager()
        .removeFromChatRoomWhiteList(roomId, membersList, callBack);
  }

  private void checkIfInChatRoomWhiteList(JSONObject param, MethodChannel.Result result)
      throws JSONException {
    String roomId = param.getString("roomId");

    EMClient.getInstance()
        .chatroomManager()
        .checkIfInChatRoomWhiteList(
            roomId, new EMValueWrapperCallBack<>(result, EMSDKMethod.checkIfInChatRoomWhiteList));
  }

  private void fetchChatRoomWhiteList(JSONObject param, MethodChannel.Result result)
      throws JSONException {
    String roomId = param.getString("roomId");

    EMClient.getInstance()
        .chatroomManager()
        .fetchChatRoomWhiteList(
            roomId, new EMValueWrapperCallBack<>(result, EMSDKMethod.fetchChatRoomWhiteList));
  }

  private void addChatRoomAdmin(JSONObject param, MethodChannel.Result result)
      throws JSONException {
    String roomId = param.getString("roomId");
    String admin = param.getString("admin");

    asyncRunnable(
        () -> {
          try {
            EMChatRoom room =
                EMClient.getInstance().chatroomManager().addChatRoomAdmin(roomId, admin);
            onSuccess(result, EMSDKMethod.addChatRoomAdmin, EMChatRoomHelper.toJson(room));
          } catch (HyphenateException e) {
            onError(result, e);
          }
        });
  }

  private void removeChatRoomAdmin(JSONObject param, MethodChannel.Result result)
      throws JSONException {
    String roomId = param.getString("roomId");
    String admin = param.getString("admin");

    asyncRunnable(
        () -> {
          try {
            EMChatRoom room =
                EMClient.getInstance().chatroomManager().removeChatRoomAdmin(roomId, admin);
            onSuccess(result, EMSDKMethod.removeChatRoomAdmin, EMChatRoomHelper.toJson(room));
          } catch (HyphenateException e) {
            onError(result, e);
          }
        });
  }

  private void fetchChatRoomMembers(JSONObject param, MethodChannel.Result result)
      throws JSONException {
    String roomId = param.getString("roomId");
    String cursor = param.getString("cursor");
    int pageSize = param.getInt("pageSize");

    asyncRunnable(
        () -> {
          try {
            EMCursorResult<String> cursorResult =
                EMClient.getInstance()
                    .chatroomManager()
                    .fetchChatRoomMembers(roomId, cursor, pageSize);
            onSuccess(
                result,
                EMSDKMethod.fetchChatRoomMembers,
                new EMCursorResultHelper<String>().toJson(cursorResult));
          } catch (HyphenateException e) {
            onError(result, e);
          }
        });
  }

  private void removeChatRoomMembers(JSONObject param, MethodChannel.Result result)
      throws JSONException {
    String roomId = param.getString("roomId");
    JSONArray members = param.getJSONArray("members");
    List<String> membersList = new ArrayList<>();
    for (int i = 0; i < members.length(); i++) {
      membersList.add((String) members.get(i));
    }

    asyncRunnable(
        () -> {
          try {
            EMChatRoom room =
                EMClient.getInstance().chatroomManager().removeChatRoomMembers(roomId, membersList);
            onSuccess(result, EMSDKMethod.removeChatRoomMembers, EMChatRoomHelper.toJson(room));
          } catch (HyphenateException e) {
            onError(result, e);
          }
        });
  }

  private void blockChatRoomMembers(JSONObject param, MethodChannel.Result result)
      throws JSONException {
    String roomId = param.getString("roomId");
    JSONArray blockMembers = param.getJSONArray("members");
    List<String> blockMembersList = new ArrayList<>();
    for (int i = 0; i < blockMembers.length(); i++) {
      blockMembersList.add((String) blockMembers.get(i));
    }

    asyncRunnable(
        () -> {
          try {
            EMChatRoom room =
                EMClient.getInstance()
                    .chatroomManager()
                    .blockChatroomMembers(roomId, blockMembersList);
            onSuccess(result, EMSDKMethod.blockChatRoomMembers, EMChatRoomHelper.toJson(room));
          } catch (HyphenateException e) {
            onError(result, e);
          }
        });
  }

  private void unBlockChatRoomMembers(JSONObject param, MethodChannel.Result result)
      throws JSONException {
    String roomId = param.getString("roomId");
    JSONArray blockMembers = param.getJSONArray("members");
    List<String> blockMembersList = new ArrayList<>();
    for (int i = 0; i < blockMembers.length(); i++) {
      blockMembersList.add((String) blockMembers.get(i));
    }

    asyncRunnable(
        () -> {
          try {
            EMChatRoom room =
                EMClient.getInstance()
                    .chatroomManager()
                    .unblockChatRoomMembers(roomId, blockMembersList);
            onSuccess(result, EMSDKMethod.unBlockChatRoomMembers, EMChatRoomHelper.toJson(room));
          } catch (HyphenateException e) {
            onError(result, e);
          }
        });
  }

  private void fetchChatRoomBlockList(JSONObject param, MethodChannel.Result result)
      throws JSONException {
    String roomId = param.getString("roomId");
    int pageNum = param.getInt("pageNum");
    int pageSize = param.getInt("pageSize");

    asyncRunnable(
        () -> {
          try {
            List<String> blockList =
                EMClient.getInstance()
                    .chatroomManager()
                    .fetchChatRoomBlackList(roomId, pageNum, pageSize);
            onSuccess(result, EMSDKMethod.fetchChatRoomBlockList, blockList);
          } catch (HyphenateException e) {
            onError(result, e);
          }
        });
  }

  private void fetchChatRoomAnnouncement(JSONObject param, MethodChannel.Result result)
      throws JSONException {
    String roomId = param.getString("roomId");

    asyncRunnable(
        () -> {
          try {
            String announcement =
                EMClient.getInstance().chatroomManager().fetchChatRoomAnnouncement(roomId);
            onSuccess(result, EMSDKMethod.fetchChatRoomAnnouncement, announcement);
          } catch (HyphenateException e) {
            onError(result, e);
          }
        });
  }

  private void updateChatRoomAnnouncement(JSONObject param, MethodChannel.Result result)
      throws JSONException {
    String roomId = param.getString("roomId");
    String announcement = param.getString("announcement");

    asyncRunnable(
        () -> {
          try {
            EMClient.getInstance()
                .chatroomManager()
                .updateChatRoomAnnouncement(roomId, announcement);
            onSuccess(result, EMSDKMethod.updateChatRoomAnnouncement, true);
          } catch (HyphenateException e) {
            onError(result, e);
          }
        });
  }

  private void changeChatRoomOwner(JSONObject param, MethodChannel.Result result)
      throws JSONException {
    String roomId = param.getString("roomId");
    String newOwner = param.getString("newOwner");

    asyncRunnable(
        () -> {
          try {
            EMChatRoom room =
                EMClient.getInstance().chatroomManager().changeOwner(roomId, newOwner);
            onSuccess(result, EMSDKMethod.changeChatRoomOwner, EMChatRoomHelper.toJson(room));
          } catch (HyphenateException e) {
            onError(result, e);
          }
        });
  }

  private void unsetListener() {
    chatRoomChangeListener = null;
  }

  private void setListener() {
    if (chatRoomChangeListener == null) {
      chatRoomChangeListener =
          new EMChatRoomChangeListener() {

            @Override
            public void onWhiteListAdded(String chatRoomId, List<String> whitelist) {}

            @Override
            public void onWhiteListRemoved(String chatRoomId, List<String> whitelist) {}

            @Override
            public void onAllMemberMuteStateChanged(String chatRoomId, boolean isMuted) {}

            @Override
            public void onChatRoomDestroyed(String roomId, String roomName) {
              post(
                  () -> {
                    Map<String, Object> data = new HashMap<>();
                    data.put("roomId", roomId);
                    data.put("roomName", roomName);
                    data.put("type", "onChatRoomDestroyed");
                    channel.invokeMethod(EMSDKMethod.onChatRoomChanged, data);
                  });
            }

            @Override
            public void onMemberJoined(String roomId, String participant) {
              post(
                  () -> {
                    Map<String, Object> data = new HashMap<>();
                    data.put("roomId", roomId);
                    data.put("participant", participant);
                    data.put("type", "onMemberJoined");
                    channel.invokeMethod(EMSDKMethod.onChatRoomChanged, data);
                  });
            }

            @Override
            public void onMemberExited(String roomId, String roomName, String participant) {
              post(
                  () -> {
                    Map<String, Object> data = new HashMap<>();
                    data.put("roomId", roomId);
                    data.put("roomName", roomName);
                    data.put("participant", participant);
                    data.put("type", "onMemberExited");
                    channel.invokeMethod(EMSDKMethod.onChatRoomChanged, data);
                  });
            }

            @Override
            public void onRemovedFromChatRoom(
                int reason, String roomId, String roomName, String participant) {
              post(
                  () -> {
                    Map<String, Object> data = new HashMap<>();
                    data.put("roomId", roomId);
                    data.put("roomName", roomName);
                    data.put("participant", participant);
                    data.put("type", "onRemovedFromChatRoom");
                    channel.invokeMethod(EMSDKMethod.onChatRoomChanged, data);
                  });
            }

            @Override
            public void onMuteListAdded(String chatRoomId, List<String> mutes, long expireTime) {
              post(
                  () -> {
                    Map<String, Object> data = new HashMap<>();
                    data.put("roomId", chatRoomId);
                    data.put("mutes", mutes);
                    data.put("expireTime", String.valueOf(expireTime));
                    data.put("type", "onMuteListAdded");
                    channel.invokeMethod(EMSDKMethod.onChatRoomChanged, data);
                  });
            }

            @Override
            public void onMuteListRemoved(String chatRoomId, List<String> mutes) {
              post(
                  () -> {
                    Map<String, Object> data = new HashMap<>();
                    data.put("roomId", chatRoomId);
                    data.put("mutes", mutes);
                    data.put("type", "onMuteListRemoved");
                    channel.invokeMethod(EMSDKMethod.onChatRoomChanged, data);
                  });
            }

            @Override
            public void onAdminAdded(String chatRoomId, String admin) {
              post(
                  () -> {
                    Map<String, Object> data = new HashMap<>();
                    data.put("roomId", chatRoomId);
                    data.put("admin", admin);
                    data.put("type", "onAdminAdded");
                    channel.invokeMethod(EMSDKMethod.onChatRoomChanged, data);
                  });
            }

            @Override
            public void onAdminRemoved(String chatRoomId, String admin) {
              post(
                  () -> {
                    Map<String, Object> data = new HashMap<>();
                    data.put("roomId", chatRoomId);
                    data.put("admin", admin);
                    data.put("type", "onAdminRemoved");
                    channel.invokeMethod(EMSDKMethod.onChatRoomChanged, data);
                  });
            }

            @Override
            public void onOwnerChanged(String chatRoomId, String newOwner, String oldOwner) {
              post(
                  () -> {
                    Map<String, Object> data = new HashMap<>();
                    data.put("roomId", chatRoomId);
                    data.put("newOwner", newOwner);
                    data.put("oldOwner", oldOwner);
                    data.put("chatRoomChange", "onOwnerChanged");
                    channel.invokeMethod(EMSDKMethod.onChatRoomChanged, data);
                  });
            }

            @Override
            public void onAnnouncementChanged(String chatRoomId, String announcement) {
              post(
                  () -> {
                    Map<String, Object> data = new HashMap<>();
                    data.put("roomId", chatRoomId);
                    data.put("announcement", announcement);
                    data.put("chatRoomChange", "onAnnouncementChanged");
                    channel.invokeMethod(EMSDKMethod.onChatRoomChanged, data);
                  });
            }
          };
    }
  }

  private void registerListener() {
    EMClient.getInstance().chatroomManager().addChatRoomChangeListener(chatRoomChangeListener);
  }

  private void unregisterListener() {
    EMClient.getInstance().chatroomManager().removeChatRoomListener(chatRoomChangeListener);
  }
}
