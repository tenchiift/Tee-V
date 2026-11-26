package com.huawei.openalliance.ad.ppskit.views;

import android.content.Context;
import android.graphics.Bitmap;
import android.os.Build;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.handlers.af;
import com.huawei.openalliance.ad.ppskit.im;
import com.huawei.openalliance.ad.ppskit.in;
import com.huawei.openalliance.ad.ppskit.inter.data.VideoInfo;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.mh;
import com.huawei.openalliance.ad.ppskit.mi;
import com.huawei.openalliance.ad.ppskit.mk;
import com.huawei.openalliance.ad.ppskit.mm;
import com.huawei.openalliance.ad.ppskit.mn;
import com.huawei.openalliance.ad.ppskit.mp;
import com.huawei.openalliance.ad.ppskit.mu;
import com.huawei.openalliance.ad.ppskit.mv;
import com.huawei.openalliance.ad.ppskit.nh;
import com.huawei.openalliance.ad.ppskit.ni;
import com.huawei.openalliance.ad.ppskit.nk;
import com.huawei.openalliance.ad.ppskit.nl;
import com.huawei.openalliance.ad.ppskit.nn;
import com.huawei.openalliance.ad.ppskit.nv;
import com.huawei.openalliance.ad.ppskit.pp;
import com.huawei.openalliance.ad.ppskit.ps;
import com.huawei.openalliance.ad.ppskit.qe;
import com.huawei.openalliance.ad.ppskit.rc;
import com.huawei.openalliance.ad.ppskit.rd;
import com.huawei.openalliance.ad.ppskit.sh;
import com.huawei.openalliance.ad.ppskit.ss;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.cf;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.dn;
import com.huawei.openalliance.ad.ppskit.utils.dp;
import com.huawei.openalliance.ad.ppskit.yn;
import java.lang.ref.WeakReference;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class RewardVideoView extends RewardMediaView implements pp, yn {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final String f19440e = "RewardVideoView";
    private boolean A;
    private final nk B;
    private final nl C;
    private ni D;
    private nh E;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private qe f19441f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private ss f19442g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private VideoView f19443h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private boolean f19444i;
    private VideoInfo j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private boolean f19445k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private boolean f19446l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private long f19447m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private long f19448n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private boolean f19449o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private boolean f19450p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private int f19451q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private boolean f19452r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private ImageView f19453s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private nv f19454t;
    private a u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private boolean f19455v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private int f19456w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    private int f19457x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    private int f19458y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    private long f19459z;

    public static class a implements b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        WeakReference<RewardVideoView> f19464a;

        public a(RewardVideoView rewardVideoView) {
            this.f19464a = new WeakReference<>(rewardVideoView);
        }

        @Override // com.huawei.openalliance.ad.ppskit.views.RewardVideoView.b
        public void a(final int i10) {
            lw.b(RewardVideoView.f19440e, "stream error, code: %s", Integer.valueOf(i10));
            final RewardVideoView rewardVideoView = this.f19464a.get();
            if (rewardVideoView != null) {
                dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.RewardVideoView.a.1
                    @Override // java.lang.Runnable
                    public void run() {
                        rewardVideoView.a(i10);
                    }
                });
            }
        }
    }

    public interface b {
        void a(int i10);
    }

    public RewardVideoView(Context context) {
        super(context);
        this.f19441f = new ps();
        this.f19446l = true;
        this.f19452r = false;
        this.f19455v = true;
        this.f19456w = 0;
        this.f19457x = 0;
        this.f19458y = 5000;
        this.f19459z = -1L;
        this.A = false;
        this.B = new nk() { // from class: com.huawei.openalliance.ad.ppskit.views.RewardVideoView.1
            @Override // com.huawei.openalliance.ad.ppskit.nk
            public void a(int i10, int i11) {
                if (RewardVideoView.this.f19441f != null && RewardVideoView.this.f19449o) {
                    RewardVideoView.this.f19441f.a(i10);
                }
                RewardVideoView.this.f19456w = i11;
            }

            @Override // com.huawei.openalliance.ad.ppskit.nk
            public void a(mh mhVar, int i10) {
                if (lw.a()) {
                    lw.a(RewardVideoView.f19440e, "onMediaStart: %s", Integer.valueOf(i10));
                }
                RewardVideoView.this.setTryPlayStartTime(-1L);
                RewardVideoView.this.f19449o = true;
                RewardVideoView.this.f19448n = i10;
                RewardVideoView.this.f19447m = System.currentTimeMillis();
                qe qeVar = RewardVideoView.this.f19441f;
                if (i10 > 0) {
                    if (qeVar != null) {
                        RewardVideoView.this.f19441f.n();
                    }
                    RewardVideoView.this.f19442g.b();
                } else {
                    if (qeVar != null && RewardVideoView.this.j != null) {
                        lw.b(RewardVideoView.f19440e, "om start");
                        RewardVideoView.this.f19441f.a(RewardVideoView.this.j.getVideoDuration(), !"y".equals(RewardVideoView.this.j.getSoundSwitch()));
                    }
                    RewardVideoView.this.f19442g.a();
                    RewardVideoView.this.f19442g.a(RewardVideoView.this.f19454t.e(), RewardVideoView.this.f19454t.d(), RewardVideoView.this.f19447m);
                }
            }

            @Override // com.huawei.openalliance.ad.ppskit.nk
            public void b(mh mhVar, int i10) {
                RewardVideoView.this.a(i10, false);
            }

            @Override // com.huawei.openalliance.ad.ppskit.nk
            public void c(mh mhVar, int i10) {
                RewardVideoView.this.a(i10, false);
            }

            @Override // com.huawei.openalliance.ad.ppskit.nk
            public void d(mh mhVar, int i10) {
                RewardVideoView.this.a(i10, true);
            }
        };
        this.C = new nl() { // from class: com.huawei.openalliance.ad.ppskit.views.RewardVideoView.2
            @Override // com.huawei.openalliance.ad.ppskit.nl
            public void a() {
                if (RewardVideoView.this.j != null) {
                    RewardVideoView.this.j.e("n");
                    RewardVideoView.this.f19441f.b(0.0f);
                }
            }

            @Override // com.huawei.openalliance.ad.ppskit.nl
            public void b() {
                if (RewardVideoView.this.j != null) {
                    RewardVideoView.this.j.e("y");
                    RewardVideoView.this.f19441f.b(1.0f);
                }
            }
        };
        this.D = new ni() { // from class: com.huawei.openalliance.ad.ppskit.views.RewardVideoView.3
            @Override // com.huawei.openalliance.ad.ppskit.ni
            public void a(mh mhVar, int i10, int i11, int i12) {
                RewardVideoView.this.a(i10, false);
            }
        };
        this.E = new nh() { // from class: com.huawei.openalliance.ad.ppskit.views.RewardVideoView.4
            @Override // com.huawei.openalliance.ad.ppskit.nh
            public void a() {
                RewardVideoView.this.f19441f.j();
                if (lw.a()) {
                    lw.a(RewardVideoView.f19440e, "onBufferingStart");
                }
                RewardVideoView.this.f19454t.b();
            }

            @Override // com.huawei.openalliance.ad.ppskit.nh
            public void a(int i10) {
            }

            @Override // com.huawei.openalliance.ad.ppskit.nh
            public void b() {
                RewardVideoView.this.f19441f.k();
            }
        };
        a(context);
    }

    public RewardVideoView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f19441f = new ps();
        this.f19446l = true;
        this.f19452r = false;
        this.f19455v = true;
        this.f19456w = 0;
        this.f19457x = 0;
        this.f19458y = 5000;
        this.f19459z = -1L;
        this.A = false;
        this.B = new nk() { // from class: com.huawei.openalliance.ad.ppskit.views.RewardVideoView.1
            @Override // com.huawei.openalliance.ad.ppskit.nk
            public void a(int i10, int i11) {
                if (RewardVideoView.this.f19441f != null && RewardVideoView.this.f19449o) {
                    RewardVideoView.this.f19441f.a(i10);
                }
                RewardVideoView.this.f19456w = i11;
            }

            @Override // com.huawei.openalliance.ad.ppskit.nk
            public void a(mh mhVar, int i10) {
                if (lw.a()) {
                    lw.a(RewardVideoView.f19440e, "onMediaStart: %s", Integer.valueOf(i10));
                }
                RewardVideoView.this.setTryPlayStartTime(-1L);
                RewardVideoView.this.f19449o = true;
                RewardVideoView.this.f19448n = i10;
                RewardVideoView.this.f19447m = System.currentTimeMillis();
                qe qeVar = RewardVideoView.this.f19441f;
                if (i10 > 0) {
                    if (qeVar != null) {
                        RewardVideoView.this.f19441f.n();
                    }
                    RewardVideoView.this.f19442g.b();
                } else {
                    if (qeVar != null && RewardVideoView.this.j != null) {
                        lw.b(RewardVideoView.f19440e, "om start");
                        RewardVideoView.this.f19441f.a(RewardVideoView.this.j.getVideoDuration(), !"y".equals(RewardVideoView.this.j.getSoundSwitch()));
                    }
                    RewardVideoView.this.f19442g.a();
                    RewardVideoView.this.f19442g.a(RewardVideoView.this.f19454t.e(), RewardVideoView.this.f19454t.d(), RewardVideoView.this.f19447m);
                }
            }

            @Override // com.huawei.openalliance.ad.ppskit.nk
            public void b(mh mhVar, int i10) {
                RewardVideoView.this.a(i10, false);
            }

            @Override // com.huawei.openalliance.ad.ppskit.nk
            public void c(mh mhVar, int i10) {
                RewardVideoView.this.a(i10, false);
            }

            @Override // com.huawei.openalliance.ad.ppskit.nk
            public void d(mh mhVar, int i10) {
                RewardVideoView.this.a(i10, true);
            }
        };
        this.C = new nl() { // from class: com.huawei.openalliance.ad.ppskit.views.RewardVideoView.2
            @Override // com.huawei.openalliance.ad.ppskit.nl
            public void a() {
                if (RewardVideoView.this.j != null) {
                    RewardVideoView.this.j.e("n");
                    RewardVideoView.this.f19441f.b(0.0f);
                }
            }

            @Override // com.huawei.openalliance.ad.ppskit.nl
            public void b() {
                if (RewardVideoView.this.j != null) {
                    RewardVideoView.this.j.e("y");
                    RewardVideoView.this.f19441f.b(1.0f);
                }
            }
        };
        this.D = new ni() { // from class: com.huawei.openalliance.ad.ppskit.views.RewardVideoView.3
            @Override // com.huawei.openalliance.ad.ppskit.ni
            public void a(mh mhVar, int i10, int i11, int i12) {
                RewardVideoView.this.a(i10, false);
            }
        };
        this.E = new nh() { // from class: com.huawei.openalliance.ad.ppskit.views.RewardVideoView.4
            @Override // com.huawei.openalliance.ad.ppskit.nh
            public void a() {
                RewardVideoView.this.f19441f.j();
                if (lw.a()) {
                    lw.a(RewardVideoView.f19440e, "onBufferingStart");
                }
                RewardVideoView.this.f19454t.b();
            }

            @Override // com.huawei.openalliance.ad.ppskit.nh
            public void a(int i10) {
            }

            @Override // com.huawei.openalliance.ad.ppskit.nh
            public void b() {
                RewardVideoView.this.f19441f.k();
            }
        };
        a(context);
    }

    public RewardVideoView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.f19441f = new ps();
        this.f19446l = true;
        this.f19452r = false;
        this.f19455v = true;
        this.f19456w = 0;
        this.f19457x = 0;
        this.f19458y = 5000;
        this.f19459z = -1L;
        this.A = false;
        this.B = new nk() { // from class: com.huawei.openalliance.ad.ppskit.views.RewardVideoView.1
            @Override // com.huawei.openalliance.ad.ppskit.nk
            public void a(int i11, int i12) {
                if (RewardVideoView.this.f19441f != null && RewardVideoView.this.f19449o) {
                    RewardVideoView.this.f19441f.a(i11);
                }
                RewardVideoView.this.f19456w = i12;
            }

            @Override // com.huawei.openalliance.ad.ppskit.nk
            public void a(mh mhVar, int i11) {
                if (lw.a()) {
                    lw.a(RewardVideoView.f19440e, "onMediaStart: %s", Integer.valueOf(i11));
                }
                RewardVideoView.this.setTryPlayStartTime(-1L);
                RewardVideoView.this.f19449o = true;
                RewardVideoView.this.f19448n = i11;
                RewardVideoView.this.f19447m = System.currentTimeMillis();
                qe qeVar = RewardVideoView.this.f19441f;
                if (i11 > 0) {
                    if (qeVar != null) {
                        RewardVideoView.this.f19441f.n();
                    }
                    RewardVideoView.this.f19442g.b();
                } else {
                    if (qeVar != null && RewardVideoView.this.j != null) {
                        lw.b(RewardVideoView.f19440e, "om start");
                        RewardVideoView.this.f19441f.a(RewardVideoView.this.j.getVideoDuration(), !"y".equals(RewardVideoView.this.j.getSoundSwitch()));
                    }
                    RewardVideoView.this.f19442g.a();
                    RewardVideoView.this.f19442g.a(RewardVideoView.this.f19454t.e(), RewardVideoView.this.f19454t.d(), RewardVideoView.this.f19447m);
                }
            }

            @Override // com.huawei.openalliance.ad.ppskit.nk
            public void b(mh mhVar, int i11) {
                RewardVideoView.this.a(i11, false);
            }

            @Override // com.huawei.openalliance.ad.ppskit.nk
            public void c(mh mhVar, int i11) {
                RewardVideoView.this.a(i11, false);
            }

            @Override // com.huawei.openalliance.ad.ppskit.nk
            public void d(mh mhVar, int i11) {
                RewardVideoView.this.a(i11, true);
            }
        };
        this.C = new nl() { // from class: com.huawei.openalliance.ad.ppskit.views.RewardVideoView.2
            @Override // com.huawei.openalliance.ad.ppskit.nl
            public void a() {
                if (RewardVideoView.this.j != null) {
                    RewardVideoView.this.j.e("n");
                    RewardVideoView.this.f19441f.b(0.0f);
                }
            }

            @Override // com.huawei.openalliance.ad.ppskit.nl
            public void b() {
                if (RewardVideoView.this.j != null) {
                    RewardVideoView.this.j.e("y");
                    RewardVideoView.this.f19441f.b(1.0f);
                }
            }
        };
        this.D = new ni() { // from class: com.huawei.openalliance.ad.ppskit.views.RewardVideoView.3
            @Override // com.huawei.openalliance.ad.ppskit.ni
            public void a(mh mhVar, int i11, int i12, int i13) {
                RewardVideoView.this.a(i11, false);
            }
        };
        this.E = new nh() { // from class: com.huawei.openalliance.ad.ppskit.views.RewardVideoView.4
            @Override // com.huawei.openalliance.ad.ppskit.nh
            public void a() {
                RewardVideoView.this.f19441f.j();
                if (lw.a()) {
                    lw.a(RewardVideoView.f19440e, "onBufferingStart");
                }
                RewardVideoView.this.f19454t.b();
            }

            @Override // com.huawei.openalliance.ad.ppskit.nh
            public void a(int i11) {
            }

            @Override // com.huawei.openalliance.ad.ppskit.nh
            public void b() {
                RewardVideoView.this.f19441f.k();
            }
        };
        a(context);
    }

    private void a(int i10, int i11) {
        ss ssVar = this.f19442g;
        if (ssVar == null || i10 != 1 || i10 == i11) {
            return;
        }
        ssVar.a(i11);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(int i10, boolean z10) {
        this.f19454t.c();
        if (this.f19449o) {
            this.f19449o = false;
            setPreferStartPlayTime(i10);
            if (z10 || this.f19452r) {
                this.f19442g.a(this.f19447m, System.currentTimeMillis(), this.f19448n, i10);
                this.f19441f.i();
            } else {
                this.f19442g.b(this.f19447m, System.currentTimeMillis(), this.f19448n, i10);
                this.f19441f.m();
            }
        }
    }

    private void a(Context context) {
        LayoutInflater.from(context).inflate(R.layout.hiad_adscore_reward_pure_video_view, this);
        this.f19442g = new sh(context, this);
        this.f19454t = new nv(f19440e);
        this.u = new a(this);
        VideoView videoView = (VideoView) findViewById(R.id.hiad_id_video_view);
        this.f19443h = videoView;
        videoView.setScreenOnWhilePlaying(true);
        this.f19443h.setAutoScaleResizeLayoutOnVideoSizeChange(false);
        this.f19443h.a(this.B);
        this.f19443h.a(this.D);
        this.f19443h.a(this.C);
        this.f19443h.a(this.E);
        this.f19443h.setMuteOnlyOnLostAudioFocus(true);
        this.f19443h.setCacheType(aw.hs);
    }

    private void b(boolean z10, boolean z11) {
        lw.b(f19440e, "doRealPlay, auto:%s, isMute:%s", Boolean.valueOf(z10), Boolean.valueOf(z11));
        this.f19454t.a();
        if (z11) {
            this.f19443h.e();
        } else {
            this.f19443h.f();
        }
        if (!this.f19443h.getCurrentState().a(mi.a.PLAYBACK_COMPLETED)) {
            this.f19443h.setPreferStartPlayTime(this.f19451q);
        } else if (Build.VERSION.SDK_INT >= 26) {
            this.f19443h.a(this.f19451q, 1);
        } else {
            this.f19443h.a(this.f19451q);
        }
        this.f19443h.a(z10);
        setTryPlayStartTime(ay.d());
    }

    private void j() {
        VideoView videoView;
        Integer num;
        Integer num2 = -2;
        if (this.f19442g == null || this.f19454t == null || (videoView = this.f19443h) == null || this.A) {
            return;
        }
        mi currentState = videoView.getCurrentState();
        mi.a aVar = mi.a.ERROR;
        if (currentState.a(aVar)) {
            num = num2;
        } else {
            num = o() ? -1 : null;
        }
        num2 = currentState.a(aVar) ? -2 : num;
        if (num2 != null) {
            this.A = true;
            lw.b(f19440e, "video error: %s", num2);
            long jD = this.f19459z > 0 ? ay.d() - this.f19459z : 0L;
            lw.a(f19440e, "do play time: %s", Long.valueOf(jD));
            this.f19442g.a(getContext().getApplicationContext(), jD, this.f19456w, num2.intValue());
        }
    }

    private void k() {
        if (((RewardMediaView) this).f19426a == null) {
            return;
        }
        lw.b(f19440e, "loadVideoInfo");
        VideoInfo videoInfoD = ((RewardMediaView) this).f19426a.D();
        if (videoInfoD != null) {
            this.j = videoInfoD;
            Float videoRatio = videoInfoD.getVideoRatio();
            if (videoRatio != null && this.f19455v) {
                setRatio(videoRatio);
                this.f19443h.setRatio(videoRatio);
            }
            this.f19443h.setDefaultDuration(this.j.getVideoDuration());
            if (!h()) {
                this.f19442g.a(this.j);
            }
            this.f19445k = false;
            this.f19446l = true;
        }
    }

    private void m() {
        lw.b(f19440e, "resetVideoView");
        setPreferStartPlayTime(0);
        this.f19444i = false;
        this.f19445k = false;
        this.f19446l = true;
        this.A = false;
    }

    private boolean n() {
        if (this.j == null || !cf.e(getContext())) {
            return false;
        }
        if (cf.a(getContext())) {
            return true;
        }
        return (de.i(this.j.getVideoDownloadUrl()) && TextUtils.isEmpty(im.a(getContext(), aw.hs).d(getContext(), this.j.getVideoDownloadUrl()))) ? false : true;
    }

    private boolean o() {
        return this.f19459z > 0 && !this.f19449o && ay.d() - this.f19459z > ((long) this.f19458y);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setTryPlayStartTime(long j) {
        this.f19459z = j;
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.RewardMediaView, com.huawei.openalliance.ad.ppskit.yl
    public void a() {
        this.f19443h.c();
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.RewardMediaView, com.huawei.openalliance.ad.ppskit.yl
    public void a(long j) {
        this.f19442g.a(j);
    }

    @Override // com.huawei.openalliance.ad.ppskit.yn
    public void a(VideoInfo videoInfo, boolean z10) {
        mm mmVar;
        lw.b(f19440e, "onCheckVideoHashResult sucess: %s", Boolean.valueOf(z10));
        if (!z10 || this.j == null || videoInfo == null) {
            return;
        }
        this.j = videoInfo;
        this.f19444i = true;
        String videoDownloadUrl = videoInfo.getVideoDownloadUrl();
        ((RewardMediaView) this).f19427b = videoDownloadUrl;
        int videoPlayMode = videoInfo.getVideoPlayMode();
        boolean zI = de.i(videoDownloadUrl);
        if (zI) {
            videoPlayMode = 2;
        }
        if (zI && h() && mu.a() != null) {
            Context applicationContext = getContext().getApplicationContext();
            try {
                mp.a().c();
                mv mvVar = new mv(new mk(applicationContext), new in(applicationContext, aw.hr));
                mn mnVar = new mn(mvVar, mu.a(), this.u);
                mnVar.a(applicationContext);
                mmVar = new mm(applicationContext, mvVar, mnVar);
            } catch (Exception e10) {
                lw.d(f19440e, "CreativeHttpServer boot failed ,erorr:%s", e10.getClass().getSimpleName());
                mmVar = null;
            }
            String strA = mmVar != null ? mmVar.a(videoInfo) : null;
            if (!TextUtils.isEmpty(strA)) {
                lw.b(f19440e, "use local proxy");
                videoPlayMode = 3;
                videoDownloadUrl = strA;
            }
        }
        lw.b(f19440e, "videoUrl: %s", dp.a(videoDownloadUrl));
        a(videoInfo.getVideoPlayMode(), videoPlayMode);
        this.f19443h.setVideoFileUrl(videoDownloadUrl);
        if (this.f19445k) {
            lw.b(f19440e, "play when hash check success");
            b(true, this.f19450p);
        }
        if (this.f19446l) {
            lw.b(f19440e, "prefect when hash check success");
            this.f19443h.i();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.RewardMediaView, com.huawei.openalliance.ad.ppskit.yl
    public void a(com.huawei.openalliance.ad.ppskit.inter.data.c cVar, ContentRecord contentRecord) {
        mi currentState = this.f19443h.getCurrentState();
        if (((RewardMediaView) this).f19426a == cVar && currentState.b(mi.a.IDLE) && currentState.b(mi.a.ERROR)) {
            lw.b(f19440e, "setRewardVideoAd - has the same ad");
            return;
        }
        super.a(cVar, contentRecord);
        lw.b(f19440e, "set reward ad:" + cVar.c());
        m();
        this.f19442g.a(contentRecord);
        if (((RewardMediaView) this).f19426a == null) {
            this.j = null;
        } else {
            k();
            this.f19458y = af.a(getContext().getApplicationContext()).f(((RewardMediaView) this).f19426a.d());
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.yl
    public void a(nh nhVar) {
        this.f19443h.a(nhVar);
    }

    @Override // com.huawei.openalliance.ad.ppskit.yl
    public void a(ni niVar) {
        this.f19443h.a(niVar);
    }

    @Override // com.huawei.openalliance.ad.ppskit.yl
    public void a(nk nkVar) {
        this.f19443h.a(nkVar);
    }

    @Override // com.huawei.openalliance.ad.ppskit.yl
    public void a(nl nlVar) {
        this.f19443h.a(nlVar);
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.RewardMediaView, com.huawei.openalliance.ad.ppskit.yl
    public void a(nn nnVar) {
        super.a(nnVar);
        this.f19443h.a(nnVar);
    }

    public void a(qe qeVar) {
        this.f19441f = qeVar;
        this.f19441f.a(rd.a(0.0f, n(), rc.STANDALONE));
    }

    public void a(VideoView.f fVar) {
        this.f19443h.a(fVar);
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.RewardMediaView, com.huawei.openalliance.ad.ppskit.yl
    public void a(String str) {
        this.f19442g.a(str);
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.RewardMediaView, com.huawei.openalliance.ad.ppskit.yl
    public void a(boolean z10, boolean z11) {
        lw.b(f19440e, "play, auto:" + z10 + ", isMute:" + z11);
        if (this.f19444i) {
            b(z10, z11);
        } else {
            this.f19445k = true;
            this.f19450p = z11;
        }
    }

    public boolean a(int i10, boolean z10, int i11) {
        VideoInfo videoInfo;
        if (this.f19443h == null || (videoInfo = this.j) == null || TextUtils.isEmpty(videoInfo.g())) {
            lw.c(f19440e, "switch to online play, videoView or videoInfo is null");
            return false;
        }
        this.f19443h.setVideoFileUrl(this.j.g());
        this.f19451q = i10;
        b(true, z10);
        a(this.j.getVideoPlayMode(), i11 == -5 ? 102 : 101);
        return true;
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.RewardMediaView, com.huawei.openalliance.ad.ppskit.yl
    public void b() {
        this.f19443h.b();
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.RewardMediaView
    public void b(int i10) {
        a(i10, true);
        this.f19443h.h();
    }

    @Override // com.huawei.openalliance.ad.ppskit.yl
    public void b(nh nhVar) {
        this.f19443h.b(nhVar);
    }

    @Override // com.huawei.openalliance.ad.ppskit.yl
    public void b(ni niVar) {
        this.f19443h.b(niVar);
    }

    @Override // com.huawei.openalliance.ad.ppskit.yl
    public void b(nk nkVar) {
        this.f19443h.b(nkVar);
    }

    @Override // com.huawei.openalliance.ad.ppskit.yl
    public void b(nl nlVar) {
        this.f19443h.b(nlVar);
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.RewardMediaView, com.huawei.openalliance.ad.ppskit.yl
    public void b(nn nnVar) {
        super.b(nnVar);
        this.f19443h.b(nnVar);
    }

    public void b(VideoView.f fVar) {
        this.f19443h.b(fVar);
    }

    public void c(int i10) {
        this.f19443h.a(i10);
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.RewardMediaView, com.huawei.openalliance.ad.ppskit.yl
    public boolean c() {
        return this.f19443h.d();
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.RewardMediaView, com.huawei.openalliance.ad.ppskit.yl
    public void d() {
        this.f19443h.e();
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.RewardMediaView, com.huawei.openalliance.ad.ppskit.yl
    public void e() {
        this.f19443h.f();
    }

    public void g() {
        if (h()) {
            this.f19442g.a(this.j);
        }
    }

    public mi getCurrentState() {
        return this.f19443h.getCurrentState();
    }

    @Override // com.huawei.openalliance.ad.ppskit.pp
    public View getOpenMeasureView() {
        return this;
    }

    @Override // com.huawei.openalliance.ad.ppskit.yl
    public int getPlayedProgress() {
        VideoInfo videoInfo = this.j;
        if (videoInfo != null && videoInfo.getVideoDuration() > 0) {
            this.f19457x = (int) ((getPlayedTime() / this.j.getVideoDuration()) * 100.0f);
        }
        return this.f19457x;
    }

    @Override // com.huawei.openalliance.ad.ppskit.yl
    public int getPlayedTime() {
        return this.f19456w;
    }

    public boolean h() {
        if (!ay.b(getContext())) {
            return false;
        }
        if (this.f19442g.c()) {
            return true;
        }
        lw.b(f19440e, "cacheOnlineStream switch off");
        return false;
    }

    public void i() {
        Bitmap surfaceBitmap = this.f19443h.getSurfaceBitmap();
        lw.a(f19440e, "last frame %s", surfaceBitmap);
        if (surfaceBitmap != null) {
            if (this.f19453s == null) {
                ImageView imageView = new ImageView(getContext());
                this.f19453s = imageView;
                imageView.setScaleType(ImageView.ScaleType.FIT_CENTER);
                RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-1, -1);
                layoutParams.addRule(13);
                addView(this.f19453s, layoutParams);
            }
            this.f19453s.setImageBitmap(surfaceBitmap);
            this.f19443h.setVisibility(4);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.RewardMediaView, com.huawei.openalliance.ad.ppskit.yp
    public void l() {
        lw.b(f19440e, "destroyView");
        this.A = false;
        this.f19443h.l();
    }

    @Override // com.huawei.openalliance.ad.ppskit.yp
    public void p() {
        lw.b(f19440e, "pauseView");
        j();
        setTryPlayStartTime(-1L);
        this.f19443h.p();
    }

    @Override // com.huawei.openalliance.ad.ppskit.yp
    public void q() {
        lw.b(f19440e, "resumeView");
        this.f19443h.q();
        this.f19443h.setNeedPauseOnSurfaceDestory(true);
    }

    public void setAudioFocusType(int i10) {
        this.f19443h.setAudioFocusType(i10);
    }

    public void setAutoScaleResizeLayoutOnVideoSizeChange(boolean z10) {
        VideoView videoView = this.f19443h;
        if (videoView != null) {
            videoView.setAutoScaleResizeLayoutOnVideoSizeChange(z10);
        }
    }

    public void setPreferStartPlayTime(int i10) {
        this.f19451q = i10;
        this.f19443h.setPreferStartPlayTime(i10);
    }

    public void setUnUseDefault(boolean z10) {
        this.f19455v = z10;
    }

    public void setVideoBackgroundColor(int i10) {
        VideoView videoView = this.f19443h;
        if (videoView != null) {
            videoView.setBackgroundColor(i10);
        }
    }

    public void setVideoFinish(boolean z10) {
        this.f19452r = z10;
    }

    public void setVideoScaleMode(int i10) {
        VideoView videoView = this.f19443h;
        if (videoView != null) {
            videoView.setVideoScaleMode(i10);
        }
    }
}
