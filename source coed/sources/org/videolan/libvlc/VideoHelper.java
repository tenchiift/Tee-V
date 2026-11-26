package org.videolan.libvlc;

import android.app.Activity;
import android.os.Handler;
import android.util.Log;
import android.view.SurfaceView;
import android.view.TextureView;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewStub;
import android.widget.FrameLayout;
import androidx.appcompat.widget.p;
import org.videolan.libvlc.interfaces.IMedia;
import org.videolan.libvlc.interfaces.IVLCVout;
import org.videolan.libvlc.util.AndroidUtil;
import org.videolan.libvlc.util.VLCVideoLayout;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
class VideoHelper implements IVLCVout.OnNewVideoLayoutListener {
    private static final String TAG = "LibVLC/VideoHelper";
    private MediaPlayer mMediaPlayer;
    private FrameLayout mVideoSurfaceFrame;
    private MediaPlayer.ScaleType mCurrentScaleType = MediaPlayer.ScaleType.SURFACE_BEST_FIT;
    private int mVideoHeight = 0;
    private int mVideoWidth = 0;
    private int mVideoVisibleHeight = 0;
    private int mVideoVisibleWidth = 0;
    private int mVideoSarNum = 0;
    private int mVideoSarDen = 0;
    private SurfaceView mVideoSurface = null;
    private SurfaceView mSubtitlesSurface = null;
    private TextureView mVideoTexture = null;
    private final Handler mHandler = new Handler();
    private View.OnLayoutChangeListener mOnLayoutChangeListener = null;

