package com.huawei.openalliance.ad.ppskit.views;

import android.content.Context;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.im;
import com.huawei.openalliance.ad.ppskit.inter.data.VideoInfo;
import com.huawei.openalliance.ad.ppskit.ip;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.mh;
import com.huawei.openalliance.ad.ppskit.nh;
import com.huawei.openalliance.ad.ppskit.ni;
import com.huawei.openalliance.ad.ppskit.nj;
import com.huawei.openalliance.ad.ppskit.nk;
import com.huawei.openalliance.ad.ppskit.nl;
import com.huawei.openalliance.ad.ppskit.nn;
import com.huawei.openalliance.ad.ppskit.nv;
import com.huawei.openalliance.ad.ppskit.nz;
import com.huawei.openalliance.ad.ppskit.ps;
import com.huawei.openalliance.ad.ppskit.qe;
import com.huawei.openalliance.ad.ppskit.rc;
import com.huawei.openalliance.ad.ppskit.rd;
import com.huawei.openalliance.ad.ppskit.sa;
import com.huawei.openalliance.ad.ppskit.utils.ao;
import com.huawei.openalliance.ad.ppskit.utils.cf;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.dn;
import com.huawei.openalliance.ad.ppskit.utils.r;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class InterstitialVideoView extends AutoScaleSizeRelativeLayout implements ni, nj, nk, nz {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18956a = "InterstitialVideoView";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private boolean f18957b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private boolean f18958c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private boolean f18959d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private com.huawei.openalliance.ad.ppskit.inter.data.b f18960e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private VideoView f18961f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private long f18962g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private long f18963h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private int f18964i;
    private sa j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private nl f18965k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private qe f18966l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private nv f18967m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private boolean f18968n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private nh f18969o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private final nl f18970p;

    public InterstitialVideoView(Context context) {
        super(context);
        this.f18957b = false;
        this.f18958c = false;
        this.f18959d = false;
        this.f18966l = new ps();
        this.f18968n = true;
        this.f18969o = new nh() { // from class: com.huawei.openalliance.ad.ppskit.views.InterstitialVideoView.1
            @Override // com.huawei.openalliance.ad.ppskit.nh
            public void a() {
                if (lw.a()) {
                    lw.a(InterstitialVideoView.f18956a, "onBufferingStart");
                }
                InterstitialVideoView.this.f18967m.b();
                InterstitialVideoView.this.f18966l.j();
            }

            @Override // com.huawei.openalliance.ad.ppskit.nh
            public void a(int i10) {
            }

            @Override // com.huawei.openalliance.ad.ppskit.nh
            public void b() {
                InterstitialVideoView.this.f18966l.k();
            }
        };
        this.f18970p = new nl() { // from class: com.huawei.openalliance.ad.ppskit.views.InterstitialVideoView.2
            @Override // com.huawei.openalliance.ad.ppskit.nl
            public void a() {
                if (InterstitialVideoView.this.f18965k != null) {
                    InterstitialVideoView.this.f18965k.a();
                    InterstitialVideoView.this.f18966l.b(0.0f);
                }
            }

            @Override // com.huawei.openalliance.ad.ppskit.nl
            public void b() {
                if (InterstitialVideoView.this.f18965k != null) {
                    InterstitialVideoView.this.f18965k.b();
                    InterstitialVideoView.this.f18966l.b(1.0f);
                }
            }
        };
        a(context);
    }

    public InterstitialVideoView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f18957b = false;
        this.f18958c = false;
        this.f18959d = false;
        this.f18966l = new ps();
        this.f18968n = true;
        this.f18969o = new nh() { // from class: com.huawei.openalliance.ad.ppskit.views.InterstitialVideoView.1
            @Override // com.huawei.openalliance.ad.ppskit.nh
            public void a() {
                if (lw.a()) {
                    lw.a(InterstitialVideoView.f18956a, "onBufferingStart");
                }
                InterstitialVideoView.this.f18967m.b();
                InterstitialVideoView.this.f18966l.j();
            }

            @Override // com.huawei.openalliance.ad.ppskit.nh
            public void a(int i10) {
            }

            @Override // com.huawei.openalliance.ad.ppskit.nh
            public void b() {
                InterstitialVideoView.this.f18966l.k();
            }
        };
        this.f18970p = new nl() { // from class: com.huawei.openalliance.ad.ppskit.views.InterstitialVideoView.2
            @Override // com.huawei.openalliance.ad.ppskit.nl
            public void a() {
                if (InterstitialVideoView.this.f18965k != null) {
                    InterstitialVideoView.this.f18965k.a();
                    InterstitialVideoView.this.f18966l.b(0.0f);
                }
            }

            @Override // com.huawei.openalliance.ad.ppskit.nl
            public void b() {
                if (InterstitialVideoView.this.f18965k != null) {
                    InterstitialVideoView.this.f18965k.b();
                    InterstitialVideoView.this.f18966l.b(1.0f);
                }
            }
        };
        a(context);
    }

    public InterstitialVideoView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.f18957b = false;
        this.f18958c = false;
        this.f18959d = false;
        this.f18966l = new ps();
        this.f18968n = true;
        this.f18969o = new nh() { // from class: com.huawei.openalliance.ad.ppskit.views.InterstitialVideoView.1
            @Override // com.huawei.openalliance.ad.ppskit.nh
            public void a() {
                if (lw.a()) {
                    lw.a(InterstitialVideoView.f18956a, "onBufferingStart");
                }
                InterstitialVideoView.this.f18967m.b();
                InterstitialVideoView.this.f18966l.j();
            }

            @Override // com.huawei.openalliance.ad.ppskit.nh
            public void a(int i11) {
            }

            @Override // com.huawei.openalliance.ad.ppskit.nh
            public void b() {
                InterstitialVideoView.this.f18966l.k();
            }
        };
        this.f18970p = new nl() { // from class: com.huawei.openalliance.ad.ppskit.views.InterstitialVideoView.2
            @Override // com.huawei.openalliance.ad.ppskit.nl
            public void a() {
                if (InterstitialVideoView.this.f18965k != null) {
                    InterstitialVideoView.this.f18965k.a();
                    InterstitialVideoView.this.f18966l.b(0.0f);
                }
            }

            @Override // com.huawei.openalliance.ad.ppskit.nl
            public void b() {
                if (InterstitialVideoView.this.f18965k != null) {
                    InterstitialVideoView.this.f18965k.b();
                    InterstitialVideoView.this.f18966l.b(1.0f);
                }
            }
        };
        a(context);
    }

    private void a(int i10, boolean z10) {
        lw.a(f18956a, "onVideoStop, videoComplete: %s", Boolean.valueOf(z10));
        this.f18967m.c();
        if (this.f18959d) {
            this.f18959d = false;
            if (z10) {
                this.j.a(this.f18962g, System.currentTimeMillis(), this.f18963h, i10);
                this.f18966l.i();
            } else {
                this.j.b(this.f18962g, System.currentTimeMillis(), this.f18963h, i10);
                this.f18966l.m();
            }
        }
    }

    private void a(Context context) {
        LayoutInflater.from(context).inflate(R.layout.hiad_adscore_reward_pure_video_view, this);
        this.j = new sa(context, this);
        this.f18967m = new nv(f18956a);
        VideoView videoView = (VideoView) findViewById(R.id.hiad_id_video_view);
        this.f18961f = videoView;
        videoView.a((nj) this);
        this.f18961f.setScreenOnWhilePlaying(true);
        this.f18961f.setAudioFocusType(1);
        this.f18961f.setAutoScaleResizeLayoutOnVideoSizeChange(false);
        this.f18961f.setMuteOnlyOnLostAudioFocus(true);
        this.f18961f.a((nk) this);
        this.f18961f.a((ni) this);
        this.f18961f.a(this.f18969o);
        this.f18961f.setCacheType(aw.hs);
    }

    private void a(final VideoInfo videoInfo) {
        if (videoInfo == null) {
            return;
        }
        lw.b(f18956a, "checkVideoHash");
        r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.InterstitialVideoView.3
            @Override // java.lang.Runnable
            public void run() {
                if (de.i(videoInfo.getVideoDownloadUrl()) || videoInfo.b(InterstitialVideoView.this.getContext())) {
                    dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.InterstitialVideoView.3.1
                        @Override // java.lang.Runnable
                        public void run() {
                            InterstitialVideoView.this.f18961f.setVideoFileUrl(videoInfo.getVideoDownloadUrl());
                            InterstitialVideoView.this.f18957b = true;
                            if (InterstitialVideoView.this.f18958c) {
                                InterstitialVideoView.this.f18958c = false;
                                InterstitialVideoView.this.a(true);
                            }
                            InterstitialVideoView.this.f18961f.i();
                        }
                    });
                }
            }
        });
    }

    private int getMediaDuration() {
        if (this.f18964i <= 0 && this.f18960e.F() != null) {
            this.f18964i = this.f18960e.F().getVideoDuration();
        }
        return this.f18964i;
    }

    private void i() {
        if (this.f18960e == null) {
            return;
        }
        lw.b(f18956a, "loadVideoInfo");
        VideoInfo videoInfoF = this.f18960e.F();
        if (videoInfoF != null) {
            ip ipVarA = im.a(getContext(), aw.hs);
            String strC = ipVarA.c(getContext(), ipVarA.d(getContext(), videoInfoF.getVideoDownloadUrl()));
            if (ao.c(strC)) {
                lw.b(f18956a, "change path to local");
                videoInfoF.a(strC);
            }
            this.f18957b = false;
            Float videoRatio = videoInfoF.getVideoRatio();
            if (videoRatio != null && this.f18968n) {
                setRatio(videoRatio);
                this.f18961f.setRatio(videoRatio);
            }
            this.f18961f.setDefaultDuration(videoInfoF.getVideoDuration());
            a(videoInfoF);
        }
    }

    private boolean j() {
        com.huawei.openalliance.ad.ppskit.inter.data.b bVar = this.f18960e;
        if (bVar == null || bVar.F() == null || !cf.e(getContext())) {
            return false;
        }
        if (cf.a(getContext())) {
            return true;
        }
        return (de.i(this.f18960e.F().getVideoDownloadUrl()) && TextUtils.isEmpty(im.a(getContext(), aw.hs).d(getContext(), this.f18960e.F().getVideoDownloadUrl()))) ? false : true;
    }

    public void a() {
        this.f18961f.c();
    }

    @Override // com.huawei.openalliance.ad.ppskit.nj
    public void a(int i10) {
        lw.a(f18956a, "onDurationReady %s", Integer.valueOf(i10));
        if (i10 > 0) {
            this.f18964i = i10;
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.nk
    public void a(int i10, int i11) {
        if (this.f18959d) {
            this.f18966l.a(i10);
        }
    }

    public void a(long j) {
        this.j.a(j);
    }

    public void a(com.huawei.openalliance.ad.ppskit.inter.data.b bVar, ContentRecord contentRecord) {
        this.f18960e = bVar;
        this.f18961f.setPreferStartPlayTime(0);
        this.j.a(contentRecord);
        i();
    }

    @Override // com.huawei.openalliance.ad.ppskit.nk
    public void a(mh mhVar, int i10) {
        if (lw.a()) {
            lw.a(f18956a, "onMediaStart: %s", Integer.valueOf(i10));
        }
        this.f18963h = i10;
        this.f18962g = System.currentTimeMillis();
        qe qeVar = this.f18966l;
        if (i10 > 0) {
            qeVar.n();
            this.j.c();
        } else {
            if (qeVar != null && this.f18960e.F() != null) {
                this.f18966l.a(getMediaDuration(), !"y".equals(this.f18960e.F().getSoundSwitch()));
            }
            if (!this.f18959d) {
                this.j.b();
                this.j.a(this.f18967m.e(), this.f18967m.d(), this.f18962g);
            }
        }
        this.f18959d = true;
    }

    @Override // com.huawei.openalliance.ad.ppskit.ni
    public void a(mh mhVar, int i10, int i11, int i12) {
        a(i10, false);
    }

    public void a(nj njVar) {
        this.f18961f.a(njVar);
    }

    public void a(nk nkVar) {
        this.f18961f.a(nkVar);
    }

    public void a(nl nlVar) {
        this.f18965k = nlVar;
        this.f18961f.a(this.f18970p);
    }

    public void a(nn nnVar) {
        this.f18961f.a(nnVar);
    }

    public void a(qe qeVar) {
        this.f18966l = qeVar;
        this.f18966l.a(rd.a(0.0f, j(), rc.STANDALONE));
    }

    public void a(VideoView.f fVar) {
        this.f18961f.a(fVar);
    }

    public void a(String str) {
        this.j.a(str);
    }

    public void a(boolean z10) {
        if (lw.a()) {
            lw.a(f18956a, "mIsVideoReady:%s, isPlaying:%s", Boolean.valueOf(this.f18957b), Boolean.valueOf(this.f18961f.d()));
        }
        if (!this.f18957b || this.f18961f.d()) {
            this.f18958c = true;
            return;
        }
        lw.b(f18956a, "doRealPlay, auto: %s", Boolean.valueOf(z10));
        this.f18967m.a();
        this.f18961f.a(z10);
    }

    @Override // com.huawei.openalliance.ad.ppskit.nj
    public void b(int i10) {
    }

    @Override // com.huawei.openalliance.ad.ppskit.nk
    public void b(mh mhVar, int i10) {
        a(i10, false);
    }

    public boolean b() {
        return this.f18961f.d();
    }

    public void c() {
        this.f18961f.q();
        this.f18961f.setNeedPauseOnSurfaceDestory(true);
    }

    public void c(int i10) {
        this.f18961f.a(0);
        a(i10, true);
    }

    @Override // com.huawei.openalliance.ad.ppskit.nk
    public void c(mh mhVar, int i10) {
        a(i10, false);
    }

    public void d() {
        this.f18961f.p();
    }

    @Override // com.huawei.openalliance.ad.ppskit.nk
    public void d(mh mhVar, int i10) {
        a(i10, true);
    }

    public void e() {
        this.f18961f.l();
    }

    public void f() {
        this.f18961f.b();
    }

    public void g() {
        this.f18961f.e();
    }

    public void h() {
        this.f18961f.f();
    }

    public void setAutoScaleResizeLayoutOnVideoSizeChange(boolean z10) {
        VideoView videoView = this.f18961f;
        if (videoView != null) {
            videoView.setAutoScaleResizeLayoutOnVideoSizeChange(z10);
        }
    }

    public void setUnUseDefault(boolean z10) {
        this.f18968n = z10;
    }

    public void setVideoBackgroundColor(int i10) {
        VideoView videoView = this.f18961f;
        if (videoView != null) {
            videoView.setBackgroundColor(i10);
        }
    }

    public void setVideoScaleMode(int i10) {
        VideoView videoView = this.f18961f;
        if (videoView != null) {
            videoView.setVideoScaleMode(i10);
        }
    }
}
