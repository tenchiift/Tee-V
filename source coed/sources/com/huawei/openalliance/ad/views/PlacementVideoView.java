package com.huawei.openalliance.ad.views;

import android.content.Context;
import android.os.Build;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.widget.ImageView;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.fg;
import com.huawei.hms.ads.fh;
import com.huawei.hms.ads.fj;
import com.huawei.hms.ads.fk;
import com.huawei.hms.ads.fl;
import com.huawei.hms.ads.fm;
import com.huawei.hms.ads.fn;
import com.huawei.hms.ads.fw;
import com.huawei.hms.ads.gk;
import com.huawei.hms.ads.go;
import com.huawei.hms.ads.ha;
import com.huawei.hms.ads.im;
import com.huawei.hms.ads.iz;
import com.huawei.hms.ads.kh;
import com.huawei.hms.ads.placement.R;
import com.huawei.openalliance.ad.inter.data.o;
import com.huawei.openalliance.ad.inter.data.q;

/* JADX INFO: loaded from: classes3.dex */
public class PlacementVideoView extends PlacementMediaView implements gk, kh {
    private iz D;
    private VideoView L;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private boolean f20701a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private q f20702b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private boolean f20703c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private boolean f20704d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private long f20705e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private long f20706f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private boolean f20707g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private boolean f20708h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private int f20709i;
    private fw j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private ha f20710k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private fg f20711l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private fk f20712m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private fl f20713n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private fh f20714o;

    public PlacementVideoView(Context context) {
        super(context);
        this.f20704d = true;
        this.f20710k = new go();
        this.f20711l = new fg() { // from class: com.huawei.openalliance.ad.views.PlacementVideoView.1
            @Override // com.huawei.hms.ads.fg
            public void Code() {
                if (ex.Code()) {
                    ex.Code(PlacementVideoView.this.getTAG(), "contentId: %s onBufferingStart", ((PlacementMediaView) PlacementVideoView.this).I);
                }
                PlacementVideoView.this.j.V();
                PlacementVideoView.this.f20710k.b();
            }

            @Override // com.huawei.hms.ads.fg
            public void Code(int i10) {
            }

            @Override // com.huawei.hms.ads.fg
            public void V() {
                PlacementVideoView.this.f20710k.c();
            }
        };
        this.f20712m = new fk() { // from class: com.huawei.openalliance.ad.views.PlacementVideoView.2
            @Override // com.huawei.hms.ads.fk
            public void Code(int i10, int i11) {
            }

            @Override // com.huawei.hms.ads.fk
            public void Code(com.huawei.openalliance.ad.media.b bVar, int i10) {
                if (ex.Code()) {
                    ex.Code(PlacementVideoView.this.getTAG(), "contentId: %s onMediaStart:  %s", ((PlacementMediaView) PlacementVideoView.this).I, Integer.valueOf(i10));
                }
                PlacementVideoView.this.f20707g = true;
                PlacementVideoView.this.f20706f = i10;
                PlacementVideoView.this.f20705e = System.currentTimeMillis();
                iz izVar = PlacementVideoView.this.D;
                if (i10 > 0) {
                    izVar.V();
                } else {
                    izVar.Code();
                    PlacementVideoView.this.D.Code(PlacementVideoView.this.j.B(), PlacementVideoView.this.j.Z(), PlacementVideoView.this.f20705e);
                }
            }

            @Override // com.huawei.hms.ads.fk
            public void I(com.huawei.openalliance.ad.media.b bVar, int i10) {
                ex.V("PlacementVideoView", "onMediaStop");
                PlacementVideoView.this.Code(i10, false);
            }

            @Override // com.huawei.hms.ads.fk
            public void V(com.huawei.openalliance.ad.media.b bVar, int i10) {
                ex.V("PlacementVideoView", "onMediaPause");
                PlacementVideoView.this.Code(i10, false);
            }

            @Override // com.huawei.hms.ads.fk
            public void Z(com.huawei.openalliance.ad.media.b bVar, int i10) {
                ex.V("PlacementVideoView", "onMediaCompletion");
                PlacementVideoView.this.Code(i10, true);
            }
        };
        this.f20713n = new fl() { // from class: com.huawei.openalliance.ad.views.PlacementVideoView.3
            @Override // com.huawei.hms.ads.fl
            public void Code() {
                if (PlacementVideoView.this.f20702b != null) {
                    PlacementVideoView.this.f20702b.Code("n");
                    PlacementVideoView.this.f20710k.V(0.0f);
                }
            }

            @Override // com.huawei.hms.ads.fl
            public void V() {
                if (PlacementVideoView.this.f20702b != null) {
                    PlacementVideoView.this.f20702b.Code("y");
                    PlacementVideoView.this.f20710k.V(1.0f);
                }
            }
        };
        this.f20714o = new fh() { // from class: com.huawei.openalliance.ad.views.PlacementVideoView.4
            @Override // com.huawei.hms.ads.fh
            public void Code(com.huawei.openalliance.ad.media.b bVar, int i10, int i11, int i12) {
                PlacementVideoView.this.Code(i10, false);
            }
        };
        Code(context);
    }

