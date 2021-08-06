package com.easemob.im_flutter_sdk;

import androidx.annotation.NonNull;

import com.hyphenate.EMContactListener;
import com.hyphenate.chat.EMClient;
import com.hyphenate.exceptions.HyphenateException;

import org.json.JSONException;
import org.json.JSONObject;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import io.flutter.embedding.engine.plugins.FlutterPlugin;
import io.flutter.plugin.common.MethodCall;
import io.flutter.plugin.common.MethodChannel.Result;

public class EMContactManagerWrapper extends EMWrapper {
  private EMContactListener contactListener;

  public EMContactManagerWrapper() {
    super("em_contact_manager");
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
  public void onMethodCall(@NonNull MethodCall call, @NonNull Result result) {

    JSONObject param = (JSONObject) call.arguments;
    try {
      if (EMSDKMethod.getAllContactsFromServer.equals(call.method)) {
        getAllContactsFromServer(result);
      } else if (EMSDKMethod.getContactsFromLocal.equals(call.method)) {
        getContactsFromLocal(result);
      } else if (EMSDKMethod.addContact.equals(call.method)) {
        addContact(param, result);
      } else if (EMSDKMethod.deleteContact.equals(call.method)) {
        deleteContact(param, result);
      } else if (EMSDKMethod.acceptInvitation.equals(call.method)) {
        acceptInvitation(param, result);
      } else if (EMSDKMethod.declineInvitation.equals(call.method)) {
        declineInvitation(param, result);
      } else if (EMSDKMethod.getBlockListFromServer.equals(call.method)) {
        getBlockListFromServer(result);
      } else if (EMSDKMethod.addUserToBlockList.equals(call.method)) {
        addUserToBlockList(param, result);
      } else if (EMSDKMethod.removeUserFromBlockList.equals(call.method)) {
        removeUserFromBlockList(param, result);
      } else if (EMSDKMethod.getSelfIdsOnOtherPlatform.equals(call.method)) {
        getSelfIdsOnOtherPlatform(result);
      } else {
        super.onMethodCall(call, result);
      }
    } catch (JSONException e) {
      e.printStackTrace();
    }
  }

  private void getAllContactsFromServer(Result result) {
    asyncRunnable(
        () -> {
          try {
            List<String> contacts =
                EMClient.getInstance().contactManager().getAllContactsFromServer();
            onSuccess(result, EMSDKMethod.getAllContactsFromServer, contacts);
          } catch (HyphenateException e) {
            onError(result, e);
          }
        });
  }

  private void getContactsFromLocal(Result result) {
    asyncRunnable(
        () -> {
          try {
            List<String> contacts = EMClient.getInstance().contactManager().getContactsFromLocal();
            onSuccess(result, EMSDKMethod.getContactsFromLocal, contacts);
          } catch (HyphenateException e) {
            onError(result, e);
          }
        });
  }

  private void addContact(JSONObject param, Result result) throws JSONException {
    String username = param.getString("username");
    String reason = param.getString("reason");

    asyncRunnable(
        () -> {
          try {
            EMClient.getInstance().contactManager().addContact(username, reason);
            onSuccess(result, EMSDKMethod.addContact, true);
          } catch (HyphenateException e) {
            onError(result, e);
          }
        });
  }

  private void deleteContact(JSONObject param, Result result) throws JSONException {
    String username = param.getString("username");
    boolean keepConversation = param.getBoolean("keepConversation");
    asyncRunnable(
        () -> {
          try {
            EMClient.getInstance().contactManager().deleteContact(username, keepConversation);
            onSuccess(result, EMSDKMethod.deleteContact, true);
          } catch (HyphenateException e) {
            onError(result, e);
          }
        });
  }

  private void acceptInvitation(JSONObject params, Result result) throws JSONException {
    String username = params.getString("username");
    asyncRunnable(
        () -> {
          try {
            EMClient.getInstance().contactManager().acceptInvitation(username);
            onSuccess(result, EMSDKMethod.acceptInvitation, true);
          } catch (HyphenateException e) {
            onError(result, e);
          }
        });
  }

  private void declineInvitation(JSONObject params, Result result) throws JSONException {
    String username = params.getString("username");
    asyncRunnable(
        () -> {
          try {
            EMClient.getInstance().contactManager().declineInvitation(username);
            onSuccess(result, EMSDKMethod.declineInvitation, true);
          } catch (HyphenateException e) {
            onError(result, e);
          }
        });
  }

  private void getBlockListFromServer(Result result) {
    asyncRunnable(
        () -> {
          try {
            List<String> contacts =
                EMClient.getInstance().contactManager().getBlackListFromServer();
            onSuccess(result, EMSDKMethod.getBlockListFromServer, contacts);
          } catch (HyphenateException e) {
            onError(result, e);
          }
        });
  }

  private void addUserToBlockList(JSONObject params, Result result) throws JSONException {
    String username = params.getString("username");
    asyncRunnable(
        () -> {
          try {
            EMClient.getInstance().contactManager().addUserToBlackList(username, false);
            onSuccess(result, EMSDKMethod.addUserToBlockList, true);
          } catch (HyphenateException e) {
            onError(result, e);
          }
        });
  }

  private void removeUserFromBlockList(JSONObject params, Result result) throws JSONException {
    String username = params.getString("username");
    asyncRunnable(
        () -> {
          try {
            EMClient.getInstance().contactManager().removeUserFromBlackList(username);
            onSuccess(result, EMSDKMethod.removeUserFromBlockList, true);
          } catch (HyphenateException e) {
            onError(result, e);
          }
        });
  }

  private void getSelfIdsOnOtherPlatform(Result result) {
    asyncRunnable(
        () -> {
          try {
            List<String> platforms =
                EMClient.getInstance().contactManager().getSelfIdsOnOtherPlatform();
            onSuccess(result, EMSDKMethod.getSelfIdsOnOtherPlatform, platforms);
          } catch (HyphenateException e) {
            onError(result, e);
          }
        });
  }

  private void unsetListener() {
    contactListener = null;
  }

  private void setListener() {
    if (contactListener == null) {
      contactListener =
          new EMContactListener() {
            @Override
            public void onContactAdded(String userName) {
              Map<String, Object> data = new HashMap<>();
              data.put("type", "onContactAdded");
              data.put("username", userName);
              post(() -> channel.invokeMethod(EMSDKMethod.onContactChanged, data));
            }

            @Override
            public void onContactDeleted(String userName) {
              Map<String, Object> data = new HashMap<>();
              data.put("type", "onContactDeleted");
              data.put("username", userName);
              post(() -> channel.invokeMethod(EMSDKMethod.onContactChanged, data));
            }

            @Override
            public void onContactInvited(String userName, String reason) {
              Map<String, Object> data = new HashMap<>();
              data.put("type", "onContactInvited");
              data.put("username", userName);
              data.put("reason", reason);
              post(() -> channel.invokeMethod(EMSDKMethod.onContactChanged, data));
            }

            @Override
            public void onFriendRequestAccepted(String userName) {
              Map<String, Object> data = new HashMap<>();
              data.put("type", "onFriendRequestAccepted");
              data.put("username", userName);
              post(() -> channel.invokeMethod(EMSDKMethod.onContactChanged, data));
            }

            @Override
            public void onFriendRequestDeclined(String userName) {
              Map<String, Object> data = new HashMap<>();
              data.put("type", "onFriendRequestDeclined");
              data.put("username", userName);
              post(() -> channel.invokeMethod(EMSDKMethod.onContactChanged, data));
            }
          };
    }
  }

  private void registerListener() {
    EMClient.getInstance().contactManager().setContactListener(contactListener);
  }

  private void unregisterListener() {
    EMClient.getInstance().contactManager().removeContactListener(contactListener);
  }
}
