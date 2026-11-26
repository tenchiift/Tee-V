package com.huawei.openalliance.ad.views;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.view.animation.Animation;
import android.widget.ImageView;
import com.huawei.hms.ads.Cif;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.fg;
import com.huawei.hms.ads.fh;
import com.huawei.hms.ads.fk;
import com.huawei.hms.ads.fl;
import com.huawei.hms.ads.fw;
import com.huawei.hms.ads.is;
import com.huawei.hms.ads.jt;
import com.huawei.hms.ads.jy;
import com.huawei.hms.ads.km;
import com.huawei.hms.ads.nativead.R;
import com.huawei.openalliance.ad.inter.data.k;
import com.huawei.openalliance.ad.inter.data.m;
import com.huawei.openalliance.ad.inter.data.u;
import com.huawei.openalliance.ad.utils.ax;
import com.huawei.openalliance.ad.utils.bg;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class NativePureVideoView extends NativeMediaView implements jt, km {
    private static final String S = "NativePureVideoView";
    private VideoView D;
    private is F;
    private ImageView L;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private boolean f20429a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private u f20430b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private k f20431c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private boolean f20432d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private long f20433e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private long f20434f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private boolean f20435g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private jy f20436h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private fw f20437i;
    private fg j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private fk f20438k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private fh f20439l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private fl f20440m;

    public NativePureVideoView(Context context) {
        super(context);
        this.f20435g = false;
        this.j = new fg() { // from class: com.huawei.openalliance.ad.views.NativePureVideoView.1
            @Override // com.huawei.hms.ads.fg
            public void Code() {
                if (ex.Code()) {
                    ex.Code(NativePureVideoView.S, "onBufferingStart");
                }
                NativePureVideoView.this.f20437i.V();
            }

            @Override // com.huawei.hms.ads.fg
            public void Code(int i10) {
            }

            @Override // com.huawei.hms.ads.fg
            public void V() {
            }
        };
        this.f20438k = new fk() { // from class: com.huawei.openalliance.ad.views.NativePureVideoView.2
            @Override // com.huawei.hms.ads.fk
            public void Code(int i10, int i11) {
            }

            @Override // com.huawei.hms.ads.fk
            public void Code(com.huawei.openalliance.ad.media.b bVar, int i10) {
                if (ex.Code()) {
                    ex.Code(NativePureVideoView.S, "onMediaStart: %s", Integer.valueOf(i10));
                }
                NativePureVideoView.this.f();
                if (NativePureVideoView.this.f20435g) {
                    return;
                }
                NativePureVideoView.this.f20435g = true;
                NativePureVideoView.this.f20434f = i10;
                NativePureVideoView.this.f20433e = System.currentTimeMillis();
                is isVar = NativePureVideoView.this.F;
                if (i10 > 0) {
                    isVar.V();
                } else {
                    isVar.Code();
                    NativePureVideoView.this.F.Code(NativePureVideoView.this.f20437i.B(), NativePureVideoView.this.f20437i.Z(), NativePureVideoView.this.f20433e);
                }
            }

            @Override // com.huawei.hms.ads.fk
            public void I(com.huawei.openalliance.ad.media.b bVar, int i10) {
                NativePureVideoView.this.e();
                NativePureVideoView.this.Code(i10, false);
            }

            @Override // com.huawei.hms.ads.fk
            public void V(com.huawei.openalliance.ad.media.b bVar, int i10) {
                NativePureVideoView.this.Code(i10, false);
            }

            @Override // com.huawei.hms.ads.fk
            public void Z(com.huawei.openalliance.ad.media.b bVar, int i10) {
                NativePureVideoView.this.e();
                NativePureVideoView.this.Code(i10, true);
            }
        };
        this.f20439l = new fh() { // from class: com.huawei.openalliance.ad.views.NativePureVideoView.3
            @Override // com.huawei.hms.ads.fh
            public void Code(com.huawei.openalliance.ad.media.b bVar, int i10, int i11, int i12) {
                NativePureVideoView.this.e();
                NativePureVideoView.this.Code(i10, false);
            }
        };
        this.f20440m = new fl() { // from class: com.huawei.openalliance.ad.views.NativePureVideoView.4
            @Override // com.huawei.hms.ads.fl
            public void Code() {
                if (NativePureVideoView.this.f20430b != null) {
                    NativePureVideoView.this.f20430b.Code("n");
                }
            }

            @Override // com.huawei.hms.ads.fl
            public void V() {
                if (NativePureVideoView.this.f20430b != null) {
                    NativePureVideoView.this.f20430b.Code("y");
                }
            }
        };
        Code(context);
    }

    public NativePureVideoView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f20435g = false;
        this.j = new fg() { // from class: com.huawei.openalliance.ad.views.NativePureVideoView.1
            @Override // com.huawei.hms.ads.fg
            public void Code() {
                if (ex.Code()) {
                    ex.Code(NativePureVideoView.S, "onBufferingStart");
                }
                NativePureVideoView.this.f20437i.V();
            }

            @Override // com.huawei.hms.ads.fg
            public void Code(int i10) {
            }

            @Override // com.huawei.hms.ads.fg
            public void V() {
            }
        };
        this.f20438k = new fk() { // from class: com.huawei.openalliance.ad.views.NativePureVideoView.2
            @Override // com.huawei.hms.ads.fk
            public void Code(int i10, int i11) {
            }

            @Override // com.huawei.hms.ads.fk
            public void Code(com.huawei.openalliance.ad.media.b bVar, int i10) {
                if (ex.Code()) {
                    ex.Code(NativePureVideoView.S, "onMediaStart: %s", Integer.valueOf(i10));
                }
                NativePureVideoView.this.f();
                if (NativePureVideoView.this.f20435g) {
                    return;
                }
                NativePureVideoView.this.f20435g = true;
                NativePureVideoView.this.f20434f = i10;
                NativePureVideoView.this.f20433e = System.currentTimeMillis();
                is isVar = NativePureVideoView.this.F;
                if (i10 > 0) {
                    isVar.V();
                } else {
                    isVar.Code();
                    NativePureVideoView.this.F.Code(NativePureVideoView.this.f20437i.B(), NativePureVideoView.this.f20437i.Z(), NativePureVideoView.this.f20433e);
                }
            }

            @Override // com.huawei.hms.ads.fk
            public void I(com.huawei.openalliance.ad.media.b bVar, int i10) {
                NativePureVideoView.this.e();
                NativePureVideoView.this.Code(i10, false);
            }

            @Override // com.huawei.hms.ads.fk
            public void V(com.huawei.openalliance.ad.media.b bVar, int i10) {
                NativePureVideoView.this.Code(i10, false);
            }

            @Override // com.huawei.hms.ads.fk
            public void Z(com.huawei.openalliance.ad.media.b bVar, int i10) {
                NativePureVideoView.this.e();
                NativePureVideoView.this.Code(i10, true);
            }
        };
        this.f20439l = new fh() { // from class: com.huawei.openalliance.ad.views.NativePureVideoView.3
            @Override // com.huawei.hms.ads.fh
            public void Code(com.huawei.openalliance.ad.media.b bVar, int i10, int i11, int i12) {
                NativePureVideoView.this.e();
                NativePureVideoView.this.Code(i10, false);
            }
        };
        this.f20440m = new fl() { // from class: com.huawei.openalliance.ad.views.NativePureVideoView.4
            @Override // com.huawei.hms.ads.fl
            public void Code() {
                if (NativePureVideoView.this.f20430b != null) {
                    NativePureVideoView.this.f20430b.Code("n");
                }
            }

            @Override // com.huawei.hms.ads.fl
            public void V() {
                if (NativePureVideoView.this.f20430b != null) {
                    NativePureVideoView.this.f20430b.Code("y");
                }
            }
        };
        Code(context);
    }

    public NativePureVideoView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.f20435g = false;
        this.j = new fg() { // from class: com.huawei.openalliance.ad.views.NativePureVideoView.1
            @Override // com.huawei.hms.ads.fg
            public void Code() {
                if (ex.Code()) {
                    ex.Code(NativePureVideoView.S, "onBufferingStart");
                }
                NativePureVideoView.this.f20437i.V();
            }

            @Override // com.huawei.hms.ads.fg
            public void Code(int i11) {
            }

            @Override // com.huawei.hms.ads.fg
            public void V() {
            }
        };
        this.f20438k = new fk() { // from class: com.huawei.openalliance.ad.views.NativePureVideoView.2
            @Override // com.huawei.hms.ads.fk
            public void Code(int i11, int i12) {
            }

            @Override // com.huawei.hms.ads.fk
            public void Code(com.huawei.openalliance.ad.media.b bVar, int i11) {
                if (ex.Code()) {
                    ex.Code(NativePureVideoView.S, "onMediaStart: %s", Integer.valueOf(i11));
                }
                NativePureVideoView.this.f();
                if (NativePureVideoView.this.f20435g) {
                    return;
                }
                NativePureVideoView.this.f20435g = true;
                NativePureVideoView.this.f20434f = i11;
                NativePureVideoView.this.f20433e = System.currentTimeMillis();
                is isVar = NativePureVideoView.this.F;
                if (i11 > 0) {
                    isVar.V();
                } else {
                    isVar.Code();
                    NativePureVideoView.this.F.Code(NativePureVideoView.this.f20437i.B(), NativePureVideoView.this.f20437i.Z(), NativePureVideoView.this.f20433e);
                }
            }

            @Override // com.huawei.hms.ads.fk
            public void I(com.huawei.openalliance.ad.media.b bVar, int i11) {
                NativePureVideoView.this.e();
                NativePureVideoView.this.Code(i11, false);
            }

            @Override // com.huawei.hms.ads.fk
            public void V(com.huawei.openalliance.ad.media.b bVar, int i11) {
                NativePureVideoView.this.Code(i11, false);
            }

            @Override // com.huawei.hms.ads.fk
            public void Z(com.huawei.openalliance.ad.media.b bVar, int i11) {
                NativePureVideoView.this.e();
                NativePureVideoView.this.Code(i11, true);
            }
        };
        this.f20439l = new fh() { // from class: com.huawei.openalliance.ad.views.NativePureVideoView.3
            @Override // com.huawei.hms.ads.fh
            public void Code(com.huawei.openalliance.ad.media.b bVar, int i11, int i12, int i13) {
                NativePureVideoView.this.e();
                NativePureVideoView.this.Code(i11, false);
            }
        };
        this.f20440m = new fl() { // from class: com.huawei.openalliance.ad.views.NativePureVideoView.4
            @Override // com.huawei.hms.ads.fl
            public void Code() {
                if (NativePureVideoView.this.f20430b != null) {
                    NativePureVideoView.this.f20430b.Code("n");
                }
            }

            @Override // com.huawei.hms.ads.fl
            public void V() {
                if (NativePureVideoView.this.f20430b != null) {
                    NativePureVideoView.this.f20430b.Code("y");
                }
            }
        };
        Code(context);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Code(int i10, boolean z10) {
        this.f20437i.I();
        if (this.f20435g) {
            this.f20435g = false;
            if (z10) {
                this.F.Code(this.f20433e, System.currentTimeMillis(), this.f20434f, i10);
            } else {
                this.F.V(this.f20433e, System.currentTimeMillis(), this.f20434f, i10);
            }
        }
    }

    private void Code(Context context) {
        LayoutInflater.from(context).inflate(R.layout.hiad_native_pure_video_view, this);
        this.F = new Cif(context, this);
        this.f20437i = new fw(getTAG());
        this.D = (VideoView) findViewById(R.id.hiad_id_video_view);
        this.L = (ImageView) findViewById(R.id.hiad_iv_preview_video);
        this.D.setScreenOnWhilePlaying(true);
        this.D.setAutoScaleResizeLayoutOnVideoSizeChange(false);
        this.D.Code(this.f20438k);
        this.D.Code(this.j);
        this.D.Code(this.f20439l);
        this.D.Code(this.f20440m);
    }

    private void V(boolean z10) {
        ex.V(S, "doRealPlay, auto:" + z10);
        this.f20437i.Code();
        this.D.Code(z10);
    }

    private void b() {
        List<k> listZ;
        m mVar = ((NativeMediaView) this).B;
        if (mVar == null || (listZ = mVar.Z()) == null || listZ.size() <= 0) {
            return;
        }
        k kVar = listZ.get(0);
        this.f20431c = kVar;
        if (kVar != null) {
            if (ax.B(kVar.Z())) {
                ex.V(S, "don't load preview image with http url");
                return;
            }
            if (this.f20431c.B() > 0) {
                setRatio(Float.valueOf((this.f20431c.C() * 1.0f) / this.f20431c.B()));
            }
            this.F.Code(this.f20431c);
        }
    }

    private void c() {
        m mVar = ((NativeMediaView) this).B;
        if (mVar == null) {
            return;
        }
        u uVarB = mVar.B();
        this.f20430b = uVarB;
        if (uVarB != null) {
            Float fG = uVarB.g();
            if (fG == null) {
                fG = Float.valueOf(1.7777778f);
            }
            setRatio(fG);
            this.D.setDefaultDuration(this.f20430b.I());
            this.F.Code(this.f20430b);
        }
    }

    private void d() {
        e();
        this.f20429a = false;
        this.f20432d = false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void e() {
        if (ex.Code()) {
            ex.Code(S, "showPreviewView");
        }
        Animation animation = this.L.getAnimation();
        if (animation != null) {
            animation.cancel();
        }
        bg.Code((View) this.L, true);
        this.D.setAlpha(0.0f);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void f() {
        if (ex.Code()) {
            ex.Code(S, "hidePreviewView");
        }
        bg.Code(this.L, 8, 300, 300);
        this.D.setAlpha(1.0f);
    }

    private String getTAG() {
        return S + "_" + hashCode();
    }

    @Override // com.huawei.hms.ads.jt
    public void Code(long j) {
        this.F.Code(j);
    }

    @Override // com.huawei.hms.ads.jt
    public void Code(k kVar, Drawable drawable) {
        k kVar2 = this.f20431c;
        if (kVar2 == null || kVar == null || !TextUtils.equals(kVar2.Z(), kVar.Z())) {
            return;
        }
        this.L.setImageDrawable(drawable);
    }

    @Override // com.huawei.hms.ads.jt
    public void Code(u uVar, boolean z10) {
        u uVar2;
        ex.V(S, "onCheckVideoHashResult sucess: %s", Boolean.valueOf(z10));
        if (!z10 || (uVar2 = this.f20430b) == null || uVar == null || !TextUtils.equals(uVar2.V(), uVar.V())) {
            return;
        }
        this.f20429a = true;
        this.D.setVideoFileUrl(uVar.V());
        if (this.f20432d) {
            V(false);
        }
    }

    @Override // com.huawei.hms.ads.jt
    public void Code(String str) {
        this.F.Code(str);
    }

    @Override // com.huawei.hms.ads.jt
    public void S() {
        this.D.D();
    }

    @Override // com.huawei.hms.ads.km
    public void destroyView() {
        this.D.destroyView();
    }

    public com.huawei.openalliance.ad.media.c getCurrentState() {
        return this.D.getCurrentState();
    }

    public ImageView getPreviewImageView() {
        return this.L;
    }

    @Override // com.huawei.hms.ads.km
    public void pauseView() {
        this.D.pauseView();
    }

    @Override // com.huawei.hms.ads.km
    public void resumeView() {
        ((NativeMediaView) this).V = false;
        this.D.resumeView();
        this.D.setNeedPauseOnSurfaceDestory(true);
        ((NativeMediaView) this).C.onGlobalLayout();
    }

    public void setAudioFocusType(int i10) {
        this.D.setAudioFocusType(i10);
    }

    @Override // com.huawei.openalliance.ad.views.NativeMediaView, com.huawei.hms.ads.jt
    public void setNativeAd(com.huawei.openalliance.ad.inter.data.g gVar) {
        com.huawei.openalliance.ad.media.c currentState = this.D.getCurrentState();
        if (((NativeMediaView) this).B == gVar && currentState.V(com.huawei.openalliance.ad.media.e.IDLE) && currentState.V(com.huawei.openalliance.ad.media.e.ERROR)) {
            ex.V(S, "setNativeAd - has the same ad");
            return;
        }
        super.setNativeAd(gVar);
        d();
        this.F.Code(((NativeMediaView) this).B);
        if (((NativeMediaView) this).B == null) {
            this.f20430b = null;
        } else {
            b();
            c();
        }
    }

    @Override // com.huawei.hms.ads.jt
    public void setPpsNativeView(jy jyVar) {
        this.f20436h = jyVar;
    }

    public void setPreferStartPlayTime(int i10) {
        this.D.setPreferStartPlayTime(i10);
    }

    public void setStandalone(boolean z10) {
        this.D.setStandalone(z10);
    }
}
