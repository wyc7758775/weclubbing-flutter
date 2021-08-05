package com.easemob.im_flutter_sdk;

import androidx.annotation.NonNull;

import com.hyphenate.EMGroupChangeListener;
import com.hyphenate.chat.EMClient;
import com.hyphenate.chat.EMCursorResult;
import com.hyphenate.chat.EMGroup;
import com.hyphenate.chat.EMGroupInfo;
import com.hyphenate.chat.EMGroupOptions;
import com.hyphenate.chat.EMMucSharedFile;
import com.hyphenate.exceptions.HyphenateException;
import com.hyphenate.util.EMLog;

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
import io.flutter.plugin.common.MethodChannel.Result;

public class EMGroupManagerWrapper extends EMWrapper {
  private EMGroupChangeListener groupChangeListener;

  public EMGroupManagerWrapper() {
    super("em_group_manager");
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
  public void onMethodCall(@NonNull MethodCall call, @NonNull MethodChannel.Result result) {

    JSONObject param = (JSONObject) call.arguments;
    try {
      if (EMSDKMethod.createGroup.equals(call.method)) {
        createGroup(param, result);
      } else if (EMSDKMethod.addGroupAdmin.equals(call.method)) {
        addGroupAdmin(param, result);
      } else if (EMSDKMethod.removeGroupAdmin.equals(call.method)) {
        removeGroupAdmin(param, result);
      } else if (EMSDKMethod.changeGroupOwner.equals(call.method)) {
        changeGroupOwner(param, result);
      } else if (EMSDKMethod.addUsersToGroup.equals(call.method)) {
        addUsersToGroup(param, result);
      } else if (EMSDKMethod.removeUserFromGroup.equals(call.method)) {
        removeUserFromGroup(param, result);
      } else if (EMSDKMethod.joinGroup.equals(call.method)) {
        joinGroup(param, result);
      } else if (EMSDKMethod.applyJoinToGroup.equals(call.method)) {
        applyJoinToGroup(param, result);
      } else if (EMSDKMethod.leaveGroup.equals(call.method)) {
        leaveGroup(param, result);
      } else if (EMSDKMethod.destroyGroup.equals(call.method)) {
        destroyGroup(param, result);
      } else if (EMSDKMethod.fetchGroupMembers.equals(call.method)) {
        fetchGroupMembers(param, result);
      } else if (EMSDKMethod.getJoinedGroupsFromServer.equals(call.method)) {
        getJoinedGroupsFromServer(param, result);
      } else if (EMSDKMethod.getAllGroups.equals(call.method)) {
        getAllGroups(result);
      } else if (EMSDKMethod.getPublicGroupsFromServer.equals(call.method)) {
        getPublicGroupsFromServer(param, result);
      } else if (EMSDKMethod.changeGroupName.equals(call.method)) {
        changeGroupName(param, result);
      } else if (EMSDKMethod.changeGroupDescription.equals(call.method)) {
        changeGroupDescription(param, result);
      } else if (EMSDKMethod.getGroup.equals(call.method)) {
        getGroup(param, result);
      } else if (EMSDKMethod.getGroupFromServer.equals(call.method)) {
        getGroupFromServer(param, result);
      } else if (EMSDKMethod.blockGroupMessage.equals(call.method)) {
        blockGroupMessage(param, result);
      } else if (EMSDKMethod.unblockGroupMessage.equals(call.method)) {
        unblockGroupMessage(param, result);
      } else if (EMSDKMethod.blockUser.equals(call.method)) {
        blockUser(param, result);
      } else if (EMSDKMethod.unblockUser.equals(call.method)) {
        unblockUser(param, result);
      } else if (EMSDKMethod.getBlockedUsers.equals(call.method)) {
        getBlockedUsers(param, result);
      } else if (EMSDKMethod.muteGroupMembers.equals(call.method)) {
        muteGroupMembers(param, result);
      } else if (EMSDKMethod.unMuteGroupMembers.equals(call.method)) {
        unMuteGroupMembers(param, result);
      } else if (EMSDKMethod.fetchGroupMuteList.equals(call.method)) {
        fetchGroupMuteList(param, result);
      } else if (EMSDKMethod.muteAllMembers.equals(call.method)) {
        muteAllMembers(param, result);
      } else if (EMSDKMethod.unMuteAllMembers.equals(call.method)) {
        unMuteAllMembers(param, result);
      } else if (EMSDKMethod.addToGroupWhiteList.equals(call.method)) {
        addToGroupWhiteList(param, result);
      } else if (EMSDKMethod.removeFromGroupWhiteList.equals(call.method)) {
        removeFromGroupWhiteList(param, result);
      } else if (EMSDKMethod.checkIfInGroupWhiteList.equals(call.method)) {
        checkIfInGroupWhiteList(param, result);
      } else if (EMSDKMethod.fetchGroupWhiteList.equals(call.method)) {
        fetchGroupWhiteList(param, result);
      } else if (EMSDKMethod.updateGroupAnnouncement.equals(call.method)) {
        updateGroupAnnouncement(param, result);
      } else if (EMSDKMethod.fetchGroupAnnouncement.equals(call.method)) {
        fetchGroupAnnouncement(param, result);
      } else if (EMSDKMethod.uploadGroupSharedFile.equals(call.method)) {
        uploadGroupSharedFile(param, result);
      } else if (EMSDKMethod.deleteGroupSharedFile.equals(call.method)) {
        deleteGroupSharedFile(param, result);
      } else if (EMSDKMethod.fetchGroupSharedFileList.equals(call.method)) {
        fetchGroupSharedFileList(param, result);
      } else if (EMSDKMethod.downloadGroupSharedFile.equals(call.method)) {
        downloadGroupSharedFile(param, result);
      } else if (EMSDKMethod.updateGroupExtension.equals(call.method)) {
        updateGroupExtension(param, result);
      } else if (EMSDKMethod.getNoPushGroups.equals(call.method)) {
        getNoPushGroups(result);
      } else if (EMSDKMethod.acceptJoinGroup.equals(call.method)) {
        acceptJoinGroup(param, result);
      } else if (EMSDKMethod.declineJoinGroup.equals(call.method)) {
        declineJoinGroup(param, result);
      } else if (EMSDKMethod.acceptInvitationFromGroup.equals(call.method)) {
        acceptInvitationFromGroup(param, result);
      } else if (EMSDKMethod.declineInvitationFromGroup.equals(call.method)) {
        declineInvitationFromGroup(param, result);
      } else if (EMSDKMethod.updatePushServiceForGroup.equals(call.method)) {
        updatePushServiceForGroup(param, result);
      } else {
        super.onMethodCall(call, result);
      }
    } catch (JSONException ignored) {
    }
  }

  private void createGroup(JSONObject param, Result result) throws JSONException {
    String groupName = param.getString("groupName");
    EMGroupOptions options = EMGroupOptionsHelper.fromJson(param.getJSONObject("options"));
    String desc = param.getString("desc");
    JSONArray inviteMembers = param.getJSONArray("inviteMembers");
    String[] members = new String[inviteMembers.length()];
    for (int i = 0; i < inviteMembers.length(); i++) {
      members[i] = inviteMembers.getString(i);
    }
    String inviteReason = param.getString("inviteReason");

    EMValueWrapperCallBack<EMGroup> callBack =
        new EMValueWrapperCallBack<EMGroup>(result, EMSDKMethod.createGroup) {
          @Override
          public void onSuccess(EMGroup object) {
            updateObject(EMGroupHelper.toJson(object));
          }
        };

    EMClient.getInstance()
        .groupManager()
        .asyncCreateGroup(groupName, desc, members, inviteReason, options, callBack);
  }

  private void addGroupAdmin(JSONObject param, Result result) throws JSONException {
    String groupId = param.getString("groupId");
    String adminId = param.getString("adminId");

    EMValueWrapperCallBack<EMGroup> callBack =
        new EMValueWrapperCallBack<EMGroup>(result, EMSDKMethod.addGroupAdmin) {
          @Override
          public void onSuccess(EMGroup object) {
            super.updateObject(EMGroupHelper.toJson(object));
          }
        };

    EMClient.getInstance().groupManager().asyncAddGroupAdmin(groupId, adminId, callBack);
  }

  private void removeGroupAdmin(JSONObject param, Result result) throws JSONException {
    String groupId = param.getString("groupId");
    String adminId = param.getString("adminId");

    EMValueWrapperCallBack<EMGroup> callBack =
        new EMValueWrapperCallBack<EMGroup>(result, EMSDKMethod.removeGroupAdmin) {
          @Override
          public void onSuccess(EMGroup object) {
            super.updateObject(EMGroupHelper.toJson(object));
          }
        };

    EMClient.getInstance().groupManager().asyncRemoveGroupAdmin(groupId, adminId, callBack);
  }

  private void changeGroupOwner(JSONObject param, Result result) throws JSONException {
    String groupId = param.getString("groupId");
    String owner = param.getString("owner");

    EMValueWrapperCallBack<EMGroup> callBack =
        new EMValueWrapperCallBack<EMGroup>(result, EMSDKMethod.changeGroupOwner) {
          @Override
          public void onSuccess(EMGroup object) {
            super.updateObject(EMGroupHelper.toJson(object));
          }
        };

    EMClient.getInstance().groupManager().asyncChangeOwner(groupId, owner, callBack);
  }

  private void addUsersToGroup(JSONObject param, Result result) throws JSONException {
    String groupId = param.getString("groupId");
    JSONArray array = param.getJSONArray("members");
    String welcome = param.getString("welcome");

    String[] members = new String[array.length()];
    for (int i = 0; i < array.length(); i++) {
      members[i] = array.getString(i);
    }

    asyncRunnable(
        () -> {
          try {
            EMClient.getInstance().groupManager().addUsersToGroup(groupId, members, welcome);
            EMGroup group = EMClient.getInstance().groupManager().getGroup(groupId);
            onSuccess(result, EMSDKMethod.addUsersToGroup, EMGroupHelper.toJson(group));
          } catch (HyphenateException e) {
            onError(result, e);
          }
        });
  }

  private void removeUserFromGroup(JSONObject param, Result result) throws JSONException {
    String groupId = param.getString("groupId");
    JSONArray array = param.getJSONArray("members");

    List<String> members = new ArrayList<>();
    for (int i = 0; i < array.length(); i++) {
      members.add(array.getString(i));
    }
    EMWrapperCallBack callBack =
        new EMWrapperCallBack(result, EMSDKMethod.removeUserFromGroup, null) {
          @Override
          public void onSuccess() {
            EMGroup group = EMClient.getInstance().groupManager().getGroup(groupId);
            super.object = EMGroupHelper.toJson(group);
            super.onSuccess();
          }
        };
    EMClient.getInstance().groupManager().asyncRemoveUsersFromGroup(groupId, members, callBack);
  }

  private void joinGroup(JSONObject param, Result result) throws JSONException {
    String groupId = param.getString("groupId");

    EMWrapperCallBack callBack =
        new EMWrapperCallBack(result, EMSDKMethod.joinGroup, null) {
          @Override
          public void onSuccess() {
            EMGroup group = EMClient.getInstance().groupManager().getGroup(groupId);
            super.object = EMGroupHelper.toJson(group);
            super.onSuccess();
          }
        };

    EMClient.getInstance().groupManager().asyncJoinGroup(groupId, callBack);
  }

  private void applyJoinToGroup(JSONObject param, Result result) throws JSONException {
    String groupId = param.getString("groupId");
    String reason = param.getString("reason");

    EMWrapperCallBack callBack =
        new EMWrapperCallBack(result, EMSDKMethod.applyJoinToGroup, null) {
          @Override
          public void onSuccess() {
            EMGroup group = EMClient.getInstance().groupManager().getGroup(groupId);
            super.object = EMGroupHelper.toJson(group);
            super.onSuccess();
          }
        };

    EMClient.getInstance().groupManager().asyncApplyJoinToGroup(groupId, reason, callBack);
  }

  private void leaveGroup(JSONObject param, Result result) throws JSONException {
    String groupId = param.getString("groupId");
    EMClient.getInstance()
        .groupManager()
        .asyncLeaveGroup(groupId, new EMWrapperCallBack(result, EMSDKMethod.leaveGroup, true));
  }

  private void destroyGroup(JSONObject param, Result result) throws JSONException {
    String groupId = param.getString("groupId");
    EMClient.getInstance()
        .groupManager()
        .asyncDestroyGroup(groupId, new EMWrapperCallBack(result, EMSDKMethod.destroyGroup, true));
  }

  private void fetchGroupMembers(JSONObject param, Result result) throws JSONException {
    String groupId = param.getString("groupId");
    String cursor = param.getString("cursor");
    int pageSize = param.getInt("pageSize");

    EMValueWrapperCallBack<EMCursorResult<String>> callBack =
        new EMValueWrapperCallBack<EMCursorResult<String>>(result, EMSDKMethod.fetchGroupMembers) {
          @Override
          public void onSuccess(EMCursorResult<String> object) {
            updateObject(new EMCursorResultHelper<String>().toJson(object));
          }
        };

    EMClient.getInstance()
        .groupManager()
        .asyncFetchGroupMembers(groupId, cursor, pageSize, callBack);
  }

  private void getJoinedGroupsFromServer(JSONObject param, Result result) throws JSONException {
    int pageSize = param.getInt("pageSize");
    int pageNum = param.getInt("pageNum");

    EMValueWrapperCallBack<List<EMGroup>> callBack =
        new EMValueWrapperCallBack<List<EMGroup>>(result, EMSDKMethod.getJoinedGroupsFromServer) {
          @Override
          public void onSuccess(List<EMGroup> object) {
            List<Map<String, Object>> groupList = new ArrayList<>();
            for (EMGroup group : object) {
              groupList.add(EMGroupHelper.toJson(group));
            }
            updateObject(groupList);
          }
        };

    EMClient.getInstance()
        .groupManager()
        .asyncGetJoinedGroupsFromServer(pageNum, pageSize, callBack);
  }

  private void getAllGroups(Result result) {
    List<EMGroup> groups = EMClient.getInstance().groupManager().getAllGroups();
    onSuccess(result, EMSDKMethod.getAllGroups, groups);
  }

  private void getPublicGroupsFromServer(JSONObject param, Result result) throws JSONException {
    int pageSize = param.getInt("pageSize");
    String cursor = param.getString("cursor");

    EMValueWrapperCallBack<EMCursorResult<EMGroupInfo>> callBack =
        new EMValueWrapperCallBack<EMCursorResult<EMGroupInfo>>(
            result, EMSDKMethod.getPublicGroupsFromServer) {
          @Override
          public void onSuccess(EMCursorResult<EMGroupInfo> object) {
            updateObject(new EMCursorResultHelper<EMGroupInfo>().toJson(object));
          }
        };

    EMClient.getInstance()
        .groupManager()
        .asyncGetPublicGroupsFromServer(pageSize, cursor, callBack);
  }

  private void changeGroupName(JSONObject param, Result result) throws JSONException {
    String groupId = param.getString("groupId");
    String name = param.getString("name");

    EMWrapperCallBack callBack =
        new EMWrapperCallBack(result, EMSDKMethod.changeGroupName, null) {
          @Override
          public void onSuccess() {
            EMGroup group = EMClient.getInstance().groupManager().getGroup(groupId);
            super.object = EMGroupHelper.toJson(group);
            super.onSuccess();
          }
        };

    EMClient.getInstance().groupManager().asyncChangeGroupName(groupId, name, callBack);
  }

  private void changeGroupDescription(JSONObject param, Result result) throws JSONException {
    String groupId = param.getString("groupId");
    String desc = param.getString("desc");

    EMWrapperCallBack callBack =
        new EMWrapperCallBack(result, EMSDKMethod.changeGroupDescription, null) {
          @Override
          public void onSuccess() {
            EMGroup group = EMClient.getInstance().groupManager().getGroup(groupId);
            super.object = EMGroupHelper.toJson(group);
            super.onSuccess();
          }
        };

    EMClient.getInstance().groupManager().asyncChangeGroupDescription(groupId, desc, callBack);
  }

  private void getGroup(JSONObject param, Result result) throws JSONException {
    String groupId = param.getString("groupId");
    EMGroup group = EMClient.getInstance().groupManager().getGroup(groupId);
    if (group != null) {
      onSuccess(result, EMSDKMethod.getGroup, EMGroupHelper.toJson(group));
    } else {
      onSuccess(result, EMSDKMethod.getGroup, null);
    }
  }

  private void getGroupFromServer(JSONObject param, Result result) throws JSONException {
    String groupId = param.getString("groupId");

    EMValueWrapperCallBack<EMGroup> callBack =
        new EMValueWrapperCallBack<EMGroup>(result, EMSDKMethod.getGroupFromServer) {
          @Override
          public void onSuccess(EMGroup object) {
            updateObject(EMGroupHelper.toJson(object));
          }
        };

    EMClient.getInstance().groupManager().asyncGetGroupFromServer(groupId, callBack);
  }

  private void blockGroupMessage(JSONObject param, Result result) throws JSONException {
    String groupId = param.getString("groupId");

    EMWrapperCallBack callBack =
        new EMWrapperCallBack(result, EMSDKMethod.blockGroupMessage, null) {
          @Override
          public void onSuccess() {
            EMGroup group = EMClient.getInstance().groupManager().getGroup(groupId);
            super.object = EMGroupHelper.toJson(group);
            super.onSuccess();
          }
        };

    EMClient.getInstance().groupManager().asyncBlockGroupMessage(groupId, callBack);
  }

  private void unblockGroupMessage(JSONObject param, Result result) throws JSONException {
    String groupId = param.getString("groupId");

    EMWrapperCallBack callBack =
        new EMWrapperCallBack(result, EMSDKMethod.unblockGroupMessage, null) {
          @Override
          public void onSuccess() {
            EMGroup group = EMClient.getInstance().groupManager().getGroup(groupId);
            super.object = EMGroupHelper.toJson(group);
            super.onSuccess();
          }
        };

    EMClient.getInstance().groupManager().asyncUnblockGroupMessage(groupId, callBack);
  }

  private void blockUser(JSONObject param, Result result) throws JSONException {
    String groupId = param.getString("groupId");
    JSONArray array = param.getJSONArray("members");
    List<String> members = new ArrayList<>();
    for (int i = 0; i < array.length(); i++) {
      members.add(array.getString(i));
    }

    EMWrapperCallBack callBack =
        new EMWrapperCallBack(result, EMSDKMethod.blockUser, null) {
          @Override
          public void onSuccess() {
            EMGroup group = EMClient.getInstance().groupManager().getGroup(groupId);
            super.object = EMGroupHelper.toJson(group);
            super.onSuccess();
          }
        };

    EMClient.getInstance().groupManager().asyncBlockUsers(groupId, members, callBack);
  }

  private void unblockUser(JSONObject param, Result result) throws JSONException {
    String groupId = param.getString("groupId");
    JSONArray array = param.getJSONArray("members");
    List<String> members = new ArrayList<>();
    for (int i = 0; i < array.length(); i++) {
      members.add(array.getString(i));
    }

    EMWrapperCallBack callBack =
        new EMWrapperCallBack(result, EMSDKMethod.unblockUser, null) {
          @Override
          public void onSuccess() {
            EMGroup group = EMClient.getInstance().groupManager().getGroup(groupId);
            super.object = EMGroupHelper.toJson(group);
            super.onSuccess();
          }
        };

    EMClient.getInstance().groupManager().asyncUnblockUsers(groupId, members, callBack);
  }

  private void getBlockedUsers(JSONObject param, Result result) throws JSONException {
    String groupId = param.getString("groupId");
    int pageNum = param.getInt("pageNum");
    int pageSize = param.getInt("pageSize");

    EMClient.getInstance()
        .groupManager()
        .asyncGetBlockedUsers(
            groupId,
            pageNum,
            pageSize,
            new EMValueWrapperCallBack<>(result, EMSDKMethod.getBlockedUsers));
  }

  private void muteGroupMembers(JSONObject param, Result result) throws JSONException {
    String groupId = param.getString("groupId");
    int duration = param.getInt("duration");
    JSONArray array = param.getJSONArray("members");
    List<String> members = new ArrayList<>();
    for (int i = 0; i < array.length(); i++) {
      members.add(array.getString(i));
    }

    EMValueWrapperCallBack<EMGroup> callBack =
        new EMValueWrapperCallBack<EMGroup>(result, EMSDKMethod.muteGroupMembers) {
          @Override
          public void onSuccess(EMGroup object) {
            super.updateObject(EMGroupHelper.toJson(object));
          }
        };

    EMClient.getInstance()
        .groupManager()
        .aysncMuteGroupMembers(groupId, members, duration, callBack);
  }

  private void unMuteGroupMembers(JSONObject param, Result result) throws JSONException {
    String groupId = param.getString("groupId");
    JSONArray array = param.getJSONArray("members");
    List<String> members = new ArrayList<>();
    for (int i = 0; i < array.length(); i++) {
      members.add(array.getString(i));
    }

    EMValueWrapperCallBack<EMGroup> callBack =
        new EMValueWrapperCallBack<EMGroup>(result, EMSDKMethod.unMuteGroupMembers) {
          @Override
          public void onSuccess(EMGroup object) {
            super.updateObject(EMGroupHelper.toJson(object));
          }
        };

    EMClient.getInstance().groupManager().asyncUnMuteGroupMembers(groupId, members, callBack);
  }

  private void fetchGroupMuteList(JSONObject param, Result result) throws JSONException {
    String groupId = param.getString("groupId");
    int pageNum = param.getInt("pageNum");
    int pageSize = param.getInt("pageSize");

    EMValueWrapperCallBack<Map<String, Long>> callBack =
        new EMValueWrapperCallBack<Map<String, Long>>(result, EMSDKMethod.fetchGroupMuteList) {
          @Override
          public void onSuccess(Map<String, Long> object) {
            updateObject(object.keySet().toArray());
          }
        };

    EMClient.getInstance()
        .groupManager()
        .asyncFetchGroupMuteList(groupId, pageNum, pageSize, callBack);
  }

  private void muteAllMembers(JSONObject param, Result result) throws JSONException {
    String groupId = param.getString("groupId");

    EMValueWrapperCallBack<EMGroup> callBack =
        new EMValueWrapperCallBack<EMGroup>(result, EMSDKMethod.muteAllMembers) {
          @Override
          public void onSuccess(EMGroup object) {
            super.updateObject(EMGroupHelper.toJson(object));
          }
        };

    EMClient.getInstance().groupManager().muteAllMembers(groupId, callBack);
  }

  private void unMuteAllMembers(JSONObject param, Result result) throws JSONException {
    String groupId = param.getString("groupId");

    EMValueWrapperCallBack<EMGroup> callBack =
        new EMValueWrapperCallBack<EMGroup>(result, EMSDKMethod.unMuteAllMembers) {
          @Override
          public void onSuccess(EMGroup object) {
            super.updateObject(EMGroupHelper.toJson(object));
          }
        };

    EMClient.getInstance().groupManager().unmuteAllMembers(groupId, callBack);
  }

  private void addToGroupWhiteList(JSONObject param, Result result) throws JSONException {
    String groupId = param.getString("groupId");
    JSONArray array = param.getJSONArray("members");
    List<String> members = new ArrayList<>();
    for (int i = 0; i < array.length(); i++) {
      members.add(array.getString(i));
    }

    EMWrapperCallBack callBack =
        new EMWrapperCallBack(result, EMSDKMethod.addToGroupWhiteList, null) {
          @Override
          public void onSuccess() {
            EMGroup group = EMClient.getInstance().groupManager().getGroup(groupId);
            super.object = EMGroupHelper.toJson(group);
            super.onSuccess();
          }
        };

    EMClient.getInstance().groupManager().addToGroupWhiteList(groupId, members, callBack);
  }

  private void removeFromGroupWhiteList(JSONObject param, Result result) throws JSONException {
    String groupId = param.getString("groupId");
    JSONArray array = param.getJSONArray("members");
    List<String> members = new ArrayList<>();
    for (int i = 0; i < array.length(); i++) {
      members.add(array.getString(i));
    }

    EMWrapperCallBack callBack =
        new EMWrapperCallBack(result, EMSDKMethod.removeFromGroupWhiteList, null) {
          @Override
          public void onSuccess() {
            EMGroup group = EMClient.getInstance().groupManager().getGroup(groupId);
            super.object = EMGroupHelper.toJson(group);
            super.onSuccess();
          }
        };

    EMClient.getInstance().groupManager().removeFromGroupWhiteList(groupId, members, callBack);
  }

  private void checkIfInGroupWhiteList(JSONObject param, Result result) throws JSONException {
    String groupId = param.getString("groupId");
    EMClient.getInstance()
        .groupManager()
        .checkIfInGroupWhiteList(
            groupId, new EMValueWrapperCallBack<>(result, EMSDKMethod.checkIfInGroupWhiteList));
  }

  private void fetchGroupWhiteList(JSONObject param, Result result) throws JSONException {
    String groupId = param.getString("groupId");
    EMClient.getInstance()
        .groupManager()
        .fetchGroupWhiteList(
            groupId, new EMValueWrapperCallBack<>(result, EMSDKMethod.fetchGroupWhiteList));
  }

  private void fetchGroupAnnouncement(JSONObject param, Result result) throws JSONException {
    String groupId = param.getString("groupId");
    EMClient.getInstance()
        .groupManager()
        .asyncFetchGroupAnnouncement(
            groupId, new EMValueWrapperCallBack<>(result, EMSDKMethod.fetchGroupAnnouncement));
  }

  private void updateGroupAnnouncement(JSONObject param, Result result) throws JSONException {
    String groupId = param.getString("groupId");
    String announcement = param.getString("announcement");

    EMWrapperCallBack callBack =
        new EMWrapperCallBack(result, EMSDKMethod.updateGroupAnnouncement, null) {
          @Override
          public void onSuccess() {
            EMGroup group = EMClient.getInstance().groupManager().getGroup(groupId);
            super.object = EMGroupHelper.toJson(group);
            super.onSuccess();
          }
        };

    EMClient.getInstance()
        .groupManager()
        .asyncUpdateGroupAnnouncement(groupId, announcement, callBack);
  }

  private void uploadGroupSharedFile(JSONObject param, Result result) throws JSONException {
    String groupId = param.getString("groupId");
    String filePath = param.getString("filePath");

    EMClient.getInstance()
        .groupManager()
        .asyncUploadGroupSharedFile(
            groupId,
            filePath,
            new EMWrapperCallBack(result, EMSDKMethod.uploadGroupSharedFile, true));
  }

  private void deleteGroupSharedFile(JSONObject param, Result result) throws JSONException {
    String groupId = param.getString("groupId");
    String fileId = param.getString("fileId");

    EMClient.getInstance()
        .groupManager()
        .asyncDeleteGroupSharedFile(
            groupId,
            fileId,
            new EMWrapperCallBack(result, EMSDKMethod.deleteGroupSharedFile, true));
  }

  private void fetchGroupSharedFileList(JSONObject param, Result result) throws JSONException {
    String groupId = param.getString("groupId");
    int pageNum = param.getInt("pageNum");
    int pageSize = param.getInt("pageSize");

    EMValueWrapperCallBack<List<EMMucSharedFile>> callBack =
        new EMValueWrapperCallBack<List<EMMucSharedFile>>(
            result, EMSDKMethod.fetchGroupSharedFileList) {
          @Override
          public void onSuccess(List<EMMucSharedFile> object) {
            List<Map<String, Object>> fileList = new ArrayList<>();
            for (EMMucSharedFile file : object) {
              fileList.add(EMMucSharedFileHelper.toJson(file));
            }
            updateObject(fileList);
          }
        };

    EMClient.getInstance()
        .groupManager()
        .asyncFetchGroupSharedFileList(groupId, pageNum, pageSize, callBack);
  }

  private void downloadGroupSharedFile(JSONObject param, Result result) throws JSONException {
    String groupId = param.getString("groupId");
    String fileId = param.getString("fileId");
    String savePath = param.getString("savePath");

    EMClient.getInstance()
        .groupManager()
        .asyncDownloadGroupSharedFile(
            groupId,
            fileId,
            savePath,
            new EMWrapperCallBack(result, EMSDKMethod.downloadGroupSharedFile, true));
  }

  private void updateGroupExtension(JSONObject param, Result result) throws JSONException {
    String groupId = param.getString("groupId");
    String ext = param.getString("ext");

    asyncRunnable(
        () -> {
          try {
            EMGroup group =
                EMClient.getInstance().groupManager().updateGroupExtension(groupId, ext);
            onSuccess(result, EMSDKMethod.updateGroupExtension, EMGroupHelper.toJson(group));
          } catch (HyphenateException e) {
            onError(result, e);
          }
        });
  }

  private void getNoPushGroups(Result result) {
    asyncRunnable(
        () -> {
          List<String> groups = EMClient.getInstance().pushManager().getNoPushGroups();
          onSuccess(result, EMSDKMethod.getNoPushGroups, groups);
        });
  }

  private void acceptJoinGroup(JSONObject param, Result result) throws JSONException {
    String groupId = param.getString("groupId");
    String username = param.getString("username");

    EMWrapperCallBack callBack =
        new EMWrapperCallBack(result, EMSDKMethod.acceptJoinGroup, null) {
          @Override
          public void onSuccess() {
            EMGroup group = EMClient.getInstance().groupManager().getGroup(groupId);
            super.object = EMGroupHelper.toJson(group);
            super.onSuccess();
          }
        };

    EMClient.getInstance().groupManager().asyncAcceptApplication(username, groupId, callBack);
  }

  private void declineJoinGroup(JSONObject param, Result result) throws JSONException {
    String groupId = param.getString("groupId");
    String username = param.getString("username");
    String reason = param.getString("reason");

    EMWrapperCallBack callBack =
        new EMWrapperCallBack(result, EMSDKMethod.declineJoinGroup, null) {
          @Override
          public void onSuccess() {
            EMGroup group = EMClient.getInstance().groupManager().getGroup(groupId);
            super.object = EMGroupHelper.toJson(group);
            super.onSuccess();
          }
        };

    EMClient.getInstance()
        .groupManager()
        .asyncDeclineApplication(username, groupId, reason, callBack);
  }

  private void acceptInvitationFromGroup(JSONObject param, Result result) throws JSONException {
    String groupId = param.getString("groupId");
    String inviter = param.getString("inviter");

    EMValueWrapperCallBack<EMGroup> callBack =
        new EMValueWrapperCallBack<EMGroup>(result, EMSDKMethod.acceptInvitationFromGroup) {
          @Override
          public void onSuccess(EMGroup object) {
            super.updateObject(EMGroupHelper.toJson(object));
          }
        };

    EMClient.getInstance().groupManager().asyncAcceptInvitation(groupId, inviter, callBack);
  }

  private void declineInvitationFromGroup(JSONObject param, Result result) throws JSONException {
    String groupId = param.getString("groupId");
    String inviter = param.getString("inviter");
    String reason = param.getString("reason");

    EMWrapperCallBack callBack =
        new EMWrapperCallBack(result, EMSDKMethod.declineInvitationFromGroup, null) {
          @Override
          public void onSuccess() {
            EMGroup group = EMClient.getInstance().groupManager().getGroup(groupId);
            super.object = EMGroupHelper.toJson(group);
            super.onSuccess();
          }
        };

    EMClient.getInstance()
        .groupManager()
        .asyncDeclineInvitation(groupId, inviter, reason, callBack);
  }

  private void updatePushServiceForGroup(JSONObject param, Result result) throws JSONException {
    String groupId = param.getString("groupId");
    boolean enable = param.getBoolean("enable");
    List<String> list = new ArrayList<>();
    list.add(groupId);

    asyncRunnable(
        () -> {
          try {
            EMClient.getInstance().pushManager().updatePushServiceForGroup(list, enable);
            EMGroup group = EMClient.getInstance().groupManager().getGroup(groupId);
            onSuccess(result, EMSDKMethod.updatePushServiceForGroup, EMGroupHelper.toJson(group));
          } catch (HyphenateException e) {
            onError(result, e);
          }
        });
  }

  private void unsetListener() {
    groupChangeListener = null;
  }

  private void setListener() {
    if (groupChangeListener == null) {
      groupChangeListener =
          new EMGroupChangeListener() {

            @Override
            public void onWhiteListAdded(String groupId, List<String> whitelist) {}

            @Override
            public void onWhiteListRemoved(String groupId, List<String> whitelist) {}

            @Override
            public void onAllMemberMuteStateChanged(String groupId, boolean isMuted) {}

            @Override
            public void onInvitationReceived(
                String groupId, String groupName, String inviter, String reason) {
              Map<String, Object> data = new HashMap<>();
              data.put("type", "onInvitationReceived");
              data.put("groupId", groupId);
              data.put("groupName", groupName);
              data.put("inviter", inviter);
              data.put("reason", reason);
              post(() -> channel.invokeMethod(EMSDKMethod.onGroupChanged, data));
            }

            @Override
            public void onRequestToJoinReceived(
                String groupId, String groupName, String applicant, String reason) {
              Map<String, Object> data = new HashMap<>();
              data.put("type", "onRequestToJoinReceived");
              data.put("groupId", groupId);
              data.put("groupName", groupName);
              data.put("applicant", applicant);
              data.put("reason", reason);
              post(() -> channel.invokeMethod(EMSDKMethod.onGroupChanged, data));
            }

            @Override
            public void onRequestToJoinAccepted(String groupId, String groupName, String accepter) {
              Map<String, Object> data = new HashMap<>();
              data.put("type", "onRequestToJoinAccepted");
              data.put("groupId", groupId);
              data.put("groupName", groupName);
              data.put("accepter", accepter);
              post(() -> channel.invokeMethod(EMSDKMethod.onGroupChanged, data));
            }

            @Override
            public void onRequestToJoinDeclined(
                String groupId, String groupName, String decliner, String reason) {
              Map<String, Object> data = new HashMap<>();
              data.put("type", "onRequestToJoinDeclined");
              data.put("groupId", groupId);
              data.put("groupName", groupName);
              data.put("decliner", decliner);
              data.put("reason", reason);
              post(() -> channel.invokeMethod(EMSDKMethod.onGroupChanged, data));
            }

            @Override
            public void onInvitationAccepted(String groupId, String invitee, String reason) {
              Map<String, Object> data = new HashMap<>();
              data.put("type", "onInvitationAccepted");
              data.put("groupId", groupId);
              data.put("invitee", invitee);
              data.put("reason", reason);
              post(() -> channel.invokeMethod(EMSDKMethod.onGroupChanged, data));
            }

            @Override
            public void onInvitationDeclined(String groupId, String invitee, String reason) {
              Map<String, Object> data = new HashMap<>();
              data.put("type", "onInvitationDeclined");
              data.put("groupId", groupId);
              data.put("invitee", invitee);
              data.put("reason", reason);
              post(() -> channel.invokeMethod(EMSDKMethod.onGroupChanged, data));
            }

            @Override
            public void onUserRemoved(String groupId, String groupName) {
              Map<String, Object> data = new HashMap<>();
              data.put("type", "onUserRemoved");
              data.put("groupId", groupId);
              data.put("groupName", groupName);
              post(() -> channel.invokeMethod(EMSDKMethod.onGroupChanged, data));
            }

            @Override
            public void onGroupDestroyed(String groupId, String groupName) {
              Map<String, Object> data = new HashMap<>();
              data.put("type", "onGroupDestroyed");
              data.put("groupId", groupId);
              data.put("groupName", groupName);
              post(() -> channel.invokeMethod(EMSDKMethod.onGroupChanged, data));
            }

            @Override
            public void onAutoAcceptInvitationFromGroup(
                String groupId, String inviter, String inviteMessage) {
              Map<String, Object> data = new HashMap<>();
              data.put("type", "onAutoAcceptInvitationFromGroup");
              data.put("groupId", groupId);
              data.put("inviter", inviter);
              data.put("inviteMessage", inviteMessage);
              post(() -> channel.invokeMethod(EMSDKMethod.onGroupChanged, data));
            }

            @Override
            public void onMuteListAdded(String groupId, List<String> mutes, long muteExpire) {
              Map<String, Object> data = new HashMap<>();
              data.put("type", "onMuteListAdded");
              data.put("groupId", groupId);
              data.put("mutes", mutes);
              data.put("muteExpire", muteExpire);
              post(() -> channel.invokeMethod(EMSDKMethod.onGroupChanged, data));
            }

            @Override
            public void onMuteListRemoved(String groupId, List<String> mutes) {
              Map<String, Object> data = new HashMap<>();
              data.put("type", "onMuteListRemoved");
              data.put("groupId", groupId);
              data.put("mutes", mutes);
              post(() -> channel.invokeMethod(EMSDKMethod.onGroupChanged, data));
            }

            @Override
            public void onAdminAdded(String groupId, String administrator) {
              Map<String, Object> data = new HashMap<>();
              data.put("type", "onAdminAdded");
              data.put("groupId", groupId);
              data.put("administrator", administrator);
              post(() -> channel.invokeMethod(EMSDKMethod.onGroupChanged, data));
            }

            @Override
            public void onAdminRemoved(String groupId, String administrator) {
              Map<String, Object> data = new HashMap<>();
              data.put("type", "onAdminRemoved");
              data.put("groupId", groupId);
              data.put("administrator", administrator);
              post(() -> channel.invokeMethod(EMSDKMethod.onGroupChanged, data));
            }

            @Override
            public void onOwnerChanged(String groupId, String newOwner, String oldOwner) {
              Map<String, Object> data = new HashMap<>();
              data.put("type", "onOwnerChanged");
              data.put("groupId", groupId);
              data.put("newOwner", newOwner);
              data.put("oldOwner", oldOwner);
              post(() -> channel.invokeMethod(EMSDKMethod.onGroupChanged, data));
            }

            @Override
            public void onMemberJoined(String groupId, String member) {
              Map<String, Object> data = new HashMap<>();
              data.put("type", "onMemberJoined");
              data.put("groupId", groupId);
              data.put("member", member);
              post(() -> channel.invokeMethod(EMSDKMethod.onGroupChanged, data));
            }

            @Override
            public void onMemberExited(String groupId, String member) {
              EMLog.e("_emGroupManagerWrapper", "onMemberExited");
              Map<String, Object> data = new HashMap<>();
              data.put("type", "onMemberExited");
              data.put("groupId", groupId);
              data.put("member", member);
              post(() -> channel.invokeMethod(EMSDKMethod.onGroupChanged, data));
            }

            @Override
            public void onAnnouncementChanged(String groupId, String announcement) {
              EMLog.e("_emGroupManagerWrapper", "onAnnouncementChanged");
              Map<String, Object> data = new HashMap<>();
              data.put("type", "onAnnouncementChanged");
              data.put("groupId", groupId);
              data.put("announcement", announcement);
              post(() -> channel.invokeMethod(EMSDKMethod.onGroupChanged, data));
            }

            @Override
            public void onSharedFileAdded(String groupId, EMMucSharedFile sharedFile) {
              EMLog.e("_emGroupManagerWrapper", "onSharedFileAdded");
              Map<String, Object> data = new HashMap<>();
              data.put("type", "onSharedFileAdded");
              data.put("groupId", groupId);
              data.put("sharedFile", EMMucSharedFileHelper.toJson(sharedFile));
              post(() -> channel.invokeMethod(EMSDKMethod.onGroupChanged, data));
            }

            @Override
            public void onSharedFileDeleted(String groupId, String fileId) {
              EMLog.e("_emGroupManagerWrapper", "onSharedFileDeleted");
              Map<String, Object> data = new HashMap<>();
              data.put("type", "onSharedFileDeleted");
              data.put("groupId", groupId);
              data.put("fileId", fileId);
              post(() -> channel.invokeMethod(EMSDKMethod.onGroupChanged, data));
            }
          };
    }
  }

  private void registerListener() {
    EMClient.getInstance().groupManager().addGroupChangeListener(groupChangeListener);
  }

  private void unregisterListener() {
    EMClient.getInstance().groupManager().removeGroupChangeListener(groupChangeListener);
  }
}