    /* JADX INFO: renamed from: org.videolan.libvlc.VideoHelper$2, reason: invalid class name */
    public static /* synthetic */ class AnonymousClass2 {
        static final /* synthetic */ int[] $SwitchMap$org$videolan$libvlc$MediaPlayer$ScaleType;

        static {
            int[] iArr = new int[MediaPlayer.ScaleType.values().length];
            $SwitchMap$org$videolan$libvlc$MediaPlayer$ScaleType = iArr;
            try {
                iArr[MediaPlayer.ScaleType.SURFACE_BEST_FIT.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$org$videolan$libvlc$MediaPlayer$ScaleType[MediaPlayer.ScaleType.SURFACE_FIT_SCREEN.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                $SwitchMap$org$videolan$libvlc$MediaPlayer$ScaleType[MediaPlayer.ScaleType.SURFACE_FILL.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                $SwitchMap$org$videolan$libvlc$MediaPlayer$ScaleType[MediaPlayer.ScaleType.SURFACE_16_9.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                $SwitchMap$org$videolan$libvlc$MediaPlayer$ScaleType[MediaPlayer.ScaleType.SURFACE_16_10.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                $SwitchMap$org$videolan$libvlc$MediaPlayer$ScaleType[MediaPlayer.ScaleType.SURFACE_2_1.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                $SwitchMap$org$videolan$libvlc$MediaPlayer$ScaleType[MediaPlayer.ScaleType.SURFACE_221_1.ordinal()] = 7;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                $SwitchMap$org$videolan$libvlc$MediaPlayer$ScaleType[MediaPlayer.ScaleType.SURFACE_235_1.ordinal()] = 8;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                $SwitchMap$org$videolan$libvlc$MediaPlayer$ScaleType[MediaPlayer.ScaleType.SURFACE_239_1.ordinal()] = 9;
            } catch (NoSuchFieldError unused9) {
            }
            try {
                $SwitchMap$org$videolan$libvlc$MediaPlayer$ScaleType[MediaPlayer.ScaleType.SURFACE_5_4.ordinal()] = 10;
            } catch (NoSuchFieldError unused10) {
            }
            try {
                $SwitchMap$org$videolan$libvlc$MediaPlayer$ScaleType[MediaPlayer.ScaleType.SURFACE_4_3.ordinal()] = 11;
            } catch (NoSuchFieldError unused11) {
            }
            try {
                $SwitchMap$org$videolan$libvlc$MediaPlayer$ScaleType[MediaPlayer.ScaleType.SURFACE_ORIGINAL.ordinal()] = 12;
            } catch (NoSuchFieldError unused12) {
            }
        }
    }

    public VideoHelper(MediaPlayer mediaPlayer, VLCVideoLayout vLCVideoLayout, boolean z10, boolean z11) {
        init(mediaPlayer, vLCVideoLayout, z10, !z11);
    }

    private void changeMediaPlayerLayout(int i10, int i11) {
        if (this.mMediaPlayer.isReleased()) {
            return;
        }
        switch (AnonymousClass2.$SwitchMap$org$videolan$libvlc$MediaPlayer$ScaleType[this.mCurrentScaleType.ordinal()]) {
            case 1:
                this.mMediaPlayer.setAspectRatio(null);
                this.mMediaPlayer.setScale(0.0f);
                break;
            case 2:
            case 3:
                IMedia.VideoTrack currentVideoTrack = this.mMediaPlayer.getCurrentVideoTrack();
                if (currentVideoTrack != null) {
                    int i12 = currentVideoTrack.orientation;
                    boolean z10 = i12 == 5 || i12 == 6;
                    if (this.mCurrentScaleType != MediaPlayer.ScaleType.SURFACE_FIT_SCREEN) {
                        this.mMediaPlayer.setScale(0.0f);
                        this.mMediaPlayer.setAspectRatio(!z10 ? p.a(i10, "", i11, ":") : p.a(i11, "", i10, ":"));
                    } else {
                        int i13 = currentVideoTrack.width;
                        int i14 = currentVideoTrack.height;
                        if (z10) {
                            i14 = i13;
                            i13 = i14;
                        }
                        int i15 = currentVideoTrack.sarNum;
                        int i16 = currentVideoTrack.sarDen;
                        if (i15 != i16) {
                            i13 = (i13 * i15) / i16;
                        }
                        float f10 = i13;
                        float f11 = i14;
                        float f12 = i10;
                        float f13 = i11;
                        this.mMediaPlayer.setScale(f12 / f13 >= f10 / f11 ? f12 / f10 : f13 / f11);
                        this.mMediaPlayer.setAspectRatio(null);
                    }
                    break;
                }
                break;
            case 4:
                this.mMediaPlayer.setAspectRatio("16:9");
                this.mMediaPlayer.setScale(0.0f);
                break;
            case 5:
                this.mMediaPlayer.setAspectRatio("16:10");
                this.mMediaPlayer.setScale(0.0f);
                break;
            case 6:
                this.mMediaPlayer.setAspectRatio("2:1");
                this.mMediaPlayer.setScale(0.0f);
                break;
            case 7:
                this.mMediaPlayer.setAspectRatio("2.21:1");
                this.mMediaPlayer.setScale(0.0f);
                break;
            case 8:
                this.mMediaPlayer.setAspectRatio("2.35:1");
                this.mMediaPlayer.setScale(0.0f);
                break;
            case 9:
                this.mMediaPlayer.setAspectRatio("2.39:1");
                this.mMediaPlayer.setScale(0.0f);
                break;
            case 10:
                this.mMediaPlayer.setAspectRatio("5:4");
                this.mMediaPlayer.setScale(0.0f);
                break;
            case 11:
                this.mMediaPlayer.setAspectRatio("4:3");
                this.mMediaPlayer.setScale(0.0f);
                break;
            case 12:
                this.mMediaPlayer.setAspectRatio(null);
                this.mMediaPlayer.setScale(1.0f);
                break;
        }
    }

    private void init(MediaPlayer mediaPlayer, VLCVideoLayout vLCVideoLayout, boolean z10, boolean z11) {
        this.mMediaPlayer = mediaPlayer;
        FrameLayout frameLayout = (FrameLayout) vLCVideoLayout.findViewById(R.id.player_surface_frame);
        this.mVideoSurfaceFrame = frameLayout;
        if (!z11) {
            ViewStub viewStub = (ViewStub) frameLayout.findViewById(R.id.texture_stub);
            this.mVideoTexture = (TextureView) (viewStub != null ? viewStub.inflate() : this.mVideoSurfaceFrame.findViewById(R.id.texture_video));
            return;
        }
        ViewStub viewStub2 = (ViewStub) frameLayout.findViewById(R.id.surface_stub);
        this.mVideoSurface = (SurfaceView) (viewStub2 != null ? viewStub2.inflate() : this.mVideoSurfaceFrame.findViewById(R.id.surface_video));
        if (z10) {
            ViewStub viewStub3 = (ViewStub) this.mVideoSurfaceFrame.findViewById(R.id.subtitles_surface_stub);
            SurfaceView surfaceView = (SurfaceView) (viewStub3 != null ? viewStub3.inflate() : this.mVideoSurfaceFrame.findViewById(R.id.surface_subtitles));
            this.mSubtitlesSurface = surfaceView;
            surfaceView.setZOrderMediaOverlay(true);
            this.mSubtitlesSurface.getHolder().setFormat(-3);
        }
    }

    public void attachViews() {
        if (this.mVideoSurface == null && this.mVideoTexture == null) {
            return;
        }
        IVLCVout vLCVout = this.mMediaPlayer.getVLCVout();
        SurfaceView surfaceView = this.mVideoSurface;
        if (surfaceView != null) {
            vLCVout.setVideoView(surfaceView);
            SurfaceView surfaceView2 = this.mSubtitlesSurface;
            if (surfaceView2 != null) {
                vLCVout.setSubtitlesView(surfaceView2);
            }
        } else {
            TextureView textureView = this.mVideoTexture;
            if (textureView == null) {
                return;
            } else {
                vLCVout.setVideoView(textureView);
            }
        }
        vLCVout.attachViews(this);
        if (this.mOnLayoutChangeListener == null) {
            this.mOnLayoutChangeListener = new View.OnLayoutChangeListener() { // from class: org.videolan.libvlc.VideoHelper.1
                private final Runnable runnable = new Runnable() { // from class: org.videolan.libvlc.VideoHelper.1.1
                    @Override // java.lang.Runnable
                    public void run() {
                        if (VideoHelper.this.mVideoSurfaceFrame == null || VideoHelper.this.mOnLayoutChangeListener == null) {
                            return;
                        }
                        VideoHelper.this.updateVideoSurfaces();
                    }
                };

                @Override // android.view.View.OnLayoutChangeListener
                public void onLayoutChange(View view, int i10, int i11, int i12, int i13, int i14, int i15, int i16, int i17) {
                    if (i10 == i14 && i11 == i15 && i12 == i16 && i13 == i17) {
                        return;
                    }
                    VideoHelper.this.mHandler.removeCallbacks(this.runnable);
                    VideoHelper.this.mHandler.post(this.runnable);
                }
            };
        }
        this.mVideoSurfaceFrame.addOnLayoutChangeListener(this.mOnLayoutChangeListener);
        this.mMediaPlayer.setVideoTrackEnabled(true);
    }

    public void detachViews() {
        FrameLayout frameLayout;
        View.OnLayoutChangeListener onLayoutChangeListener = this.mOnLayoutChangeListener;
        if (onLayoutChangeListener != null && (frameLayout = this.mVideoSurfaceFrame) != null) {
            frameLayout.removeOnLayoutChangeListener(onLayoutChangeListener);
            this.mOnLayoutChangeListener = null;
        }
        this.mMediaPlayer.setVideoTrackEnabled(false);
        this.mMediaPlayer.getVLCVout().detachViews();
    }

    public MediaPlayer.ScaleType getVideoScale() {
        return this.mCurrentScaleType;
    }

    @Override // org.videolan.libvlc.interfaces.IVLCVout.OnNewVideoLayoutListener
    public void onNewVideoLayout(IVLCVout iVLCVout, int i10, int i11, int i12, int i13, int i14, int i15) {
        this.mVideoWidth = i10;
        this.mVideoHeight = i11;
        this.mVideoVisibleWidth = i12;
        this.mVideoVisibleHeight = i13;
        this.mVideoSarNum = i14;
        this.mVideoSarDen = i15;
        updateVideoSurfaces();
    }

    public void release() {
        if (this.mMediaPlayer.getVLCVout().areViewsAttached()) {
            detachViews();
        }
        this.mMediaPlayer = null;
        this.mVideoSurfaceFrame = null;
        this.mHandler.removeCallbacks(null);
        this.mVideoSurface = null;
        this.mSubtitlesSurface = null;
        this.mVideoTexture = null;
    }

    public void setVideoScale(MediaPlayer.ScaleType scaleType) {
        this.mCurrentScaleType = scaleType;
        updateVideoSurfaces();
    }

    /* JADX WARN: Code duplicated, block: B:60:0x00f9 A[PHI: r3
      0x00f9: PHI (r3v13 double) = (r3v7 double), (r3v7 double), (r3v19 double) binds: [B:67:0x010b, B:64:0x0106, B:59:0x00f7] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:61:0x00fc A[PHI: r3
      0x00fc: PHI (r3v12 double) = (r3v7 double), (r3v7 double), (r3v19 double) binds: [B:67:0x010b, B:64:0x0106, B:59:0x00f7] A[DONT_GENERATE, DONT_INLINE]] */
    public void updateVideoSurfaces() {
        double d10;
        double dFloatValue;
        MediaPlayer mediaPlayer = this.mMediaPlayer;
        if (mediaPlayer == null || mediaPlayer.isReleased() || !this.mMediaPlayer.getVLCVout().areViewsAttached()) {
            return;
        }
        Activity activity = this.mVideoSurfaceFrame.getContext() instanceof Activity ? (Activity) this.mVideoSurfaceFrame.getContext() : null;
        if (activity != null) {
            int width = this.mVideoSurfaceFrame.getWidth();
            int height = this.mVideoSurfaceFrame.getHeight();
            if (width * height == 0) {
                Log.e(TAG, "Invalid surface size");
                return;
            }
            this.mMediaPlayer.getVLCVout().setWindowSize(width, height);
            View view = this.mVideoSurface;
            if (view == null) {
                view = this.mVideoTexture;
            }
            ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
            if (this.mVideoWidth * this.mVideoHeight == 0 || (AndroidUtil.isNougatOrLater && activity.isInPictureInPictureMode())) {
                layoutParams.width = -1;
                layoutParams.height = -1;
                view.setLayoutParams(layoutParams);
                SurfaceView surfaceView = this.mSubtitlesSurface;
                if (surfaceView != null) {
                    surfaceView.setLayoutParams(layoutParams);
                }
                ViewGroup.LayoutParams layoutParams2 = this.mVideoSurfaceFrame.getLayoutParams();
                layoutParams2.width = -1;
                layoutParams2.height = -1;
                this.mVideoSurfaceFrame.setLayoutParams(layoutParams2);
                if (this.mVideoWidth * this.mVideoHeight == 0) {
                    changeMediaPlayerLayout(width, height);
                    return;
                }
                return;
            }
            int i10 = layoutParams.width;
            if (i10 == layoutParams.height && i10 == -1) {
                this.mMediaPlayer.setAspectRatio(null);
                this.mMediaPlayer.setScale(0.0f);
            }
            double d11 = width;
            double d12 = height;
            boolean z10 = this.mVideoSurfaceFrame.getResources().getConfiguration().orientation == 1;
            if (this.mMediaPlayer.useOrientationFromBounds().booleanValue()) {
                z10 = height > width;
            }
            if ((width > height && z10) || (width < height && !z10)) {
                d12 = d11;
                d11 = d12;
            }
            int i11 = this.mVideoSarDen;
            int i12 = this.mVideoSarNum;
            if (i11 == i12) {
                int i13 = this.mVideoVisibleWidth;
                d10 = i13;
                dFloatValue = ((double) i13) / ((double) this.mVideoVisibleHeight);
            } else {
                d10 = (((double) this.mVideoVisibleWidth) * ((double) i12)) / ((double) i11);
                dFloatValue = d10 / ((double) this.mVideoVisibleHeight);
            }
            double d13 = d11 / d12;
            int i14 = AnonymousClass2.$SwitchMap$org$videolan$libvlc$MediaPlayer$ScaleType[this.mCurrentScaleType.ordinal()];
            if (i14 != 1) {
                if (i14 != 2) {
                    if (i14 != 3) {
                        if (i14 != 12) {
                            dFloatValue = this.mCurrentScaleType.getRatio().floatValue();
                            if (d13 < dFloatValue) {
                                d12 = d11 / dFloatValue;
                            } else {
                                d11 = d12 * dFloatValue;
                            }
                        } else {
                            d12 = this.mVideoVisibleHeight;
                            d11 = d10;
                        }
                    }
                } else if (d13 >= dFloatValue) {
                    d12 = d11 / dFloatValue;
                } else {
                    d11 = d12 * dFloatValue;
                }
            } else if (d13 < dFloatValue) {
                d12 = d11 / dFloatValue;
            } else {
                d11 = d12 * dFloatValue;
            }
            layoutParams.width = (int) Math.ceil((d11 * ((double) this.mVideoWidth)) / ((double) this.mVideoVisibleWidth));
            layoutParams.height = (int) Math.ceil((d12 * ((double) this.mVideoHeight)) / ((double) this.mVideoVisibleHeight));
            view.setLayoutParams(layoutParams);
            SurfaceView surfaceView2 = this.mSubtitlesSurface;
            if (surfaceView2 != null) {
                surfaceView2.setLayoutParams(layoutParams);
            }
            view.invalidate();
            SurfaceView surfaceView3 = this.mSubtitlesSurface;
            if (surfaceView3 != null) {
                surfaceView3.invalidate();
            }
        }
    }
}
