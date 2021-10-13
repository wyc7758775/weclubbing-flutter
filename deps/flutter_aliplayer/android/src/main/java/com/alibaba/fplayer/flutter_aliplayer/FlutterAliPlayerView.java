package com.alibaba.fplayer.flutter_aliplayer;

import android.content.Context;
import android.graphics.SurfaceTexture;
import android.os.Handler;
import android.os.Message;
import android.view.Surface;
import android.view.TextureView;
import android.view.View;

import com.aliyun.player.IPlayer;

import java.lang.ref.WeakReference;

import io.flutter.plugin.platform.PlatformView;

public class FlutterAliPlayerView implements PlatformView {

  private static final int ALIYUN_PLAYER_SET_SURFACE = 0x0001;
  private IPlayer mPlayer;
  private final int mViewId;
  private final FlutterAliPlayerViewHandler mHandler = new FlutterAliPlayerViewHandler(this);

  private final TextureView mTextureView;
  private Surface mSurface;

  public FlutterAliPlayerView(Context context, int viewId) {
    this.mViewId = viewId;
    mTextureView = new TextureView(context);
    initRenderView(mTextureView);
  }

  public void setPlayer(IPlayer player) {
    this.mPlayer = player;
    mHandler.sendEmptyMessage(ALIYUN_PLAYER_SET_SURFACE);
  }

  @Override
  public View getView() {
    return mTextureView;
  }

  @Override
  public void dispose() {
    if (mFlutterAliPlayerViewListener != null) {
      mFlutterAliPlayerViewListener.onDispose(mViewId);
    }
  }

  private void initRenderView(TextureView mTextureView) {
    if (mTextureView != null) {
      mTextureView.setSurfaceTextureListener(
          new TextureView.SurfaceTextureListener() {
            @Override
            public void onSurfaceTextureAvailable(SurfaceTexture surface, int width, int height) {
              mSurface = new Surface(surface);
              mHandler.sendEmptyMessage(ALIYUN_PLAYER_SET_SURFACE);
            }

            @Override
            public void onSurfaceTextureSizeChanged(SurfaceTexture surface, int width, int height) {
              if (mPlayer != null) {
                mPlayer.surfaceChanged();
              }
            }

            @Override
            public boolean onSurfaceTextureDestroyed(SurfaceTexture surface) {
              if (mPlayer != null) {
                mPlayer.setSurface(null);
              }
              return false;
            }

            @Override
            public void onSurfaceTextureUpdated(SurfaceTexture surface) {}
          });
    }
  }

  public interface FlutterAliPlayerViewListener {
    void onDispose(int viewId);
  }

  private FlutterAliPlayerViewListener mFlutterAliPlayerViewListener;

  public void setFlutterAliPlayerViewListener(FlutterAliPlayerViewListener listener) {
    this.mFlutterAliPlayerViewListener = listener;
  }

  private static class FlutterAliPlayerViewHandler extends Handler {

    private final WeakReference<FlutterAliPlayerView> mWeakReference;

    public FlutterAliPlayerViewHandler(FlutterAliPlayerView flutterAliPlayerView) {
      mWeakReference = new WeakReference<>(flutterAliPlayerView);
    }

    @Override
    public void handleMessage(Message msg) {
      super.handleMessage(msg);
      FlutterAliPlayerView flutterAliPlayerView = mWeakReference.get();
      if (flutterAliPlayerView == null) {
        return;
      }
      if (msg.what == ALIYUN_PLAYER_SET_SURFACE) {
        if (flutterAliPlayerView.mPlayer != null && flutterAliPlayerView.mSurface != null) {
          flutterAliPlayerView.mPlayer.setSurface(flutterAliPlayerView.mSurface);
        }
      }
    }
  }
}