    public PlacementVideoView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f20704d = true;
        this.f20710k = new go();
        this.f20711l = new fg() { // from class: com.huawei.openalliance.ad.views.PlacementVideoView.1
            @Override // com.huawei.hms.ads.fg
            public void Code() {
                if (ex.Code()) {
                    ex.Code(PlacementVideoView.this.getTAG(), "contentId: %s onBufferingStart", ((PlacementMediaView) PlacementVideoView.this).I);
                }
                PlacementVideoView.this.j.V();
                PlacementVideoView.this.f20710k.b();
            }

            @Override // com.huawei.hms.ads.fg
            public void Code(int i10) {
            }

            @Override // com.huawei.hms.ads.fg
            public void V() {
                PlacementVideoView.this.f20710k.c();
            }
        };
        this.f20712m = new fk() { // from class: com.huawei.openalliance.ad.views.PlacementVideoView.2
            @Override // com.huawei.hms.ads.fk
            public void Code(int i10, int i11) {
            }

            @Override // com.huawei.hms.ads.fk
            public void Code(com.huawei.openalliance.ad.media.b bVar, int i10) {
                if (ex.Code()) {
                    ex.Code(PlacementVideoView.this.getTAG(), "contentId: %s onMediaStart:  %s", ((PlacementMediaView) PlacementVideoView.this).I, Integer.valueOf(i10));
                }
                PlacementVideoView.this.f20707g = true;
                PlacementVideoView.this.f20706f = i10;
                PlacementVideoView.this.f20705e = System.currentTimeMillis();
                iz izVar = PlacementVideoView.this.D;
                if (i10 > 0) {
                    izVar.V();
                } else {
                    izVar.Code();
                    PlacementVideoView.this.D.Code(PlacementVideoView.this.j.B(), PlacementVideoView.this.j.Z(), PlacementVideoView.this.f20705e);
                }
            }

            @Override // com.huawei.hms.ads.fk
            public void I(com.huawei.openalliance.ad.media.b bVar, int i10) {
                ex.V("PlacementVideoView", "onMediaStop");
                PlacementVideoView.this.Code(i10, false);
            }

            @Override // com.huawei.hms.ads.fk
            public void V(com.huawei.openalliance.ad.media.b bVar, int i10) {
                ex.V("PlacementVideoView", "onMediaPause");
                PlacementVideoView.this.Code(i10, false);
            }

            @Override // com.huawei.hms.ads.fk
            public void Z(com.huawei.openalliance.ad.media.b bVar, int i10) {
                ex.V("PlacementVideoView", "onMediaCompletion");
                PlacementVideoView.this.Code(i10, true);
            }
        };
        this.f20713n = new fl() { // from class: com.huawei.openalliance.ad.views.PlacementVideoView.3
            @Override // com.huawei.hms.ads.fl
            public void Code() {
                if (PlacementVideoView.this.f20702b != null) {
                    PlacementVideoView.this.f20702b.Code("n");
                    PlacementVideoView.this.f20710k.V(0.0f);
                }
            }

            @Override // com.huawei.hms.ads.fl
            public void V() {
                if (PlacementVideoView.this.f20702b != null) {
                    PlacementVideoView.this.f20702b.Code("y");
                    PlacementVideoView.this.f20710k.V(1.0f);
                }
            }
        };
        this.f20714o = new fh() { // from class: com.huawei.openalliance.ad.views.PlacementVideoView.4
            @Override // com.huawei.hms.ads.fh
            public void Code(com.huawei.openalliance.ad.media.b bVar, int i10, int i11, int i12) {
                PlacementVideoView.this.Code(i10, false);
            }
        };
        Code(context);
    }

    public PlacementVideoView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.f20704d = true;
        this.f20710k = new go();
        this.f20711l = new fg() { // from class: com.huawei.openalliance.ad.views.PlacementVideoView.1
            @Override // com.huawei.hms.ads.fg
            public void Code() {
                if (ex.Code()) {
                    ex.Code(PlacementVideoView.this.getTAG(), "contentId: %s onBufferingStart", ((PlacementMediaView) PlacementVideoView.this).I);
                }
                PlacementVideoView.this.j.V();
                PlacementVideoView.this.f20710k.b();
            }

            @Override // com.huawei.hms.ads.fg
            public void Code(int i11) {
            }

            @Override // com.huawei.hms.ads.fg
            public void V() {
                PlacementVideoView.this.f20710k.c();
            }
        };
        this.f20712m = new fk() { // from class: com.huawei.openalliance.ad.views.PlacementVideoView.2
            @Override // com.huawei.hms.ads.fk
            public void Code(int i11, int i12) {
            }

            @Override // com.huawei.hms.ads.fk
            public void Code(com.huawei.openalliance.ad.media.b bVar, int i11) {
                if (ex.Code()) {
                    ex.Code(PlacementVideoView.this.getTAG(), "contentId: %s onMediaStart:  %s", ((PlacementMediaView) PlacementVideoView.this).I, Integer.valueOf(i11));
                }
                PlacementVideoView.this.f20707g = true;
                PlacementVideoView.this.f20706f = i11;
                PlacementVideoView.this.f20705e = System.currentTimeMillis();
                iz izVar = PlacementVideoView.this.D;
                if (i11 > 0) {
                    izVar.V();
                } else {
                    izVar.Code();
                    PlacementVideoView.this.D.Code(PlacementVideoView.this.j.B(), PlacementVideoView.this.j.Z(), PlacementVideoView.this.f20705e);
                }
            }

            @Override // com.huawei.hms.ads.fk
            public void I(com.huawei.openalliance.ad.media.b bVar, int i11) {
                ex.V("PlacementVideoView", "onMediaStop");
                PlacementVideoView.this.Code(i11, false);
            }

            @Override // com.huawei.hms.ads.fk
            public void V(com.huawei.openalliance.ad.media.b bVar, int i11) {
                ex.V("PlacementVideoView", "onMediaPause");
                PlacementVideoView.this.Code(i11, false);
            }

            @Override // com.huawei.hms.ads.fk
            public void Z(com.huawei.openalliance.ad.media.b bVar, int i11) {
                ex.V("PlacementVideoView", "onMediaCompletion");
                PlacementVideoView.this.Code(i11, true);
            }
        };
        this.f20713n = new fl() { // from class: com.huawei.openalliance.ad.views.PlacementVideoView.3
            @Override // com.huawei.hms.ads.fl
            public void Code() {
                if (PlacementVideoView.this.f20702b != null) {
                    PlacementVideoView.this.f20702b.Code("n");
                    PlacementVideoView.this.f20710k.V(0.0f);
                }
            }

            @Override // com.huawei.hms.ads.fl
            public void V() {
                if (PlacementVideoView.this.f20702b != null) {
                    PlacementVideoView.this.f20702b.Code("y");
                    PlacementVideoView.this.f20710k.V(1.0f);
                }
            }
        };
        this.f20714o = new fh() { // from class: com.huawei.openalliance.ad.views.PlacementVideoView.4
            @Override // com.huawei.hms.ads.fh
            public void Code(com.huawei.openalliance.ad.media.b bVar, int i11, int i12, int i13) {
                PlacementVideoView.this.Code(i11, false);
            }
        };
        Code(context);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Code(int i10, boolean z10) {
        ex.V("PlacementVideoView", "onVideoEnd, videoComplete: %s", Boolean.valueOf(z10));
        this.j.I();
        if (this.f20707g) {
            this.f20707g = false;
            setPreferStartPlayTime(i10);
            if (z10) {
                this.D.Code(this.f20705e, System.currentTimeMillis(), this.f20706f, i10);
            } else {
                this.D.V(this.f20705e, System.currentTimeMillis(), this.f20706f, i10);
            }
        }
    }

    private void Code(Context context) {
        LayoutInflater.from(context).inflate(R.layout.hiad_placement_pure_video_view, this);
        this.D = new im(context, this);
        this.j = new fw(getTAG());
        VideoView videoView = (VideoView) findViewById(R.id.hiad_id_video_view);
        this.L = videoView;
        videoView.setScreenOnWhilePlaying(true);
        this.L.setAutoScaleResizeLayoutOnVideoSizeChange(false);
        this.L.Code(this.f20712m);
        this.L.Code(this.f20711l);
        this.L.Code(this.f20714o);
        this.L.Code(this.f20713n);
        this.L.setMuteOnlyOnLostAudioFocus(true);
        this.L.setRemediate(true);
    }

    private void L() {
        if (((PlacementMediaView) this).Code == null) {
            return;
        }
        ex.V(getTAG(), "loadVideoInfo");
        q qVarS = ((PlacementMediaView) this).Code.S();
        if (qVarS == null || !qVarS.V()) {
            return;
        }
        this.f20702b = qVarS;
        Float f10 = qVarS.f();
        if (f10 != null) {
            setRatio(f10);
            this.L.setRatio(f10);
        }
        this.L.setDefaultDuration((int) this.f20702b.d());
        this.D.Code(this.f20702b);
        this.f20703c = false;
        this.f20704d = true;
    }

    private void V(boolean z10, boolean z11) {
        ex.V(getTAG(), "doRealPlay, auto:" + z10 + ", isMute:" + z11);
        this.j.Code();
        if (z11) {
            this.L.b();
        } else {
            this.L.c();
        }
        if (!this.L.getCurrentState().Code(com.huawei.openalliance.ad.media.e.PLAYBACK_COMPLETED)) {
            this.L.setPreferStartPlayTime(this.f20709i);
        } else if (Build.VERSION.SDK_INT >= 26) {
            this.L.I(this.f20709i, 1);
        } else {
            this.L.Code(this.f20709i);
        }
        this.L.Code(z10);
    }

    private void a() {
        ex.V(getTAG(), "resetVideoView");
        setPreferStartPlayTime(0);
        this.f20701a = false;
        this.f20703c = false;
        this.f20704d = true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String getTAG() {
        return "PlacementVideoView_" + hashCode();
    }

    @Override // com.huawei.openalliance.ad.views.PlacementMediaView
    public void B() {
        this.f20708h = false;
        this.L.c();
    }

    @Override // com.huawei.openalliance.ad.views.PlacementMediaView
    public void C() {
        this.L.L();
    }

    @Override // com.huawei.openalliance.ad.views.PlacementMediaView
    public void Code() {
        this.L.B();
    }

    @Override // com.huawei.openalliance.ad.views.PlacementMediaView
    public void Code(int i10) {
        Code(i10, true);
        this.L.B();
    }

    @Override // com.huawei.openalliance.ad.views.PlacementMediaView
    public void Code(long j) {
        this.D.Code(j);
    }

    @Override // com.huawei.openalliance.ad.views.PlacementMediaView
    public void Code(fg fgVar) {
        this.L.Code(fgVar);
    }

    @Override // com.huawei.openalliance.ad.views.PlacementMediaView
    public void Code(fh fhVar) {
        this.L.Code(fhVar);
    }

    @Override // com.huawei.openalliance.ad.views.PlacementMediaView
    public void Code(fl flVar) {
        this.L.Code(flVar);
    }

    @Override // com.huawei.openalliance.ad.views.PlacementMediaView
    public void Code(fm fmVar) {
        this.L.Code(fmVar);
    }

    @Override // com.huawei.openalliance.ad.views.PlacementMediaView
    public void Code(fn fnVar) {
        this.L.Code(fnVar);
    }

    public void Code(ha haVar) {
        this.f20710k = haVar;
    }

    @Override // com.huawei.hms.ads.kh
    public void Code(q qVar, boolean z10) {
        ex.V(getTAG(), "onCheckVideoHashResult sucess: %s", Boolean.valueOf(z10));
        if (!z10 || this.f20702b == null || qVar == null) {
            return;
        }
        this.f20702b = qVar;
        this.f20701a = true;
        String strE = qVar.e();
        if (TextUtils.isEmpty(strE)) {
            strE = qVar.Z();
        }
        ((PlacementMediaView) this).V = strE;
        this.L.setVideoFileUrl(strE);
        VideoView videoView = this.L;
        o oVar = ((PlacementMediaView) this).Code;
        videoView.setContentId(oVar == null ? null : oVar.L());
        if (this.f20703c) {
            ex.V(getTAG(), "play when hash check success");
            V(true, this.f20708h);
        }
        if (this.f20704d) {
            ex.V(getTAG(), "prefect when hash check success");
            this.L.e();
        }
    }

    @Override // com.huawei.openalliance.ad.views.PlacementMediaView
    public void Code(String str) {
        this.D.Code(str);
    }

    @Override // com.huawei.openalliance.ad.views.PlacementMediaView
    public void Code(boolean z10, boolean z11) {
        ex.V(getTAG(), "play, auto:" + z10 + ", isMute:" + z11);
        if (this.f20701a) {
            V(z10, z11);
        } else {
            this.f20703c = true;
            this.f20708h = z11;
        }
    }

    @Override // com.huawei.openalliance.ad.views.PlacementMediaView
    public boolean F() {
        return this.L.a();
    }

    @Override // com.huawei.openalliance.ad.views.PlacementMediaView
    public void I() {
        this.f20708h = true;
        this.L.b();
    }

    @Override // com.huawei.openalliance.ad.views.PlacementMediaView
    public void I(fn fnVar) {
        this.L.I(fnVar);
    }

    @Override // com.huawei.openalliance.ad.views.PlacementMediaView
    public void S() {
        this.L.D();
    }

    @Override // com.huawei.openalliance.ad.views.PlacementMediaView
    public void V() {
        if (this.L != null) {
            ex.V("PlacementVideoView", "release player");
            this.L.f();
        }
    }

    @Override // com.huawei.openalliance.ad.views.PlacementMediaView
    public void V(fl flVar) {
        this.L.V(flVar);
    }

    @Override // com.huawei.openalliance.ad.views.PlacementMediaView, com.huawei.hms.ads.km
    public void destroyView() {
        ex.V(getTAG(), "destroyView");
        this.L.destroyView();
        this.f20710k.I();
    }

    public com.huawei.openalliance.ad.media.c getCurrentState() {
        return this.L.getCurrentState();
    }

    @Override // com.huawei.openalliance.ad.views.PlacementMediaView
    public ImageView getLastFrame() {
        if (this.L == null) {
            return null;
        }
        ImageView imageView = new ImageView(getContext());
        imageView.setImageBitmap(this.L.getSurfaceBitmap());
        return imageView;
    }

    @Override // com.huawei.openalliance.ad.views.PlacementMediaView
    public com.huawei.openalliance.ad.media.c getMediaState() {
        VideoView videoView = this.L;
        if (videoView != null) {
            return videoView.getMediaState();
        }
        return null;
    }

    @Override // com.huawei.openalliance.ad.views.PlacementMediaView, com.huawei.hms.ads.gk
    public View getOpenMeasureView() {
        return this;
    }

    @Override // com.huawei.openalliance.ad.views.PlacementMediaView, com.huawei.hms.ads.km
    public void pauseView() {
        ex.V(getTAG(), "pauseView");
        this.L.pauseView();
    }

    @Override // com.huawei.openalliance.ad.views.PlacementMediaView, com.huawei.hms.ads.km
    public void resumeView() {
        ex.V(getTAG(), "resumeView");
        this.L.resumeView();
        this.L.setNeedPauseOnSurfaceDestory(true);
    }

    @Override // com.huawei.openalliance.ad.views.PlacementMediaView
    public void setAudioFocusType(int i10) {
        this.L.setAudioFocusType(i10);
    }

    @Override // com.huawei.openalliance.ad.views.PlacementMediaView
    public void setMediaPlayerReleaseListener(fj fjVar) {
        VideoView videoView = this.L;
        if (videoView != null) {
            videoView.setMediaPlayerReleaseListener(fjVar);
        }
    }

    @Override // com.huawei.openalliance.ad.views.PlacementMediaView
    public void setPlacementAd(com.huawei.openalliance.ad.inter.data.h hVar) {
        com.huawei.openalliance.ad.media.c currentState = this.L.getCurrentState();
        if (((PlacementMediaView) this).Code == hVar && currentState.V(com.huawei.openalliance.ad.media.e.IDLE) && currentState.V(com.huawei.openalliance.ad.media.e.ERROR)) {
            ex.V(getTAG(), "setPlacementVideoAd - has the same ad");
            return;
        }
        super.setPlacementAd(hVar);
        String tag = getTAG();
        StringBuilder sb2 = new StringBuilder("set placement ad:");
        sb2.append(hVar == null ? "null" : hVar.L());
        ex.V(tag, sb2.toString());
        a();
        this.D.Code(((PlacementMediaView) this).Code);
        if (((PlacementMediaView) this).Code != null) {
            L();
        } else {
            this.f20702b = null;
        }
    }

    public void setPreferStartPlayTime(int i10) {
        this.f20709i = i10;
        this.L.setPreferStartPlayTime(i10);
    }

    @Override // com.huawei.openalliance.ad.views.PlacementMediaView
    public void setSoundVolume(float f10) {
        this.L.setSoundVolume(f10);
    }
}
