package com.huawei.openalliance.ad.views;

import android.content.Context;
import android.content.res.Resources;
import android.text.TextUtils;
import android.view.View;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import com.huawei.hms.ads.cl;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.fg;
import com.huawei.hms.ads.fh;
import com.huawei.hms.ads.fk;
import com.huawei.hms.ads.fl;
import com.huawei.hms.ads.fm;
import com.huawei.hms.ads.ha;
import com.huawei.hms.ads.ij;
import com.huawei.hms.ads.iv;
import com.huawei.hms.ads.kb;
import com.huawei.hms.ads.splash.R;
import com.huawei.hms.framework.common.NetworkUtil;
import com.huawei.openalliance.ad.beans.metadata.MetaData;
import com.huawei.openalliance.ad.beans.metadata.VideoInfo;
import com.huawei.openalliance.ad.utils.bb;
import com.huawei.openalliance.ad.utils.bd;
import com.huawei.openalliance.ad.utils.m;
import com.huawei.openalliance.ad.utils.w;

/* JADX INFO: loaded from: classes3.dex */
public class PPSVideoView extends PPSBaseView implements kb {
    private fh A;
    private final fg E;
    private fl G;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private VideoView f20667b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private ImageView f20668c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private boolean f20669d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private boolean f20670e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private VideoInfo f20671f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private int f20672g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private int f20673h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private long f20674i;
    private long j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private boolean f20675k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private boolean f20676l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private int f20677m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private int f20678n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private int f20679o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private int f20680p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private boolean f20681q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private boolean f20682r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private boolean f20683s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private boolean f20684t;
    private boolean u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private float f20685v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private boolean f20686w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    private View.OnClickListener f20687x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    private fm f20688y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    private fk f20689z;

    public PPSVideoView(Context context, int i10, int i11, int i12, int i13) {
        super(context);
        this.f20669d = true;
        this.f20670e = true;
        this.f20672g = 0;
        this.f20673h = NetworkUtil.UNAVAILABLE;
        this.f20675k = false;
        this.f20676l = false;
        this.f20677m = 1;
        this.f20681q = false;
        this.f20682r = false;
        this.f20683s = false;
        this.f20684t = true;
        this.u = false;
        this.f20685v = 0.0f;
        this.f20686w = false;
        this.f20687x = new View.OnClickListener() { // from class: com.huawei.openalliance.ad.views.PPSVideoView.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                PPSVideoView.this.Code(!view.isSelected());
            }
        };
        this.f20688y = new fm() { // from class: com.huawei.openalliance.ad.views.PPSVideoView.2
            @Override // com.huawei.hms.ads.fm
            public void Code() {
                ex.Code("PPSVideoView", "onVideoRenderStart, alreadyNotified: %s", Boolean.valueOf(PPSVideoView.this.f20681q));
                if (PPSVideoView.this.f20681q) {
                    return;
                }
                PPSVideoView.this.f20681q = true;
                if (PPSVideoView.this.f20667b != null) {
                    PPSVideoView.this.f20667b.setAlpha(1.0f);
                }
                PPSVideoView.this.Z();
                if (PPSVideoView.this.f20683s) {
                    PPSVideoView.this.f20670e = false;
                }
                PPSVideoView.this.c();
            }
        };
        this.f20689z = new fk() { // from class: com.huawei.openalliance.ad.views.PPSVideoView.3
            private void Code(int i14) {
                if (PPSVideoView.this.f20676l) {
                    ex.V("PPSVideoView", "has reported play end event");
                    return;
                }
                PPSVideoView.this.f20676l = true;
                PPSVideoView pPSVideoView = PPSVideoView.this;
                ((iv) pPSVideoView.B).Code(pPSVideoView.f20674i, w.Code(), PPSVideoView.this.j, i14);
            }

            /* JADX INFO: Access modifiers changed from: private */
            public void Code(int i14, boolean z10) {
                if (PPSVideoView.this.f20675k) {
                    PPSVideoView.this.f20675k = false;
                    Code(i14);
                    ((iv) PPSVideoView.this.B).V();
                    ha haVar = PPSVideoView.this.C;
                    if (z10) {
                        haVar.a();
                    } else {
                        haVar.e();
                    }
                }
            }

            @Override // com.huawei.hms.ads.fk
            public void Code(int i14, int i15) {
                ex.Code("PPSVideoView", "onProgress, playTime: %d, alreadyNotified: %s", Integer.valueOf(i15), Boolean.valueOf(PPSVideoView.this.f20681q));
                if (i15 > 0 && !PPSVideoView.this.f20681q) {
                    PPSVideoView.this.f20681q = true;
                    if (PPSVideoView.this.f20667b != null) {
                        PPSVideoView.this.f20667b.setAlpha(1.0f);
                    }
                    PPSVideoView.this.Z();
                    PPSVideoView.this.c();
                }
                if (PPSVideoView.this.f20667b != null && PPSVideoView.this.f20667b.getCurrentState().Code() && PPSVideoView.this.f20672g > 0) {
                    int i16 = PPSVideoView.this.f20672g - i15;
                    if (i16 < 0) {
                        i16 = 0;
                    }
                    int iMax = Math.max(1, (int) Math.ceil((i16 * 1.0f) / 1000.0f));
                    ex.Code("PPSVideoView", "left seconds: %d", Integer.valueOf(iMax));
                    if (iMax < PPSVideoView.this.f20673h) {
                        PPSVideoView.this.f20673h = iMax;
                        PPSVideoView.this.I(iMax);
                    }
                }
                if (PPSVideoView.this.f20675k) {
                    PPSVideoView.this.C.Code(i14);
                    PPSVideoView pPSVideoView = PPSVideoView.this;
                    P p6 = pPSVideoView.B;
                    if (p6 != 0) {
                        ((iv) p6).Code(pPSVideoView.getContext(), i15, PPSVideoView.this.f20672g);
                    }
                }
            }

            @Override // com.huawei.hms.ads.fk
            public void Code(com.huawei.openalliance.ad.media.b bVar, int i14) {
                if (PPSVideoView.this.f20675k) {
                    return;
                }
                PPSVideoView.this.d();
                PPSVideoView.this.f20675k = true;
                PPSVideoView.this.j = i14;
                PPSVideoView.this.f20674i = w.Code();
                PPSVideoView pPSVideoView = PPSVideoView.this;
                if (i14 > 0) {
                    pPSVideoView.C.f();
                } else if (pPSVideoView.f20671f != null) {
                    PPSVideoView pPSVideoView2 = PPSVideoView.this;
                    pPSVideoView2.C.Code(pPSVideoView2.f20671f.I(), PPSVideoView.this.f20669d);
                }
                PPSVideoView pPSVideoView3 = PPSVideoView.this;
                ((iv) pPSVideoView3.B).Code(pPSVideoView3.f20674i);
                PPSVideoView pPSVideoView4 = PPSVideoView.this;
                pPSVideoView4.D.Code(pPSVideoView4.f20674i);
                ((iv) PPSVideoView.this.B).S();
            }

            @Override // com.huawei.hms.ads.fk
            public void I(com.huawei.openalliance.ad.media.b bVar, int i14) {
                Code(i14, false);
            }

            @Override // com.huawei.hms.ads.fk
            public void V(com.huawei.openalliance.ad.media.b bVar, final int i14) {
                bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.PPSVideoView.3.1
                    @Override // java.lang.Runnable
                    public void run() {
                        Code(i14, false);
                    }
                }, 1000L);
            }

            @Override // com.huawei.hms.ads.fk
            public void Z(com.huawei.openalliance.ad.media.b bVar, int i14) {
                Code(i14, true);
                PPSVideoView pPSVideoView = PPSVideoView.this;
                P p6 = pPSVideoView.B;
                if (p6 != 0) {
                    long j = i14;
                    ((iv) p6).Code(pPSVideoView.getContext(), j, j);
                }
            }
        };
        this.A = new fh() { // from class: com.huawei.openalliance.ad.views.PPSVideoView.4
            @Override // com.huawei.hms.ads.fh
            public void Code(com.huawei.openalliance.ad.media.b bVar, int i14, int i15, int i16) {
                PPSVideoView.this.V(-302);
                PPSVideoView.this.Code();
            }
        };
        this.E = new fg() { // from class: com.huawei.openalliance.ad.views.PPSVideoView.5
            @Override // com.huawei.hms.ads.fg
            public void Code() {
                PPSVideoView.this.C.b();
            }

            @Override // com.huawei.hms.ads.fg
            public void Code(int i14) {
            }

            @Override // com.huawei.hms.ads.fg
            public void V() {
                PPSVideoView.this.C.c();
            }
        };
        this.G = new fl() { // from class: com.huawei.openalliance.ad.views.PPSVideoView.6
            @Override // com.huawei.hms.ads.fl
            public void Code() {
                PPSVideoView.this.setMuteButtonState(true);
                PPSVideoView.this.C.V(0.0f);
            }

            @Override // com.huawei.hms.ads.fl
            public void V() {
                PPSVideoView.this.setMuteButtonState(false);
                PPSVideoView.this.C.V(1.0f);
            }
        };
        this.f20679o = i11;
        this.f20678n = i10;
        this.f20680p = i12;
        this.f20682r = cl.Code(context).B();
        this.B = new ij(context, this);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Code(boolean z10) {
        ex.V("PPSVideoView", "switchSound enableSound: " + z10);
        VideoView videoView = this.f20667b;
        if (videoView == null) {
            return;
        }
        if (z10) {
            videoView.c();
        } else {
            videoView.b();
        }
        ((iv) this.B).Code(!z10);
    }

    private void b() {
        if (this.f20667b == null) {
            VideoView videoView = new VideoView(getContext());
            this.f20667b = videoView;
            videoView.setScreenOnWhilePlaying(true);
            this.f20667b.setStandalone(true);
            this.f20667b.setAutoScaleResizeLayoutOnVideoSizeChange(false);
            this.f20667b.setVideoScaleMode(2);
            this.f20667b.setMuteOnlyOnLostAudioFocus(true);
            this.f20667b.Code(this.f20688y);
            this.f20667b.Code(this.f20689z);
            this.f20667b.Code(this.A);
            this.f20667b.Code(this.G);
            this.f20667b.Code(this.E);
            RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-1, -1);
            layoutParams.addRule(13);
            addView(this.f20667b, layoutParams);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:22:0x00bf  */
    public void c() {
        if (this.f20670e && this.f20668c == null) {
            ImageView imageView = new ImageView(getContext());
            this.f20668c = imageView;
            imageView.setId(R.id.hiad_mute_icon);
            this.f20668c.setImageResource(bb.Code(true));
            bb.Code(this.f20668c);
            Resources resources = getContext().getResources();
            int dimensionPixelSize = resources.getDimensionPixelSize(R.dimen.hiad_8_dp);
            this.f20668c.setPadding(0, dimensionPixelSize, resources.getDimensionPixelSize(R.dimen.hiad_page_margin_side), dimensionPixelSize);
            RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-2, -2);
            layoutParams.addRule(12);
            layoutParams.addRule(21);
            layoutParams.bottomMargin = resources.getDimensionPixelOffset(R.dimen.haid_splash_sound_margin_bottom);
            int i10 = R.dimen.haid_splash_sound_margin_right;
            layoutParams.rightMargin = resources.getDimensionPixelSize(i10);
            layoutParams.setMarginEnd(resources.getDimensionPixelSize(i10));
            if (this.f20678n == 0) {
                if (cl.V(getContext())) {
                    if (layoutParams.isMarginRelative()) {
                        layoutParams.setMarginEnd(bb.I(getContext()) + layoutParams.rightMargin + this.f20679o);
                    } else {
                        layoutParams.rightMargin = bb.I(getContext()) + this.f20679o + layoutParams.rightMargin;
                    }
                    if (this.S.b() != 1 && (5 == this.f20680p || m.B(getContext()) || m.S(getContext()))) {
                        layoutParams.bottomMargin = bb.I(getContext()) + layoutParams.bottomMargin;
                    }
                } else if (layoutParams.isMarginRelative()) {
                    layoutParams.setMarginEnd(bb.I(getContext()) + this.f20679o);
                } else {
                    layoutParams.rightMargin = bb.I(getContext()) + this.f20679o;
                }
            } else if (this.S.b() != 1) {
                layoutParams.bottomMargin = bb.I(getContext()) + layoutParams.bottomMargin;
            }
            addView(this.f20668c, layoutParams);
            this.f20668c.bringToFront();
            this.f20668c.setSelected(false);
            this.f20668c.setOnClickListener(this.f20687x);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void d() {
        if (this.f20684t || !this.u) {
            return;
        }
        float f10 = this.f20685v;
        if (f10 > 0.0f) {
            this.f20667b.setSoundVolume(f10);
        }
    }

    @Override // com.huawei.openalliance.ad.views.PPSBaseView, com.huawei.hms.ads.kc
    public boolean C() {
        return this.f20672g > 0;
    }

    @Override // com.huawei.openalliance.ad.views.PPSBaseView, com.huawei.hms.ads.kc
    public void Code(int i10, int i11) {
        super.Code(i10, i11);
        VideoView videoView = this.f20667b;
        if (videoView != null) {
            videoView.D();
        }
    }

    @Override // com.huawei.hms.ads.kb
    public void Code(String str) {
        VideoInfo videoInfoS = this.S.s();
        this.f20671f = videoInfoS;
        if (videoInfoS != null) {
            if (TextUtils.equals("n", videoInfoS.e()) || this.f20683s) {
                this.f20670e = false;
            }
            this.f20672g = this.f20671f.I();
            this.u = TextUtils.equals("y", this.f20671f.C());
        }
        MetaData metaDataS = this.S.S();
        if (metaDataS != null && metaDataS.j() > 0) {
            this.f20672g = (int) metaDataS.j();
        }
        b();
        this.f20667b.setAudioFocusType(this.f20677m);
        this.f20667b.setAlpha(0.0f);
        this.f20667b.setVideoFileUrl(str);
        if (this.f20684t || !this.u) {
            this.f20667b.b();
        } else {
            this.f20667b.c();
        }
        this.f20667b.Code(true);
    }

    @Override // com.huawei.openalliance.ad.views.PPSBaseView, com.huawei.hms.ads.kc
    public void D() {
        super.D();
        VideoView videoView = this.f20667b;
        if (videoView != null) {
            videoView.D();
        }
    }

    @Override // com.huawei.openalliance.ad.views.PPSBaseView, com.huawei.hms.ads.kc
    public void F() {
        super.F();
        VideoView videoView = this.f20667b;
        if (videoView != null) {
            videoView.D();
        }
    }

    public void L() {
        ex.V("PPSVideoView", "unMuteCustomized");
        this.f20686w = true;
        VideoView videoView = this.f20667b;
        if (videoView != null) {
            float f10 = this.f20685v;
            if (f10 > 0.0f) {
                videoView.Code(f10);
            }
        }
    }

    @Override // com.huawei.openalliance.ad.views.PPSBaseView
    public void S() {
        pauseView();
    }

    @Override // com.huawei.openalliance.ad.views.PPSBaseView, android.view.ViewGroup, android.view.View
    public void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        VideoView videoView = this.f20667b;
        if (videoView != null) {
            removeView(videoView);
            this.f20667b.destroyView();
            this.f20667b = null;
        }
        this.f20673h = NetworkUtil.UNAVAILABLE;
    }

    @Override // com.huawei.openalliance.ad.views.PPSBaseView, com.huawei.hms.ads.km
    public void pauseView() {
        VideoView videoView = this.f20667b;
        if (videoView != null) {
            videoView.pauseView();
            this.f20667b.L();
        }
    }

    @Override // com.huawei.openalliance.ad.views.PPSBaseView, com.huawei.hms.ads.kc
    public void setAudioFocusType(int i10) {
        this.f20677m = i10;
        VideoView videoView = this.f20667b;
        if (videoView != null) {
            videoView.setAudioFocusType(i10);
        }
    }

    public void setHideSoundIcon(boolean z10) {
        this.f20683s = z10;
    }

    public void setIgnoreSoundCtrl(boolean z10) {
        this.f20684t = z10;
    }

    public void setMuteButtonState(boolean z10) {
        this.f20669d = z10;
        if (this.f20668c != null) {
            this.f20668c.setImageResource(bb.Code(z10));
            this.f20668c.setSelected(!z10);
            bb.Code(this.f20668c);
        }
    }

    public void setStartVol(float f10) {
        this.f20685v = f10;
    }
}
