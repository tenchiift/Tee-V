package com.huawei.openalliance.ad.views;

import android.animation.Animator;
import android.animation.ValueAnimator;
import android.app.Activity;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.res.Resources;
import android.graphics.Point;
import android.graphics.Rect;
import android.os.Build;
import android.os.CountDownTimer;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.DisplayMetrics;
import android.view.DisplayCutout;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewStub;
import android.view.WindowInsets;
import android.view.WindowManager;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import android.widget.TextView;
import androidx.appcompat.view.menu.r;
import com.huawei.hms.ads.cl;
import com.huawei.hms.ads.cz;
import com.huawei.hms.ads.ec;
import com.huawei.hms.ads.ed;
import com.huawei.hms.ads.er;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.ff;
import com.huawei.hms.ads.fg;
import com.huawei.hms.ads.fh;
import com.huawei.hms.ads.fi;
import com.huawei.hms.ads.fk;
import com.huawei.hms.ads.fl;
import com.huawei.hms.ads.fm;
import com.huawei.hms.ads.fs;
import com.huawei.hms.ads.fv;
import com.huawei.hms.ads.gb;
import com.huawei.hms.ads.go;
import com.huawei.hms.ads.ha;
import com.huawei.hms.ads.hw;
import com.huawei.hms.ads.ii;
import com.huawei.hms.ads.iu;
import com.huawei.hms.ads.jf;
import com.huawei.hms.ads.jm;
import com.huawei.hms.ads.jn;
import com.huawei.hms.ads.jr;
import com.huawei.hms.ads.jx;
import com.huawei.hms.ads.splash.R;
import com.huawei.openalliance.ad.beans.inner.AnalysisEventReport;
import com.huawei.openalliance.ad.beans.metadata.InteractCfg;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.inter.data.MaterialClickInfo;
import com.huawei.openalliance.ad.inter.data.l;
import com.huawei.openalliance.ad.inter.data.u;
import com.huawei.openalliance.ad.inter.listeners.m;
import com.huawei.openalliance.ad.ppskit.am;
import com.huawei.openalliance.ad.ppskit.ez;
import com.huawei.openalliance.ad.ppskit.fc;
import com.huawei.openalliance.ad.utils.aa;
import com.huawei.openalliance.ad.utils.ad;
import com.huawei.openalliance.ad.utils.ax;
import com.huawei.openalliance.ad.utils.bb;
import com.huawei.openalliance.ad.utils.bd;
import com.huawei.openalliance.ad.utils.w;
import com.huawei.openalliance.ad.views.dialog.PPSAdvertiserInfoDialog;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class PPSLinkedView extends RelativeLayout implements fv.a, jx {
    private static View.OnTouchListener bp = new View.OnTouchListener() { // from class: com.huawei.openalliance.ad.views.PPSLinkedView.5
        @Override // android.view.View.OnTouchListener
        public boolean onTouch(View view, MotionEvent motionEvent) {
            return true;
        }
    };
    private List<View> A;
    private PPSSplashView E;
    private WindowManager G;
    private com.huawei.openalliance.ad.media.b H;
    private PPSSkipButton J;
    private ImageView K;
    private boolean M;
    private h N;
    private View O;
    private int P;
    private ViewStub Q;
    private View R;
    private View T;
    private int U;
    private boolean W;
    private boolean aA;
    private boolean aB;
    private boolean aC;
    private boolean aD;
    private ValueAnimator aE;
    private boolean aF;
    private boolean aG;
    private int aH;
    private boolean aI;
    private Integer aJ;
    private boolean aK;
    private boolean aL;
    private boolean aM;
    private boolean aN;
    private int aO;
    private final String aP;
    private PPSSplashProView aQ;
    private PPSSplashSwipeView aR;
    private PPSSplashTwistView aS;
    private jn aT;
    private jm aU;
    private double aV;
    private double aW;
    private double aX;
    private float aY;
    private float aZ;

    /* JADX INFO: renamed from: aa, reason: collision with root package name */
    private long f20528aa;

    /* JADX INFO: renamed from: ab, reason: collision with root package name */
    private long f20529ab;

    /* JADX INFO: renamed from: ac, reason: collision with root package name */
    private long f20530ac;

    /* JADX INFO: renamed from: ad, reason: collision with root package name */
    private long f20531ad;

    /* JADX INFO: renamed from: ae, reason: collision with root package name */
    private boolean f20532ae;

    /* JADX INFO: renamed from: af, reason: collision with root package name */
    private boolean f20533af;

    /* JADX INFO: renamed from: ag, reason: collision with root package name */
    private final String f20534ag;

    /* JADX INFO: renamed from: ah, reason: collision with root package name */
    private int f20535ah;
    private int ai;
    private float aj;
    private float ak;
    private int al;
    private int am;
    private int an;
    private int ao;
    private float ap;
    private float aq;
    private float ar;
    private int[] as;
    private boolean at;
    private boolean au;
    private m av;
    private boolean aw;
    private boolean ax;
    private boolean ay;
    private boolean az;

    /* JADX INFO: renamed from: ba, reason: collision with root package name */
    private long f20536ba;

    /* JADX INFO: renamed from: bb, reason: collision with root package name */
    private int f20537bb;

    /* JADX INFO: renamed from: bc, reason: collision with root package name */
    private int f20538bc;

    /* JADX INFO: renamed from: bd, reason: collision with root package name */
    private int f20539bd;

    /* JADX INFO: renamed from: be, reason: collision with root package name */
    private int f20540be;

    /* JADX INFO: renamed from: bf, reason: collision with root package name */
    private WeakReference<Context> f20541bf;

    /* JADX INFO: renamed from: bg, reason: collision with root package name */
    private int f20542bg;

    /* JADX INFO: renamed from: bh, reason: collision with root package name */
    private PPSSplashSwipeClickView f20543bh;
    private PPSSplashTwistClickView bi;
    private boolean bj;
    private fm bk;
    private fk bl;
    private fi bm;
    private View.OnClickListener bn;
    private View.OnTouchListener bo;
    private View.OnTouchListener bq;
    private View.OnTouchListener br;
    private fh bs;
    private fl bt;
    private fg bu;
    private View.OnClickListener bv;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private ha f20544c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private MaterialClickInfo f20545d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private PPSAdvertiserInfoDialog f20546e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private Context f20547f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private ec f20548g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private PPSWLSView f20549h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private PPSSplashAdSourceView f20550i;
    private boolean j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private fv f20551k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private l f20552l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private fs f20553m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private int f20554n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private u f20555o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private iu f20556p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private g f20557q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private e f20558r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private f f20559s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private ff f20560t;
    private fl u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private SplashLinkedVideoView f20561v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private com.huawei.openalliance.ad.views.d f20562w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    private LinkedSurfaceView f20563x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    private TextureGlVideoView f20564y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    private PPSDestView f20565z;

    public static class a implements View.OnClickListener {
        private WeakReference<PPSLinkedView> Code;
        private AdContentData V;

        public a(PPSLinkedView pPSLinkedView, AdContentData adContentData) {
            this.Code = new WeakReference<>(pPSLinkedView);
            this.V = adContentData;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            final PPSLinkedView pPSLinkedView = this.Code.get();
            if (pPSLinkedView != null) {
                final int[] choiceViewLoc = pPSLinkedView.f20549h.getChoiceViewLoc();
                final int[] choiceViewSize = pPSLinkedView.f20549h.getChoiceViewSize();
                if (w.Code(choiceViewLoc, 2) && w.Code(choiceViewSize, 2)) {
                    bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.PPSLinkedView.a.1
                        @Override // java.lang.Runnable
                        public void run() {
                            pPSLinkedView.Code(a.this.V, choiceViewLoc, choiceViewSize);
                        }
                    });
                }
            }
        }
    }

    public static class b extends BroadcastReceiver {
        private WeakReference<PPSLinkedView> Code;

        public b(PPSLinkedView pPSLinkedView) {
            this.Code = new WeakReference<>(pPSLinkedView);
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            try {
                PPSLinkedView pPSLinkedView = this.Code.get();
                if (pPSLinkedView == null) {
                    ex.I("PPSLinkedView", "view is null");
                    return;
                }
                u uVar = pPSLinkedView.f20555o;
                l lVar = pPSLinkedView.f20552l;
                m mVar = pPSLinkedView.av;
                if ("com.huawei.hms.pps.action.LINKED_AD_STATUS_CHANGED".equals(intent.getAction())) {
                    int intExtra = intent.getIntExtra("linked_ad_play_progress", 0);
                    String stringExtra = intent.getStringExtra("linked_ad_sound_switch");
                    ex.V("PPSLinkedView", "LinkedSplashAdReceiver playProgress " + intExtra);
                    if (uVar != null) {
                        uVar.Code(stringExtra);
                        uVar.Code(intExtra);
                        return;
                    }
                    return;
                }
                if (!"com.huawei.hms.pps.action.AD_DETAIL_CLOSED".equals(intent.getAction()) || uVar == null) {
                    return;
                }
                ex.V("PPSLinkedView", "LinkedSplashAdReceiver, progress resume %s  soundSwitch %s", Integer.valueOf(uVar.L()), uVar.a());
                if (lVar != null) {
                    lVar.Code(uVar);
                }
                if (mVar != null) {
                    mVar.V(lVar);
                }
                er.Code(context).V();
            } catch (Throwable th2) {
                ex.I("PPSLinkedView", "LinkedSplashAdReceiver error: %s", th2.getClass().getSimpleName());
            }
        }
    }

    public class c implements jm.a {
        private c() {
        }

        private void Code(int i10) {
            String str;
            if (PPSLinkedView.this.f20536ba == 0) {
                PPSLinkedView.this.f20536ba = System.currentTimeMillis();
                return;
            }
            if (PPSLinkedView.this.f20537bb <= 2 || System.currentTimeMillis() - PPSLinkedView.this.f20536ba <= 1000) {
                return;
            }
            double d10 = i10;
            if (PPSLinkedView.this.aV >= d10 || PPSLinkedView.this.aW >= d10 || PPSLinkedView.this.aX >= d10) {
                ex.V("PPSLinkedView", "limitDegree: %s X: %s Y: %s Z: %s", Integer.valueOf(i10), Double.valueOf(PPSLinkedView.this.aV), Double.valueOf(PPSLinkedView.this.aW), Double.valueOf(PPSLinkedView.this.aX));
                PPSLinkedView.this.f20536ba = System.currentTimeMillis();
                PPSLinkedView.this.f20537bb = 0;
                PPSLinkedView.this.aU.V();
                PPSLinkedView.this.aT.V();
                if (PPSLinkedView.this.f20561v != null) {
                    str = PPSLinkedView.this.f20561v.getWidth() + "*" + PPSLinkedView.this.f20561v.getHeight();
                } else {
                    str = null;
                }
                PPSLinkedView.this.f20545d = new MaterialClickInfo.a().Code(Float.valueOf(com.huawei.openalliance.ad.utils.d.a(PPSLinkedView.this.getContext()))).Code(str).I(com.huawei.openalliance.ad.constant.w.f13346da).Code();
                PPSLinkedView.this.I(19);
            }
        }

        @Override // com.huawei.hms.ads.jm.a
        public void Code(float f10, float f11, float f12) {
            if (ex.Code()) {
                ex.Code("PPSLinkedView", "limitAcc: %s, xAcc: %s yAcc: %s zAcc: %s", Integer.valueOf(PPSLinkedView.this.f20540be), Float.valueOf(f10), Float.valueOf(f11), Float.valueOf(f12));
            }
            if (Math.abs(f10) >= PPSLinkedView.this.f20540be && PPSLinkedView.this.aY * f10 <= 0.0f) {
                PPSLinkedView.ae(PPSLinkedView.this);
                PPSLinkedView.this.aY = f10;
            } else if (Math.abs(f11) >= PPSLinkedView.this.f20540be && PPSLinkedView.this.aZ * f11 <= 0.0f) {
                PPSLinkedView.ae(PPSLinkedView.this);
                PPSLinkedView.this.aZ = f11;
            }
            Code(PPSLinkedView.this.f20539bd);
        }
    }

    public class d implements jn.a {
        private int B;
        private int C;
        private Integer I;
        private int S;
        private Integer V;
        private Integer Z;

        private d() {
        }

        @Override // com.huawei.hms.ads.jn.a
        public void Code(double d10, double d11, double d12) {
            ex.V("PPSLinkedView", "xDegree=%s, yDegree=%s, zDegree=%s", Double.valueOf(d10), Double.valueOf(d11), Double.valueOf(d12));
            if (this.V == null) {
                this.V = Integer.valueOf((int) d10);
            }
            if (this.I == null) {
                this.I = Integer.valueOf((int) d11);
            }
            if (this.Z == null) {
                this.Z = Integer.valueOf((int) d12);
            }
            PPSLinkedView pPSLinkedView = PPSLinkedView.this;
            double dAbs = Math.abs(d10 - ((double) this.B));
            double dAbs2 = Math.abs(d10 - ((double) this.V.intValue()));
            if (dAbs > 180.0d) {
                dAbs2 = 360.0d - dAbs2;
            }
            pPSLinkedView.aV = dAbs2;
            PPSLinkedView.this.aW = Math.abs(d11 - ((double) this.C)) > 180.0d ? 360.0d - Math.abs(d11 - ((double) this.I.intValue())) : Math.abs(d10 - ((double) this.V.intValue()));
            PPSLinkedView.this.aX = Math.abs(d12 - ((double) this.S)) > 180.0d ? 360.0d - Math.abs(d12 - ((double) this.Z.intValue())) : Math.abs(d10 - ((double) this.V.intValue()));
            if (ex.Code()) {
                ex.Code("PPSLinkedView", "diffX: %s diffY: %s diffZ: %s", Double.valueOf(PPSLinkedView.this.aV), Double.valueOf(PPSLinkedView.this.aW), Double.valueOf(PPSLinkedView.this.aX));
            }
            this.B = (int) d10;
            this.C = (int) d11;
            this.S = (int) d12;
        }
    }

    public interface e {
        void Code(int i10);
    }

    public interface f {
        void Code();
    }

    public interface g {
        void Code(int i10);
    }

    public class h extends CountDownTimer {
        final /* synthetic */ PPSLinkedView Code;

        @Override // android.os.CountDownTimer
        public void onFinish() {
            ex.V("PPSLinkedView", "CountDownTimer onFinish");
            if (this.Code.an == 1) {
                this.Code.Code((Integer) 8, false);
                this.Code.aH = 2;
                bd.Code(this.Code.aP);
                if (this.Code.aC) {
                    return;
                }
                this.Code.u();
                this.Code.aC = true;
            }
        }

        @Override // android.os.CountDownTimer
        public void onTick(long j) {
            ex.Code("PPSLinkedView", "onTick: %s", Long.valueOf(j));
        }
    }

    public PPSLinkedView(Context context) {
        super(context);
        this.f20544c = new go();
        this.j = true;
        this.f20554n = 1;
        this.M = true;
        this.U = 0;
        this.W = false;
        this.f20530ac = -1L;
        this.f20532ae = false;
        this.f20533af = false;
        this.f20534ag = com.huawei.openalliance.ad.constant.w.f13326ah + hashCode();
        this.f20535ah = 0;
        this.ai = 0;
        this.ao = 3500;
        this.as = new int[2];
        this.at = false;
        this.au = false;
        this.aw = false;
        this.ax = false;
        this.ay = false;
        this.az = false;
        this.aA = false;
        this.aB = false;
        this.aC = false;
        this.aD = false;
        this.aF = false;
        this.aG = false;
        this.aI = true;
        this.aK = true;
        this.aL = true;
        this.aM = false;
        this.aN = false;
        this.aO = 0;
        this.aP = "skip_btn_delay_id_" + hashCode();
        this.bj = false;
        this.bk = new fm() { // from class: com.huawei.openalliance.ad.views.PPSLinkedView.20
            @Override // com.huawei.hms.ads.fm
            public void Code() {
                ex.Code("PPSLinkedView", "onVideoRenderStart, alreadyNotified: %s", Boolean.valueOf(PPSLinkedView.this.aM));
                if (PPSLinkedView.this.aM) {
                    return;
                }
                PPSLinkedView.this.aM = true;
                PPSLinkedView.this.x();
            }
        };
        this.bl = new fk() { // from class: com.huawei.openalliance.ad.views.PPSLinkedView.21
            @Override // com.huawei.hms.ads.fk
            public void Code(int i10, int i11) {
                if (i11 > 0 && !PPSLinkedView.this.aM) {
                    ex.Code("PPSLinkedView", "onProgress onRenderStart, playtime: %s", Integer.valueOf(i11));
                    PPSLinkedView.this.aM = true;
                    PPSLinkedView.this.x();
                }
                if (i11 > 0) {
                    PPSLinkedView.this.f20555o.Code(i11);
                    PPSLinkedView.this.setPlaying(true);
                }
                if (PPSLinkedView.this.f20560t != null) {
                    PPSLinkedView.this.f20560t.Code(i10, i11);
                }
                if (PPSLinkedView.this.W) {
                    PPSLinkedView.this.f20544c.Code(i10);
                }
                if (PPSLinkedView.this.f20556p != null) {
                    PPSLinkedView.this.f20556p.Code(PPSLinkedView.this.f20547f, i11, PPSLinkedView.this.f20555o == null ? 0L : PPSLinkedView.this.f20555o.I());
                }
            }

            @Override // com.huawei.hms.ads.fk
            public void Code(com.huawei.openalliance.ad.media.b bVar, int i10) {
                ex.V("PPSLinkedView", "onMediaStart: %s", Integer.valueOf(i10));
                PPSLinkedView.this.W = true;
                PPSLinkedView.this.setPlaying(true);
                PPSLinkedView.this.f20531ad = i10;
                PPSLinkedView.this.f20529ab = System.currentTimeMillis();
                if (!PPSLinkedView.this.at) {
                    PPSLinkedView.this.w();
                    PPSLinkedView.this.i();
                }
                if (i10 > 0) {
                    PPSLinkedView.this.f20556p.D();
                    PPSLinkedView.this.f20544c.f();
                } else {
                    PPSLinkedView.this.f20556p.F();
                    if (PPSLinkedView.this.f20544c != null && PPSLinkedView.this.f20555o != null) {
                        ex.V("PPSLinkedView", "om start");
                        PPSLinkedView.this.f20544c.Code(PPSLinkedView.this.f20555o.I(), !"y".equals(PPSLinkedView.this.f20555o.a()));
                    }
                }
                if (PPSLinkedView.this.f20552l != null && PPSLinkedView.this.f20552l.I()) {
                    cz.Code(PPSLinkedView.this.f20547f, PPSLinkedView.this.f20552l.n(), PPSLinkedView.this.f20552l.L(), (System.currentTimeMillis() - PPSLinkedView.this.f20548g.Q().longValue()) - ((long) PPSLinkedView.this.f20548g.R()), PPSLinkedView.this.f20552l.m(), am.au);
                }
                if (PPSLinkedView.this.f20560t != null) {
                    PPSLinkedView.this.f20560t.Code(i10);
                }
            }

            @Override // com.huawei.hms.ads.fk
            public void I(com.huawei.openalliance.ad.media.b bVar, int i10) {
                ex.V("PPSLinkedView", "onMediaStop: %s", Integer.valueOf(i10));
                PPSLinkedView.this.Code(i10, false);
                if (PPSLinkedView.this.f20560t != null) {
                    PPSLinkedView.this.f20560t.I(i10);
                }
            }

            @Override // com.huawei.hms.ads.fk
            public void V(com.huawei.openalliance.ad.media.b bVar, int i10) {
                ex.V("PPSLinkedView", "onMediaPause: %s", Integer.valueOf(i10));
                PPSLinkedView.this.Code(i10, false);
                if (PPSLinkedView.this.f20560t != null) {
                    PPSLinkedView.this.f20560t.V(i10);
                }
            }

            @Override // com.huawei.hms.ads.fk
            public void Z(com.huawei.openalliance.ad.media.b bVar, int i10) {
                ex.V("PPSLinkedView", "onMediaCompletion: %s", Integer.valueOf(i10));
                PPSLinkedView.this.Code(i10, true);
                PPSLinkedView.this.bj = true;
                if (PPSLinkedView.this.an == 2 && PPSLinkedView.this.f20551k != null && PPSLinkedView.this.f20551k.F()) {
                    ex.V("PPSLinkedView", "onMediaCompletion, start play");
                    PPSLinkedView.this.H.V();
                    PPSLinkedView.this.setPlaying(true);
                }
                if (PPSLinkedView.this.f20560t != null) {
                    PPSLinkedView.this.f20560t.Z(i10);
                }
                if (PPSLinkedView.this.f20556p != null) {
                    long j = i10;
                    PPSLinkedView.this.f20556p.Code(PPSLinkedView.this.f20547f, j, j);
                }
            }
        };
        this.bm = new fi() { // from class: com.huawei.openalliance.ad.views.PPSLinkedView.2
            @Override // com.huawei.hms.ads.fi
            public void Code(int i10) {
                ex.V("PPSLinkedView", "onDurationReady:");
                if (!PPSLinkedView.this.aG && PPSLinkedView.this.f20559s != null) {
                    PPSLinkedView.this.aG = true;
                    PPSLinkedView.this.f20559s.Code();
                }
                if (PPSLinkedView.this.aJ == null) {
                    PPSLinkedView.this.aJ = Integer.valueOf(i10);
                    if (PPSLinkedView.this.f20552l == null || PPSLinkedView.this.f20552l.C() == null) {
                        return;
                    }
                    PPSLinkedView.this.f20552l.C().V(i10);
                }
            }

            @Override // com.huawei.hms.ads.fi
            public void V(int i10) {
            }
        };
        this.bn = new View.OnClickListener() { // from class: com.huawei.openalliance.ad.views.PPSLinkedView.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                int i10;
                if (PPSLinkedView.this.j) {
                    if (PPSLinkedView.this.an == 1) {
                        PPSLinkedView pPSLinkedView = PPSLinkedView.this;
                        if (!pPSLinkedView.Code(pPSLinkedView.f20545d)) {
                            return;
                        }
                    }
                    PPSLinkedView.this.j = false;
                    ex.V("PPSLinkedView", "onClick");
                    if (PPSLinkedView.this.an == 2) {
                        i10 = 10;
                    } else {
                        i10 = 2 == PPSLinkedView.this.aQ.getMode() ? 17 : 9;
                        PPSLinkedView.this.m();
                    }
                    PPSLinkedView.this.I(i10);
                    bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.PPSLinkedView.3.1
                        @Override // java.lang.Runnable
                        public void run() {
                            PPSLinkedView.this.j = true;
                        }
                    }, 500L);
                }
            }
        };
        this.bo = new View.OnTouchListener() { // from class: com.huawei.openalliance.ad.views.PPSLinkedView.4
            private float I;
            private float V;

            private boolean Code(float f10, float f11) {
                if (PPSLinkedView.this.f20542bg == 0 && f11 >= PPSLinkedView.this.f20538bc) {
                    return true;
                }
                if (1 == PPSLinkedView.this.f20542bg) {
                    return Math.sqrt((double) ((f11 * f11) + (f10 * f10))) >= ((double) PPSLinkedView.this.f20538bc);
                }
                return false;
            }

            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view, MotionEvent motionEvent) {
                if (motionEvent.getAction() == 0) {
                    this.V = motionEvent.getX();
                    this.I = motionEvent.getY();
                    if (ex.Code()) {
                        ex.Code("PPSLinkedView", "startX = %s, startY = %s", Float.valueOf(this.V), Float.valueOf(this.I));
                    }
                    PPSLinkedView.this.f20545d = jr.Code(view, motionEvent);
                }
                if (2 == motionEvent.getAction()) {
                    float x2 = motionEvent.getX();
                    float y8 = motionEvent.getY();
                    if (ex.Code()) {
                        ex.Code("PPSLinkedView", "endX = %s, endY = %s, startX - endX = %s, startY-endY = %s", Float.valueOf(x2), Float.valueOf(y8), Float.valueOf(this.V - x2), Float.valueOf(this.I - y8));
                    }
                    if (Code(this.V - x2, this.I - y8)) {
                        jr.Code(view, motionEvent, com.huawei.openalliance.ad.constant.w.cZ, PPSLinkedView.this.f20545d);
                        PPSLinkedView.this.f20561v.setOnTouchListener(null);
                        PPSLinkedView.this.I(18);
                    }
                }
                return true;
            }
        };
        this.bq = new View.OnTouchListener() { // from class: com.huawei.openalliance.ad.views.PPSLinkedView.6
            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view, MotionEvent motionEvent) {
                view.setEnabled(false);
                PPSLinkedView.this.f20561v.setOnTouchListener(null);
                if (motionEvent.getAction() != 0) {
                    return true;
                }
                PPSLinkedView.this.f20545d = com.huawei.openalliance.ad.utils.j.Code(view, motionEvent);
                if (PPSLinkedView.this.f20545d != null) {
                    PPSLinkedView.this.f20545d.Code(com.huawei.openalliance.ad.constant.w.cY);
                    PPSLinkedView.this.f20545d.Code(Float.valueOf(com.huawei.openalliance.ad.utils.d.a(view.getContext())));
                }
                PPSLinkedView.this.I(17);
                return true;
            }
        };
        this.br = new View.OnTouchListener() { // from class: com.huawei.openalliance.ad.views.PPSLinkedView.7
            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view, MotionEvent motionEvent) {
                if (motionEvent.getAction() == 0) {
                    PPSLinkedView.this.f20545d = jr.Code(view, motionEvent);
                }
                if (1 != motionEvent.getAction()) {
                    return false;
                }
                jr.Code(view, motionEvent, null, PPSLinkedView.this.f20545d);
                return false;
            }
        };
        this.bs = new fh() { // from class: com.huawei.openalliance.ad.views.PPSLinkedView.8
            @Override // com.huawei.hms.ads.fh
            public void Code(com.huawei.openalliance.ad.media.b bVar, int i10, int i11, int i12) {
                ex.I("PPSLinkedView", "media play error, isMoved: %s", Boolean.valueOf(PPSLinkedView.this.at));
                PPSLinkedView.this.E();
                PPSLinkedView.this.G();
                PPSLinkedView.this.setPlaying(false);
                if (PPSLinkedView.this.f20560t != null) {
                    ex.V("PPSLinkedView", "call onMediaError. ");
                    PPSLinkedView.this.f20560t.Code(i10, i11, i12);
                }
            }
        };
        this.bt = new fl() { // from class: com.huawei.openalliance.ad.views.PPSLinkedView.9
            @Override // com.huawei.hms.ads.fl
            public void Code() {
                ex.V("PPSLinkedView", "onMute");
                if (PPSLinkedView.this.u != null) {
                    PPSLinkedView.this.u.Code();
                }
                PPSLinkedView.this.f20544c.V(0.0f);
            }

            @Override // com.huawei.hms.ads.fl
            public void V() {
                ex.V("PPSLinkedView", "onUnmute");
                if (PPSLinkedView.this.u != null) {
                    PPSLinkedView.this.u.V();
                }
                PPSLinkedView.this.f20544c.V(1.0f);
            }
        };
        this.bu = new fg() { // from class: com.huawei.openalliance.ad.views.PPSLinkedView.10
            @Override // com.huawei.hms.ads.fg
            public void Code() {
                PPSLinkedView.this.f20544c.b();
            }

            @Override // com.huawei.hms.ads.fg
            public void Code(int i10) {
            }

            @Override // com.huawei.hms.ads.fg
            public void V() {
                PPSLinkedView.this.f20544c.c();
            }
        };
        this.bv = new View.OnClickListener() { // from class: com.huawei.openalliance.ad.views.PPSLinkedView.11
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                PPSLinkedView.this.V(!view.isSelected());
            }
        };
        V(context);
    }

    public PPSLinkedView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f20544c = new go();
        this.j = true;
        this.f20554n = 1;
        this.M = true;
        this.U = 0;
        this.W = false;
        this.f20530ac = -1L;
        this.f20532ae = false;
        this.f20533af = false;
        this.f20534ag = com.huawei.openalliance.ad.constant.w.f13326ah + hashCode();
        this.f20535ah = 0;
        this.ai = 0;
        this.ao = 3500;
        this.as = new int[2];
        this.at = false;
        this.au = false;
        this.aw = false;
        this.ax = false;
        this.ay = false;
        this.az = false;
        this.aA = false;
        this.aB = false;
        this.aC = false;
        this.aD = false;
        this.aF = false;
        this.aG = false;
        this.aI = true;
        this.aK = true;
        this.aL = true;
        this.aM = false;
        this.aN = false;
        this.aO = 0;
        this.aP = "skip_btn_delay_id_" + hashCode();
        this.bj = false;
        this.bk = new fm() { // from class: com.huawei.openalliance.ad.views.PPSLinkedView.20
            @Override // com.huawei.hms.ads.fm
            public void Code() {
                ex.Code("PPSLinkedView", "onVideoRenderStart, alreadyNotified: %s", Boolean.valueOf(PPSLinkedView.this.aM));
                if (PPSLinkedView.this.aM) {
                    return;
                }
                PPSLinkedView.this.aM = true;
                PPSLinkedView.this.x();
            }
        };
        this.bl = new fk() { // from class: com.huawei.openalliance.ad.views.PPSLinkedView.21
            @Override // com.huawei.hms.ads.fk
            public void Code(int i10, int i11) {
                if (i11 > 0 && !PPSLinkedView.this.aM) {
                    ex.Code("PPSLinkedView", "onProgress onRenderStart, playtime: %s", Integer.valueOf(i11));
                    PPSLinkedView.this.aM = true;
                    PPSLinkedView.this.x();
                }
                if (i11 > 0) {
                    PPSLinkedView.this.f20555o.Code(i11);
                    PPSLinkedView.this.setPlaying(true);
                }
                if (PPSLinkedView.this.f20560t != null) {
                    PPSLinkedView.this.f20560t.Code(i10, i11);
                }
                if (PPSLinkedView.this.W) {
                    PPSLinkedView.this.f20544c.Code(i10);
                }
                if (PPSLinkedView.this.f20556p != null) {
                    PPSLinkedView.this.f20556p.Code(PPSLinkedView.this.f20547f, i11, PPSLinkedView.this.f20555o == null ? 0L : PPSLinkedView.this.f20555o.I());
                }
            }

            @Override // com.huawei.hms.ads.fk
            public void Code(com.huawei.openalliance.ad.media.b bVar, int i10) {
                ex.V("PPSLinkedView", "onMediaStart: %s", Integer.valueOf(i10));
                PPSLinkedView.this.W = true;
                PPSLinkedView.this.setPlaying(true);
                PPSLinkedView.this.f20531ad = i10;
                PPSLinkedView.this.f20529ab = System.currentTimeMillis();
                if (!PPSLinkedView.this.at) {
                    PPSLinkedView.this.w();
                    PPSLinkedView.this.i();
                }
                if (i10 > 0) {
                    PPSLinkedView.this.f20556p.D();
                    PPSLinkedView.this.f20544c.f();
                } else {
                    PPSLinkedView.this.f20556p.F();
                    if (PPSLinkedView.this.f20544c != null && PPSLinkedView.this.f20555o != null) {
                        ex.V("PPSLinkedView", "om start");
                        PPSLinkedView.this.f20544c.Code(PPSLinkedView.this.f20555o.I(), !"y".equals(PPSLinkedView.this.f20555o.a()));
                    }
                }
                if (PPSLinkedView.this.f20552l != null && PPSLinkedView.this.f20552l.I()) {
                    cz.Code(PPSLinkedView.this.f20547f, PPSLinkedView.this.f20552l.n(), PPSLinkedView.this.f20552l.L(), (System.currentTimeMillis() - PPSLinkedView.this.f20548g.Q().longValue()) - ((long) PPSLinkedView.this.f20548g.R()), PPSLinkedView.this.f20552l.m(), am.au);
                }
                if (PPSLinkedView.this.f20560t != null) {
                    PPSLinkedView.this.f20560t.Code(i10);
                }
            }

            @Override // com.huawei.hms.ads.fk
            public void I(com.huawei.openalliance.ad.media.b bVar, int i10) {
                ex.V("PPSLinkedView", "onMediaStop: %s", Integer.valueOf(i10));
                PPSLinkedView.this.Code(i10, false);
                if (PPSLinkedView.this.f20560t != null) {
                    PPSLinkedView.this.f20560t.I(i10);
                }
            }

            @Override // com.huawei.hms.ads.fk
            public void V(com.huawei.openalliance.ad.media.b bVar, int i10) {
                ex.V("PPSLinkedView", "onMediaPause: %s", Integer.valueOf(i10));
                PPSLinkedView.this.Code(i10, false);
                if (PPSLinkedView.this.f20560t != null) {
                    PPSLinkedView.this.f20560t.V(i10);
                }
            }

            @Override // com.huawei.hms.ads.fk
            public void Z(com.huawei.openalliance.ad.media.b bVar, int i10) {
                ex.V("PPSLinkedView", "onMediaCompletion: %s", Integer.valueOf(i10));
                PPSLinkedView.this.Code(i10, true);
                PPSLinkedView.this.bj = true;
                if (PPSLinkedView.this.an == 2 && PPSLinkedView.this.f20551k != null && PPSLinkedView.this.f20551k.F()) {
                    ex.V("PPSLinkedView", "onMediaCompletion, start play");
                    PPSLinkedView.this.H.V();
                    PPSLinkedView.this.setPlaying(true);
                }
                if (PPSLinkedView.this.f20560t != null) {
                    PPSLinkedView.this.f20560t.Z(i10);
                }
                if (PPSLinkedView.this.f20556p != null) {
                    long j = i10;
                    PPSLinkedView.this.f20556p.Code(PPSLinkedView.this.f20547f, j, j);
                }
            }
        };
        this.bm = new fi() { // from class: com.huawei.openalliance.ad.views.PPSLinkedView.2
            @Override // com.huawei.hms.ads.fi
            public void Code(int i10) {
                ex.V("PPSLinkedView", "onDurationReady:");
                if (!PPSLinkedView.this.aG && PPSLinkedView.this.f20559s != null) {
                    PPSLinkedView.this.aG = true;
                    PPSLinkedView.this.f20559s.Code();
                }
                if (PPSLinkedView.this.aJ == null) {
                    PPSLinkedView.this.aJ = Integer.valueOf(i10);
                    if (PPSLinkedView.this.f20552l == null || PPSLinkedView.this.f20552l.C() == null) {
                        return;
                    }
                    PPSLinkedView.this.f20552l.C().V(i10);
                }
            }

            @Override // com.huawei.hms.ads.fi
            public void V(int i10) {
            }
        };
        this.bn = new View.OnClickListener() { // from class: com.huawei.openalliance.ad.views.PPSLinkedView.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                int i10;
                if (PPSLinkedView.this.j) {
                    if (PPSLinkedView.this.an == 1) {
                        PPSLinkedView pPSLinkedView = PPSLinkedView.this;
                        if (!pPSLinkedView.Code(pPSLinkedView.f20545d)) {
                            return;
                        }
                    }
                    PPSLinkedView.this.j = false;
                    ex.V("PPSLinkedView", "onClick");
                    if (PPSLinkedView.this.an == 2) {
                        i10 = 10;
                    } else {
                        i10 = 2 == PPSLinkedView.this.aQ.getMode() ? 17 : 9;
                        PPSLinkedView.this.m();
                    }
                    PPSLinkedView.this.I(i10);
                    bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.PPSLinkedView.3.1
                        @Override // java.lang.Runnable
                        public void run() {
                            PPSLinkedView.this.j = true;
                        }
                    }, 500L);
                }
            }
        };
        this.bo = new View.OnTouchListener() { // from class: com.huawei.openalliance.ad.views.PPSLinkedView.4
            private float I;
            private float V;

            private boolean Code(float f10, float f11) {
                if (PPSLinkedView.this.f20542bg == 0 && f11 >= PPSLinkedView.this.f20538bc) {
                    return true;
                }
                if (1 == PPSLinkedView.this.f20542bg) {
                    return Math.sqrt((double) ((f11 * f11) + (f10 * f10))) >= ((double) PPSLinkedView.this.f20538bc);
                }
                return false;
            }

            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view, MotionEvent motionEvent) {
                if (motionEvent.getAction() == 0) {
                    this.V = motionEvent.getX();
                    this.I = motionEvent.getY();
                    if (ex.Code()) {
                        ex.Code("PPSLinkedView", "startX = %s, startY = %s", Float.valueOf(this.V), Float.valueOf(this.I));
                    }
                    PPSLinkedView.this.f20545d = jr.Code(view, motionEvent);
                }
                if (2 == motionEvent.getAction()) {
                    float x2 = motionEvent.getX();
                    float y8 = motionEvent.getY();
                    if (ex.Code()) {
                        ex.Code("PPSLinkedView", "endX = %s, endY = %s, startX - endX = %s, startY-endY = %s", Float.valueOf(x2), Float.valueOf(y8), Float.valueOf(this.V - x2), Float.valueOf(this.I - y8));
                    }
                    if (Code(this.V - x2, this.I - y8)) {
                        jr.Code(view, motionEvent, com.huawei.openalliance.ad.constant.w.cZ, PPSLinkedView.this.f20545d);
                        PPSLinkedView.this.f20561v.setOnTouchListener(null);
                        PPSLinkedView.this.I(18);
                    }
                }
                return true;
            }
        };
        this.bq = new View.OnTouchListener() { // from class: com.huawei.openalliance.ad.views.PPSLinkedView.6
            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view, MotionEvent motionEvent) {
                view.setEnabled(false);
                PPSLinkedView.this.f20561v.setOnTouchListener(null);
                if (motionEvent.getAction() != 0) {
                    return true;
                }
                PPSLinkedView.this.f20545d = com.huawei.openalliance.ad.utils.j.Code(view, motionEvent);
                if (PPSLinkedView.this.f20545d != null) {
                    PPSLinkedView.this.f20545d.Code(com.huawei.openalliance.ad.constant.w.cY);
                    PPSLinkedView.this.f20545d.Code(Float.valueOf(com.huawei.openalliance.ad.utils.d.a(view.getContext())));
                }
                PPSLinkedView.this.I(17);
                return true;
            }
        };
        this.br = new View.OnTouchListener() { // from class: com.huawei.openalliance.ad.views.PPSLinkedView.7
            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view, MotionEvent motionEvent) {
                if (motionEvent.getAction() == 0) {
                    PPSLinkedView.this.f20545d = jr.Code(view, motionEvent);
                }
                if (1 != motionEvent.getAction()) {
                    return false;
                }
                jr.Code(view, motionEvent, null, PPSLinkedView.this.f20545d);
                return false;
            }
        };
        this.bs = new fh() { // from class: com.huawei.openalliance.ad.views.PPSLinkedView.8
            @Override // com.huawei.hms.ads.fh
            public void Code(com.huawei.openalliance.ad.media.b bVar, int i10, int i11, int i12) {
                ex.I("PPSLinkedView", "media play error, isMoved: %s", Boolean.valueOf(PPSLinkedView.this.at));
                PPSLinkedView.this.E();
                PPSLinkedView.this.G();
                PPSLinkedView.this.setPlaying(false);
                if (PPSLinkedView.this.f20560t != null) {
                    ex.V("PPSLinkedView", "call onMediaError. ");
                    PPSLinkedView.this.f20560t.Code(i10, i11, i12);
                }
            }
        };
        this.bt = new fl() { // from class: com.huawei.openalliance.ad.views.PPSLinkedView.9
            @Override // com.huawei.hms.ads.fl
            public void Code() {
                ex.V("PPSLinkedView", "onMute");
                if (PPSLinkedView.this.u != null) {
                    PPSLinkedView.this.u.Code();
                }
                PPSLinkedView.this.f20544c.V(0.0f);
            }

            @Override // com.huawei.hms.ads.fl
            public void V() {
                ex.V("PPSLinkedView", "onUnmute");
                if (PPSLinkedView.this.u != null) {
                    PPSLinkedView.this.u.V();
                }
                PPSLinkedView.this.f20544c.V(1.0f);
            }
        };
        this.bu = new fg() { // from class: com.huawei.openalliance.ad.views.PPSLinkedView.10
            @Override // com.huawei.hms.ads.fg
            public void Code() {
                PPSLinkedView.this.f20544c.b();
            }

            @Override // com.huawei.hms.ads.fg
            public void Code(int i10) {
            }

            @Override // com.huawei.hms.ads.fg
            public void V() {
                PPSLinkedView.this.f20544c.c();
            }
        };
        this.bv = new View.OnClickListener() { // from class: com.huawei.openalliance.ad.views.PPSLinkedView.11
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                PPSLinkedView.this.V(!view.isSelected());
            }
        };
        V(context);
    }

    public PPSLinkedView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.f20544c = new go();
        this.j = true;
        this.f20554n = 1;
        this.M = true;
        this.U = 0;
        this.W = false;
        this.f20530ac = -1L;
        this.f20532ae = false;
        this.f20533af = false;
        this.f20534ag = com.huawei.openalliance.ad.constant.w.f13326ah + hashCode();
        this.f20535ah = 0;
        this.ai = 0;
        this.ao = 3500;
        this.as = new int[2];
        this.at = false;
        this.au = false;
        this.aw = false;
        this.ax = false;
        this.ay = false;
        this.az = false;
        this.aA = false;
        this.aB = false;
        this.aC = false;
        this.aD = false;
        this.aF = false;
        this.aG = false;
        this.aI = true;
        this.aK = true;
        this.aL = true;
        this.aM = false;
        this.aN = false;
        this.aO = 0;
        this.aP = "skip_btn_delay_id_" + hashCode();
        this.bj = false;
        this.bk = new fm() { // from class: com.huawei.openalliance.ad.views.PPSLinkedView.20
            @Override // com.huawei.hms.ads.fm
            public void Code() {
                ex.Code("PPSLinkedView", "onVideoRenderStart, alreadyNotified: %s", Boolean.valueOf(PPSLinkedView.this.aM));
                if (PPSLinkedView.this.aM) {
                    return;
                }
                PPSLinkedView.this.aM = true;
                PPSLinkedView.this.x();
            }
        };
        this.bl = new fk() { // from class: com.huawei.openalliance.ad.views.PPSLinkedView.21
            @Override // com.huawei.hms.ads.fk
            public void Code(int i11, int i12) {
                if (i12 > 0 && !PPSLinkedView.this.aM) {
                    ex.Code("PPSLinkedView", "onProgress onRenderStart, playtime: %s", Integer.valueOf(i12));
                    PPSLinkedView.this.aM = true;
                    PPSLinkedView.this.x();
                }
                if (i12 > 0) {
                    PPSLinkedView.this.f20555o.Code(i12);
                    PPSLinkedView.this.setPlaying(true);
                }
                if (PPSLinkedView.this.f20560t != null) {
                    PPSLinkedView.this.f20560t.Code(i11, i12);
                }
                if (PPSLinkedView.this.W) {
                    PPSLinkedView.this.f20544c.Code(i11);
                }
                if (PPSLinkedView.this.f20556p != null) {
                    PPSLinkedView.this.f20556p.Code(PPSLinkedView.this.f20547f, i12, PPSLinkedView.this.f20555o == null ? 0L : PPSLinkedView.this.f20555o.I());
                }
            }

            @Override // com.huawei.hms.ads.fk
            public void Code(com.huawei.openalliance.ad.media.b bVar, int i11) {
                ex.V("PPSLinkedView", "onMediaStart: %s", Integer.valueOf(i11));
                PPSLinkedView.this.W = true;
                PPSLinkedView.this.setPlaying(true);
                PPSLinkedView.this.f20531ad = i11;
                PPSLinkedView.this.f20529ab = System.currentTimeMillis();
                if (!PPSLinkedView.this.at) {
                    PPSLinkedView.this.w();
                    PPSLinkedView.this.i();
                }
                if (i11 > 0) {
                    PPSLinkedView.this.f20556p.D();
                    PPSLinkedView.this.f20544c.f();
                } else {
                    PPSLinkedView.this.f20556p.F();
                    if (PPSLinkedView.this.f20544c != null && PPSLinkedView.this.f20555o != null) {
                        ex.V("PPSLinkedView", "om start");
                        PPSLinkedView.this.f20544c.Code(PPSLinkedView.this.f20555o.I(), !"y".equals(PPSLinkedView.this.f20555o.a()));
                    }
                }
                if (PPSLinkedView.this.f20552l != null && PPSLinkedView.this.f20552l.I()) {
                    cz.Code(PPSLinkedView.this.f20547f, PPSLinkedView.this.f20552l.n(), PPSLinkedView.this.f20552l.L(), (System.currentTimeMillis() - PPSLinkedView.this.f20548g.Q().longValue()) - ((long) PPSLinkedView.this.f20548g.R()), PPSLinkedView.this.f20552l.m(), am.au);
                }
                if (PPSLinkedView.this.f20560t != null) {
                    PPSLinkedView.this.f20560t.Code(i11);
                }
            }

            @Override // com.huawei.hms.ads.fk
            public void I(com.huawei.openalliance.ad.media.b bVar, int i11) {
                ex.V("PPSLinkedView", "onMediaStop: %s", Integer.valueOf(i11));
                PPSLinkedView.this.Code(i11, false);
                if (PPSLinkedView.this.f20560t != null) {
                    PPSLinkedView.this.f20560t.I(i11);
                }
            }

            @Override // com.huawei.hms.ads.fk
            public void V(com.huawei.openalliance.ad.media.b bVar, int i11) {
                ex.V("PPSLinkedView", "onMediaPause: %s", Integer.valueOf(i11));
                PPSLinkedView.this.Code(i11, false);
                if (PPSLinkedView.this.f20560t != null) {
                    PPSLinkedView.this.f20560t.V(i11);
                }
            }

            @Override // com.huawei.hms.ads.fk
            public void Z(com.huawei.openalliance.ad.media.b bVar, int i11) {
                ex.V("PPSLinkedView", "onMediaCompletion: %s", Integer.valueOf(i11));
                PPSLinkedView.this.Code(i11, true);
                PPSLinkedView.this.bj = true;
                if (PPSLinkedView.this.an == 2 && PPSLinkedView.this.f20551k != null && PPSLinkedView.this.f20551k.F()) {
                    ex.V("PPSLinkedView", "onMediaCompletion, start play");
                    PPSLinkedView.this.H.V();
                    PPSLinkedView.this.setPlaying(true);
                }
                if (PPSLinkedView.this.f20560t != null) {
                    PPSLinkedView.this.f20560t.Z(i11);
                }
                if (PPSLinkedView.this.f20556p != null) {
                    long j = i11;
                    PPSLinkedView.this.f20556p.Code(PPSLinkedView.this.f20547f, j, j);
                }
            }
        };
        this.bm = new fi() { // from class: com.huawei.openalliance.ad.views.PPSLinkedView.2
            @Override // com.huawei.hms.ads.fi
            public void Code(int i11) {
                ex.V("PPSLinkedView", "onDurationReady:");
                if (!PPSLinkedView.this.aG && PPSLinkedView.this.f20559s != null) {
                    PPSLinkedView.this.aG = true;
                    PPSLinkedView.this.f20559s.Code();
                }
                if (PPSLinkedView.this.aJ == null) {
                    PPSLinkedView.this.aJ = Integer.valueOf(i11);
                    if (PPSLinkedView.this.f20552l == null || PPSLinkedView.this.f20552l.C() == null) {
                        return;
                    }
                    PPSLinkedView.this.f20552l.C().V(i11);
                }
            }

            @Override // com.huawei.hms.ads.fi
            public void V(int i11) {
            }
        };
        this.bn = new View.OnClickListener() { // from class: com.huawei.openalliance.ad.views.PPSLinkedView.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                int i11;
                if (PPSLinkedView.this.j) {
                    if (PPSLinkedView.this.an == 1) {
                        PPSLinkedView pPSLinkedView = PPSLinkedView.this;
                        if (!pPSLinkedView.Code(pPSLinkedView.f20545d)) {
                            return;
                        }
                    }
                    PPSLinkedView.this.j = false;
                    ex.V("PPSLinkedView", "onClick");
                    if (PPSLinkedView.this.an == 2) {
                        i11 = 10;
                    } else {
                        i11 = 2 == PPSLinkedView.this.aQ.getMode() ? 17 : 9;
                        PPSLinkedView.this.m();
                    }
                    PPSLinkedView.this.I(i11);
                    bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.PPSLinkedView.3.1
                        @Override // java.lang.Runnable
                        public void run() {
                            PPSLinkedView.this.j = true;
                        }
                    }, 500L);
                }
            }
        };
        this.bo = new View.OnTouchListener() { // from class: com.huawei.openalliance.ad.views.PPSLinkedView.4
            private float I;
            private float V;

            private boolean Code(float f10, float f11) {
                if (PPSLinkedView.this.f20542bg == 0 && f11 >= PPSLinkedView.this.f20538bc) {
                    return true;
                }
                if (1 == PPSLinkedView.this.f20542bg) {
                    return Math.sqrt((double) ((f11 * f11) + (f10 * f10))) >= ((double) PPSLinkedView.this.f20538bc);
                }
                return false;
            }

            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view, MotionEvent motionEvent) {
                if (motionEvent.getAction() == 0) {
                    this.V = motionEvent.getX();
                    this.I = motionEvent.getY();
                    if (ex.Code()) {
                        ex.Code("PPSLinkedView", "startX = %s, startY = %s", Float.valueOf(this.V), Float.valueOf(this.I));
                    }
                    PPSLinkedView.this.f20545d = jr.Code(view, motionEvent);
                }
                if (2 == motionEvent.getAction()) {
                    float x2 = motionEvent.getX();
                    float y8 = motionEvent.getY();
                    if (ex.Code()) {
                        ex.Code("PPSLinkedView", "endX = %s, endY = %s, startX - endX = %s, startY-endY = %s", Float.valueOf(x2), Float.valueOf(y8), Float.valueOf(this.V - x2), Float.valueOf(this.I - y8));
                    }
                    if (Code(this.V - x2, this.I - y8)) {
                        jr.Code(view, motionEvent, com.huawei.openalliance.ad.constant.w.cZ, PPSLinkedView.this.f20545d);
                        PPSLinkedView.this.f20561v.setOnTouchListener(null);
                        PPSLinkedView.this.I(18);
                    }
                }
                return true;
            }
        };
        this.bq = new View.OnTouchListener() { // from class: com.huawei.openalliance.ad.views.PPSLinkedView.6
            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view, MotionEvent motionEvent) {
                view.setEnabled(false);
                PPSLinkedView.this.f20561v.setOnTouchListener(null);
                if (motionEvent.getAction() != 0) {
                    return true;
                }
                PPSLinkedView.this.f20545d = com.huawei.openalliance.ad.utils.j.Code(view, motionEvent);
                if (PPSLinkedView.this.f20545d != null) {
                    PPSLinkedView.this.f20545d.Code(com.huawei.openalliance.ad.constant.w.cY);
                    PPSLinkedView.this.f20545d.Code(Float.valueOf(com.huawei.openalliance.ad.utils.d.a(view.getContext())));
                }
                PPSLinkedView.this.I(17);
                return true;
            }
        };
        this.br = new View.OnTouchListener() { // from class: com.huawei.openalliance.ad.views.PPSLinkedView.7
            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view, MotionEvent motionEvent) {
                if (motionEvent.getAction() == 0) {
                    PPSLinkedView.this.f20545d = jr.Code(view, motionEvent);
                }
                if (1 != motionEvent.getAction()) {
                    return false;
                }
                jr.Code(view, motionEvent, null, PPSLinkedView.this.f20545d);
                return false;
            }
        };
        this.bs = new fh() { // from class: com.huawei.openalliance.ad.views.PPSLinkedView.8
            @Override // com.huawei.hms.ads.fh
            public void Code(com.huawei.openalliance.ad.media.b bVar, int i11, int i12, int i13) {
                ex.I("PPSLinkedView", "media play error, isMoved: %s", Boolean.valueOf(PPSLinkedView.this.at));
                PPSLinkedView.this.E();
                PPSLinkedView.this.G();
                PPSLinkedView.this.setPlaying(false);
                if (PPSLinkedView.this.f20560t != null) {
                    ex.V("PPSLinkedView", "call onMediaError. ");
                    PPSLinkedView.this.f20560t.Code(i11, i12, i13);
                }
            }
        };
        this.bt = new fl() { // from class: com.huawei.openalliance.ad.views.PPSLinkedView.9
            @Override // com.huawei.hms.ads.fl
            public void Code() {
                ex.V("PPSLinkedView", "onMute");
                if (PPSLinkedView.this.u != null) {
                    PPSLinkedView.this.u.Code();
                }
                PPSLinkedView.this.f20544c.V(0.0f);
            }

            @Override // com.huawei.hms.ads.fl
            public void V() {
                ex.V("PPSLinkedView", "onUnmute");
                if (PPSLinkedView.this.u != null) {
                    PPSLinkedView.this.u.V();
                }
                PPSLinkedView.this.f20544c.V(1.0f);
            }
        };
        this.bu = new fg() { // from class: com.huawei.openalliance.ad.views.PPSLinkedView.10
            @Override // com.huawei.hms.ads.fg
            public void Code() {
                PPSLinkedView.this.f20544c.b();
            }

            @Override // com.huawei.hms.ads.fg
            public void Code(int i11) {
            }

            @Override // com.huawei.hms.ads.fg
            public void V() {
                PPSLinkedView.this.f20544c.c();
            }
        };
        this.bv = new View.OnClickListener() { // from class: com.huawei.openalliance.ad.views.PPSLinkedView.11
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                PPSLinkedView.this.V(!view.isSelected());
            }
        };
        V(context);
    }

    private void A() {
        String strConcat;
        try {
            if (this.R == null) {
                View viewInflate = this.Q.inflate();
                this.R = viewInflate;
                viewInflate.setId(R.id.hiad_full_logo_region);
            }
            RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams) this.R.getLayoutParams();
            if (this.f20535ah > 0) {
                ex.Code("PPSLinkedView", "left:%s, top:%s, right:%s", Integer.valueOf(layoutParams.leftMargin), Integer.valueOf(layoutParams.topMargin), Integer.valueOf(layoutParams.rightMargin));
                layoutParams.setMargins(layoutParams.leftMargin, layoutParams.topMargin + this.f20535ah, layoutParams.rightMargin, layoutParams.bottomMargin);
                this.R.setLayoutParams(layoutParams);
            }
            ImageView imageView = (ImageView) this.R.findViewById(R.id.hiad_full_mode_logo);
            int i10 = this.P;
            if (i10 > 0) {
                imageView.setImageResource(i10);
                imageView.setVisibility(0);
            } else {
                imageView.setVisibility(8);
            }
            TextView textView = (TextView) this.R.findViewById(R.id.hiad_media_name);
            int i11 = this.U;
            if (i11 <= 0) {
                textView.setVisibility(8);
            } else {
                textView.setText(i11);
                textView.setVisibility(0);
            }
        } catch (Resources.NotFoundException unused) {
            strConcat = "showFullModeLogo res not found";
            ex.I("PPSLinkedView", strConcat);
        } catch (Exception e10) {
            strConcat = "showFullModeLogo ".concat(e10.getClass().getSimpleName());
            ex.I("PPSLinkedView", strConcat);
        }
    }

    private void B(int i10) {
        String strI_;
        String strN;
        AnalysisEventReport analysisEventReport = new AnalysisEventReport();
        l lVar = this.f20552l;
        if (lVar != null) {
            strI_ = lVar.i_();
            strN = this.f20552l.n();
            AdContentData adContentData = new AdContentData();
            adContentData.B(this.f20552l.L());
            adContentData.D(this.f20552l.i_());
            analysisEventReport.Code(adContentData);
        } else {
            strI_ = null;
            strN = null;
        }
        analysisEventReport.Code(i10);
        analysisEventReport.I(strI_);
        analysisEventReport.Z(strN);
        com.huawei.openalliance.ad.ipc.g.V(this.f20547f).Code(ez.f15641aa, aa.V(analysisEventReport), null, null);
    }

    private Integer Code(Integer num, int i10) {
        ex.V("PPSLinkedView", "initial mode: %s", num);
        if (i10 == 0) {
            return null;
        }
        int iW = num == null ? this.f20548g.w() : num.intValue();
        if (iW == 0) {
            return Integer.valueOf(iW);
        }
        Map<String, String> mapCode = aa.Code(ec.Code(getContext()).ah());
        if (mapCode != null) {
            if ((2 == iW || 3 == iW) && Code(ax.I(mapCode.get("twist")))) {
                iW = 4;
            }
            if ((1 == iW || 4 == iW) && Code(ax.I(mapCode.get("swipe")))) {
                return 0;
            }
        }
        if (1 != getResources().getConfiguration().orientation || 2 != i10) {
            return 0;
        }
        if (!V(iW)) {
            return Integer.valueOf(iW);
        }
        ex.V("PPSLinkedView", "can't use twist, enable : %s", Boolean.valueOf(this.f20548g.f()));
        return 0;
    }

    private String Code(InteractCfg interactCfg) {
        if (interactCfg != null) {
            return interactCfg.S();
        }
        return null;
    }

    private String Code(InteractCfg interactCfg, String str) {
        if (TextUtils.isEmpty(str)) {
            return (interactCfg == null || interactCfg.a() == null) ? this.f20548g.z() : interactCfg.a();
        }
        return str;
    }

    private void Code(int i10) {
        int i11;
        if (i10 == 1) {
            i11 = 12;
        } else if (i10 != 2) {
            return;
        } else {
            i11 = 13;
        }
        Code(Integer.valueOf(i11), true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Code(int i10, boolean z10) {
        u uVar = this.f20555o;
        if (uVar != null) {
            uVar.Code(z10 ? 0 : i10);
        }
        if (this.W) {
            this.W = false;
            iu iuVar = this.f20556p;
            long j = this.f20529ab;
            long jCurrentTimeMillis = System.currentTimeMillis();
            long j10 = this.f20531ad;
            long j11 = i10;
            if (z10) {
                iuVar.Code(j, jCurrentTimeMillis, j10, j11);
                this.f20544c.a();
            } else {
                iuVar.V(j, jCurrentTimeMillis, j10, j11);
                this.f20544c.e();
            }
        }
        setPlaying(false);
    }

    private void Code(AdContentData adContentData) {
        if (adContentData.az() == null) {
            this.f20538bc = ec.Code(getContext()).A();
            this.f20540be = ec.Code(getContext()).H();
            this.f20539bd = ec.Code(getContext()).G();
        } else {
            InteractCfg interactCfgAz = adContentData.az();
            this.f20538bc = (interactCfgAz.V() == null || interactCfgAz.V().intValue() <= 0) ? ec.Code(getContext()).A() : interactCfgAz.V().intValue();
            this.f20540be = (interactCfgAz.I() == null || interactCfgAz.I().intValue() <= 0) ? ec.Code(getContext()).H() : interactCfgAz.I().intValue();
            this.f20539bd = (interactCfgAz.Z() == null || interactCfgAz.Z().intValue() <= 0) ? ec.Code(getContext()).G() : interactCfgAz.Z().intValue();
            this.f20542bg = interactCfgAz.C().intValue();
        }
    }

    private void Code(AdContentData adContentData, int i10) {
        y();
        this.aQ.setVisibility(4);
        this.aQ.setDesc(V(adContentData));
        this.aQ.Code(false, i10);
        if (i10 != 0) {
            this.aQ.setVisibility(0);
        }
        this.f20561v.setOnTouchListener(this.br);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Code(AdContentData adContentData, int[] iArr, int[] iArr2) {
        if (w.Code(iArr, 2) && w.Code(iArr2, 2) && adContentData != null) {
            if (ex.Code()) {
                ex.Code("PPSLinkedView", "addComplianceDialog, loc: %s, %s", Integer.valueOf(iArr[0]), Integer.valueOf(iArr[1]));
                ex.Code("PPSLinkedView", "addComplianceDialog, size: %s, %s", Integer.valueOf(iArr2[0]), Integer.valueOf(iArr2[1]));
            }
            RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-1, -1);
            PPSAdvertiserInfoDialog pPSAdvertiserInfoDialog = new PPSAdvertiserInfoDialog(getContext(), iArr, iArr2);
            this.f20546e = pPSAdvertiserInfoDialog;
            this.f20561v.addView(pPSAdvertiserInfoDialog, layoutParams);
            this.f20546e.setScreenWidth(this.f20561v.getMeasuredWidth());
            this.f20546e.setScreenHeight(this.f20561v.getMeasuredHeight());
            this.f20546e.setAdContent(adContentData);
        }
    }

    private void Code(l lVar) {
        AdContentData adContentDataAD;
        Integer numZ;
        if (this.aQ == null || lVar == null || (adContentDataAD = lVar.aD()) == null) {
            return;
        }
        int iC = jf.C(adContentDataAD.u());
        int iS = jf.S(adContentDataAD.u());
        ex.V("PPSLinkedView", "set splashpro mode:" + iC);
        if (iC == 0 || (numZ = Z(adContentDataAD)) == null) {
            this.aQ.setVisibility(8);
        } else if (numZ.intValue() == 0) {
            Code(adContentDataAD, iS);
        } else {
            Code(adContentDataAD);
            Code(false, numZ.intValue(), adContentDataAD);
        }
        this.aQ.setMode(iC);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Code(Long l10, Integer num, Integer num2, boolean z10) {
        ex.Code("PPSLinkedView", "reportAdShowEvent. ");
        l lVar = this.f20552l;
        if (lVar == null) {
            return;
        }
        boolean zCode = com.huawei.openalliance.ad.utils.c.Code(lVar.b_(), num2);
        if (!this.f20552l.av() || (zCode && !this.f20552l.U())) {
            if (!this.f20548g.k()) {
                this.f20552l.C(true);
                this.f20556p.Code((Long) null, (Integer) null, num2, z10);
            } else if (z10 || l10.longValue() >= this.f20552l.s()) {
                this.f20552l.C(true);
                ex.Code("PPSLinkedView", "report imp. ");
                this.f20556p.Code(l10, num, num2, z10);
            }
            if (zCode) {
                this.f20552l.Z(true);
            }
            this.f20544c.D();
        }
    }

    private void Code(boolean z10) {
        ex.V("PPSLinkedView", "moveLinkedView");
        if (p() && !this.at) {
            s();
            g gVar = this.f20557q;
            if (gVar != null) {
                gVar.Code(this.aH);
            }
            if (z10) {
                t();
            }
            this.at = true;
        }
    }

    private void Code(boolean z10, int i10, AdContentData adContentData) {
        PPSSplashSwipeClickView pPSSplashSwipeClickView;
        this.f20561v.setOnClickListener(null);
        InteractCfg interactCfgAz = adContentData.az();
        String strCode = com.huawei.openalliance.ad.utils.c.Code(getContext(), adContentData, i10);
        if (1 == i10) {
            PPSSplashSwipeView pPSSplashSwipeView = this.aR;
            if (pPSSplashSwipeView == null) {
                return;
            }
            pPSSplashSwipeView.setVisibility(4);
            this.aR.Code(Code(interactCfgAz), Code(interactCfgAz, strCode));
            this.aR.setShowLogo(z10);
            this.aR.setVisibility(0);
            this.f20561v.setOnTouchListener(this.bo);
            return;
        }
        if (2 == i10) {
            PPSSplashTwistView pPSSplashTwistView = this.aS;
            if (pPSSplashTwistView == null) {
                return;
            }
            pPSSplashTwistView.setVisibility(4);
            this.aS.Code(V(interactCfgAz), V(interactCfgAz, strCode));
            this.aS.setShowLogo(z10);
            this.aS.setVisibility(0);
            this.f20561v.setOnTouchListener(bp);
            z();
            return;
        }
        if (3 != i10) {
            if (4 != i10 || (pPSSplashSwipeClickView = this.f20543bh) == null) {
                return;
            }
            pPSSplashSwipeClickView.setVisibility(4);
            this.f20543bh.Code(I(interactCfgAz), Code(interactCfgAz, strCode));
            this.f20543bh.setShowLogo(z10);
            this.f20543bh.setVisibility(0);
            this.f20561v.setOnTouchListener(this.bo);
            this.f20543bh.getClickAreaView().setOnTouchListener(this.bq);
            return;
        }
        PPSSplashTwistClickView pPSSplashTwistClickView = this.bi;
        if (pPSSplashTwistClickView == null) {
            return;
        }
        pPSSplashTwistClickView.setVisibility(4);
        this.bi.Code(Z(interactCfgAz), V(interactCfgAz, strCode));
        this.bi.setShowLogo(z10);
        this.bi.setVisibility(0);
        this.f20561v.setOnTouchListener(bp);
        this.bi.getClickAreaView().setOnTouchListener(this.bq);
        z();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean Code(MaterialClickInfo materialClickInfo) {
        PPSSplashProView pPSSplashProView = this.aQ;
        if (pPSSplashProView != null && materialClickInfo != null) {
            int mode = pPSSplashProView.getMode();
            if (ex.Code()) {
                ex.Code("PPSLinkedView", "splashpro mode:" + mode);
            }
            if (1 != mode && mode != 0) {
                Rect rect = new Rect();
                this.aQ.getHitRect(rect);
                boolean zContains = rect.contains(materialClickInfo.Code().intValue(), materialClickInfo.V().intValue());
                ex.V("PPSLinkedView", "check result:" + zContains);
                return zContains;
            }
        }
        return true;
    }

    private boolean Code(Long l10) {
        if (l10 == null) {
            return false;
        }
        long jAg = ec.Code(getContext()).ag();
        if (jAg == -1) {
            return true;
        }
        return System.currentTimeMillis() < l10.longValue() + (jAg * 86400000);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void E() {
        if (this.an != 1 || this.at) {
            return;
        }
        this.at = true;
        v();
        this.an = 0;
        TextureGlVideoView textureGlVideoView = this.f20564y;
        if (textureGlVideoView != null) {
            textureGlVideoView.L();
            this.f20564y.destroyView();
        }
        setPlaying(false);
        s();
        com.huawei.openalliance.ad.views.d dVar = this.f20562w;
        if (dVar != null) {
            dVar.D();
        }
        this.E = null;
        this.O = null;
        this.T = null;
        M();
        PPSSplashProView pPSSplashProView = this.aQ;
        if (pPSSplashProView != null) {
            pPSSplashProView.Code();
        }
        if (this.au || !this.W) {
            return;
        }
        ex.Code("PPSLinkedView", "report imp and phyImp on splash. ");
        this.f20556p.Code(System.currentTimeMillis() - this.f20529ab, 100);
        Code((Integer) 8, false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void G() {
        ex.V("PPSLinkedView", "reportDisplayError, adMediator: %s, linkedAdListener: %s", ax.V(this.f20553m), ax.V(this.av));
        boolean z10 = this.aN;
        if (!z10 && this.f20553m != null) {
            ex.V("PPSLinkedView", "report display error. ");
            this.aN = true;
            this.f20553m.I(-3);
            this.f20553m.m();
            return;
        }
        if (z10) {
            return;
        }
        ex.V("PPSLinkedView", "report fail to display. ");
        this.aN = true;
        Z(-3);
    }

    private void H() {
        l lVar = this.f20552l;
        if (lVar != null) {
            lVar.F(false);
        }
        this.f20552l = null;
        this.E = null;
        this.O = null;
        this.T = null;
        LinkedSurfaceView linkedSurfaceView = this.f20563x;
        if (linkedSurfaceView != null) {
            linkedSurfaceView.Z();
        }
        TextureGlVideoView textureGlVideoView = this.f20564y;
        if (textureGlVideoView != null) {
            textureGlVideoView.destroyView();
        }
        com.huawei.openalliance.ad.views.d dVar = this.f20562w;
        if (dVar != null) {
            dVar.D();
        }
        setPlaying(false);
        M();
        bd.Code(this.aP);
        this.f20544c.I();
        com.huawei.openalliance.ad.inter.d.Code(this.f20547f).Code(false);
    }

    private int I(AdContentData adContentData) {
        return (adContentData.az() == null || adContentData.az().Code() == null) ? this.f20548g.w() : adContentData.az().Code().intValue();
    }

    private String I(InteractCfg interactCfg) {
        if (interactCfg != null) {
            return interactCfg.D();
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void I(int i10) {
        er.Code(getContext()).Code(new b(this));
        Code(this.an);
        if (this.f20556p.Code(i10, this.f20545d)) {
            v();
            if (18 == i10) {
                Context context = this.f20541bf.get();
                if (context instanceof Activity) {
                    ((Activity) context).overridePendingTransition(R.anim.hiad_open, R.anim.hiad_close);
                }
            }
        }
        this.f20545d = null;
        this.f20544c.Code(hw.CLICK);
        int i11 = this.an;
        if (i11 == 1) {
            this.aH = 3;
            e eVar = this.f20558r;
            if (eVar != null) {
                eVar.Code(1);
                return;
            }
            return;
        }
        if (i11 == 2) {
            this.aH = 4;
            e eVar2 = this.f20558r;
            if (eVar2 != null) {
                eVar2.Code(2);
            }
        }
    }

    private void M() {
        List<View> list = this.A;
        if (list == null || list.isEmpty()) {
            return;
        }
        for (View view : this.A) {
            if (view != null) {
                view.setOnClickListener(null);
            }
        }
        setOnClickListener(null);
    }

    private void N() {
        if (this.M && this.K == null) {
            ImageView imageView = new ImageView(getContext());
            this.K = imageView;
            imageView.setImageResource(R.drawable.hiad_selector_ic_sound_check);
            bb.Code(this.K);
            Resources resources = getContext().getResources();
            int dimensionPixelSize = resources.getDimensionPixelSize(R.dimen.hiad_8_dp);
            this.K.setPadding(0, dimensionPixelSize, resources.getDimensionPixelSize(R.dimen.hiad_page_margin_side), dimensionPixelSize);
            RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-2, -2);
            layoutParams.addRule(12);
            layoutParams.addRule(21);
            int i10 = R.dimen.haid_splash_sound_margin_right;
            layoutParams.rightMargin = resources.getDimensionPixelSize(i10);
            int dimensionPixelOffset = resources.getDimensionPixelOffset(R.dimen.haid_splash_sound_margin_bottom);
            layoutParams.bottomMargin = dimensionPixelOffset;
            layoutParams.bottomMargin = bb.I(getContext()) + dimensionPixelOffset;
            layoutParams.setMarginEnd(resources.getDimensionPixelSize(i10));
            this.f20561v.addView(this.K, layoutParams);
            this.K.bringToFront();
            this.K.setSelected(false);
            this.K.setOnClickListener(this.bv);
        }
    }

    private boolean O() {
        return this.aF;
    }

    private void P() {
        if (this.J != null) {
            ex.Code("PPSLinkedView", "%d delay, skip btn show", Integer.valueOf(this.aO));
            if (this.aO > 0) {
                bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.PPSLinkedView.14
                    @Override // java.lang.Runnable
                    public void run() {
                        if (PPSLinkedView.this.J != null) {
                            ex.Code("PPSLinkedView", "skip btn show");
                            PPSLinkedView.this.J.setVisibility(0);
                        }
                    }
                }, this.aP, this.aO);
            } else {
                ex.Code("PPSLinkedView", "skip btn show");
                this.J.setVisibility(0);
            }
        }
    }

    private String V(InteractCfg interactCfg) {
        if (interactCfg != null) {
            return interactCfg.F();
        }
        return null;
    }

    private String V(InteractCfg interactCfg, String str) {
        if (TextUtils.isEmpty(str)) {
            return (interactCfg == null || interactCfg.a() == null) ? this.f20548g.E() : interactCfg.a();
        }
        return str;
    }

    private String V(AdContentData adContentData) {
        String strCode = com.huawei.openalliance.ad.utils.c.Code(getContext(), adContentData, 0);
        if (TextUtils.isEmpty(strCode)) {
            return !TextUtils.isEmpty(this.f20548g.x()) ? this.f20548g.x() : adContentData.au();
        }
        return strCode;
    }

    private void V(Context context) {
        Context applicationContext = context.getApplicationContext();
        this.f20547f = applicationContext;
        this.f20548g = ec.Code(applicationContext);
        this.f20556p = new ii(this.f20547f, this);
        this.G = (WindowManager) context.getSystemService("window");
        this.aL = cl.Code(this.f20547f).V();
    }

    private void V(l lVar) {
        ex.V("PPSLinkedView", "LinkedSplashAd:%s, isChinaRom:%s", lVar, Boolean.valueOf(this.aL));
        if (lVar != null) {
            Integer numZ = Z(lVar.aD());
            InteractCfg interactCfgAz = lVar.aD().az();
            Integer numB = interactCfgAz == null ? null : interactCfgAz.B();
            if (this.aL) {
                this.f20550i.setAdMediator(this.f20553m);
                this.f20550i.Code(this, numZ, numB, w.Code(true, lVar.X(), lVar.W()));
                this.f20550i.setVisibility(0);
                this.f20550i.Code(lVar.aD(), false, this.f20535ah, 1, false);
                return;
            }
            this.f20549h.setPpsLinkedView(this);
            this.f20549h.Code(numZ, numB);
            this.f20549h.setVisibility(0);
            this.f20549h.Code(lVar.aD(), false, this.f20535ah, 1, false);
            if (ad.Code(lVar.aG())) {
                return;
            }
            this.f20549h.setChoiceViewOnClickListener(new a(this, lVar.aD()));
        }
    }

    private void V(List<View> list) {
        if (list == null || list.isEmpty()) {
            return;
        }
        for (View view : list) {
            if (view != null) {
                view.setOnClickListener(this.bn);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void V(boolean z10) {
        com.huawei.openalliance.ad.media.b bVar;
        u uVar;
        String str;
        ex.V("PPSLinkedView", "switchSound enableSound: " + z10);
        if (this.f20563x == null || (bVar = this.H) == null) {
            return;
        }
        if (z10) {
            bVar.L();
            this.K.setSelected(true);
            uVar = this.f20555o;
            if (uVar != null) {
                str = "y";
                uVar.Code(str);
            }
        } else {
            bVar.D();
            this.K.setSelected(false);
            uVar = this.f20555o;
            if (uVar != null) {
                str = "n";
                uVar.Code(str);
            }
        }
        this.f20556p.V(!z10);
    }

    private boolean V(int i10) {
        if (2 != i10 && 3 != i10) {
            return false;
        }
        if (this.f20548g.f()) {
            return !com.huawei.openalliance.ad.utils.m.Z(getContext().getApplicationContext());
        }
        return true;
    }

    private Integer Z(AdContentData adContentData) {
        return Code(Integer.valueOf(I(adContentData)), jf.C(adContentData.u()));
    }

    private String Z(InteractCfg interactCfg) {
        if (interactCfg != null) {
            return interactCfg.L();
        }
        return null;
    }

    private void Z(int i10) {
        m mVar = this.av;
        if (mVar != null) {
            mVar.Code(i10);
        }
        B(i10);
    }

    public static /* synthetic */ int ae(PPSLinkedView pPSLinkedView) {
        int i10 = pPSLinkedView.f20537bb;
        pPSLinkedView.f20537bb = i10 + 1;
        return i10;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void i() {
        ex.V("PPSLinkedView", "reportAdShowStartEvent");
        this.f20533af = false;
        String strValueOf = String.valueOf(this.f20528aa);
        l lVar = this.f20552l;
        if (lVar == null) {
            ex.I("PPSLinkedView", "linkedSplashAd is null! please register first");
            return;
        }
        lVar.m(strValueOf);
        this.f20552l.Code(this.f20528aa);
        this.f20552l.C(false);
        this.f20552l.Z(false);
        this.f20552l.F(true);
        if (!this.f20552l.aq()) {
            this.f20552l.B(true);
        }
        this.f20556p.Code(strValueOf);
        this.f20556p.Code(this.f20528aa);
        ex.Code("PPSLinkedView", "report showStart. ");
        this.f20556p.C();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void m() {
        float f10;
        float f11;
        float f12;
        float f13;
        float f14;
        ex.V("PPSLinkedView", "calculateScaleAndTrans");
        n();
        if (this.aj <= 0.0f || this.ak <= 0.0f) {
            ex.I("PPSLinkedView", "calculateScaleAndTrans, get screen size failed. ");
            G();
            D();
            return;
        }
        boolean zF = bb.F(this.f20547f);
        ex.V("PPSLinkedView", "calculateScaleAndTrans, MultiWindow:%s, screenHeight:%s,  screenWidth:%s", Boolean.valueOf(zF), Float.valueOf(this.aj), Float.valueOf(this.ak));
        this.f20565z.getLocationOnScreen(this.as);
        this.al = this.f20565z.getHeight();
        this.am = this.f20565z.getWidth();
        ex.V("PPSLinkedView", "calculateScaleAndTrans, destViewHeight:%s, destViewWidth:%s, locationX:%s, locationY:%s", Integer.valueOf(this.al), Integer.valueOf(this.am), Integer.valueOf(this.as[0]), Integer.valueOf(this.as[1]));
        Point point = new Point();
        this.G.getDefaultDisplay().getRealSize(point);
        ex.Code("PPSLinkedView", "calculateScaleAndTrans, screenHeight:%s, point.y:%s", Float.valueOf(this.aj), Integer.valueOf(point.y));
        if (this.f20535ah <= 0 && cl.Code(this.f20547f).Code(this.f20547f)) {
            this.f20535ah = Math.max(this.f20535ah, cl.Code(this.f20547f).Code(this));
        }
        if ((point.y - this.f20535ah) - this.aj > bb.C(this.f20547f)) {
            this.ai = bb.S(getContext());
        } else {
            this.ai = 0;
        }
        ex.V("PPSLinkedView", "calculateScaleAndTrans, NotchEnable: %s, scrennHeight:%s, screenWidth:%s, navigationBarHeight:%s, notchHeight:%s", Boolean.valueOf(cl.Code(this.f20547f).Code(this.f20547f)), Float.valueOf(this.aj), Float.valueOf(this.ak), Integer.valueOf(this.ai), Integer.valueOf(this.f20535ah));
        if (cl.Code(this.f20547f).Code(this.f20547f)) {
            if (zF) {
                int i10 = this.al;
                f13 = this.aj;
                int i11 = this.f20535ah;
                this.ap = (i10 * 1.0f) / (i11 + f13);
                f12 = ((i10 * 1.0f) / 2.0f) + this.as[1];
                f14 = i11;
            } else {
                int i12 = this.al;
                float f15 = this.aj;
                int i13 = this.f20535ah;
                int i14 = this.ai;
                this.ap = (i12 * 1.0f) / ((i13 + f15) + i14);
                f12 = ((i12 * 1.0f) / 2.0f) + this.as[1];
                f13 = f15 + i13;
                f14 = i14;
            }
            f11 = f12 - (((f13 + f14) * 1.0f) / 2.0f);
        } else {
            if (zF) {
                int i15 = this.al;
                float f16 = this.aj;
                this.ap = (i15 * 1.0f) / f16;
                f10 = (((i15 * 1.0f) / 2.0f) + this.as[1]) - ((f16 * 1.0f) / 2.0f);
            } else {
                int i16 = this.al;
                int i17 = this.ai;
                float f17 = this.aj;
                this.ap = (i16 * 1.0f) / (i17 + f17);
                f10 = (((i16 * 1.0f) / 2.0f) + this.as[1]) - (((f17 + i17) * 1.0f) / 2.0f);
            }
            f11 = f10 - this.f20535ah;
        }
        this.aq = f11;
        this.ar = ((this.am * 1.0f) / this.ak) * 1.0f;
    }

    private void n() {
        DisplayMetrics displayMetrics = this.f20547f.getResources().getDisplayMetrics();
        this.aj = displayMetrics.heightPixels;
        this.ak = displayMetrics.widthPixels;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void o() {
        ex.V("PPSLinkedView", "switchViewOnAnimationEnd. ");
        Code(this.aK);
        if (ex.Code()) {
            ex.Code("PPSLinkedView", "isMoved: %s, linkedAdListener on switch: %s ", Boolean.valueOf(this.at), this.av);
        }
        if (this.av == null) {
            ex.I("PPSLinkedView", "linkedAdListener is null. ");
        } else {
            ex.Code("PPSLinkedView", "splash show end. ");
            this.av.V();
        }
    }

    private boolean p() {
        boolean zQ = q();
        boolean zR = r();
        if (!zQ && !zR) {
            return true;
        }
        ex.I("PPSLinkedView", "checkDestView, destView change null, linkedAdListener: %s, isMoved:%s. ", ax.V(this.av), Boolean.valueOf(this.at));
        ex.V("PPSLinkedView", "isDestViewNull:%s, isDestViewNotAvalible:%s", Boolean.valueOf(zQ), Boolean.valueOf(zR));
        if (!this.aN) {
            this.aN = true;
            Z(-5);
            m mVar = this.av;
            if (mVar != null) {
                mVar.V();
            }
        }
        if (!this.at) {
            this.at = true;
            this.an = 0;
            TextureGlVideoView textureGlVideoView = this.f20564y;
            if (textureGlVideoView != null) {
                textureGlVideoView.L();
                this.f20564y.destroyView();
            }
            setPlaying(false);
            s();
            M();
            g gVar = this.f20557q;
            if (gVar != null) {
                gVar.Code(this.aH);
            }
        }
        return false;
    }

    private boolean q() {
        PPSDestView pPSDestView = this.f20565z;
        return pPSDestView == null || pPSDestView.getHeight() == 0 || this.f20565z.getWidth() == 0;
    }

    private boolean r() {
        TextureGlVideoView textureGlVideoView = this.f20564y;
        return textureGlVideoView == null || !textureGlVideoView.h();
    }

    private void s() {
        ex.V("PPSLinkedView", "removeSplashView");
        SplashLinkedVideoView splashLinkedVideoView = this.f20561v;
        if (splashLinkedVideoView != null) {
            splashLinkedVideoView.setVisibility(8);
            this.f20561v.V();
        }
        LinkedSurfaceView linkedSurfaceView = this.f20563x;
        if (linkedSurfaceView != null) {
            linkedSurfaceView.Z();
            com.huawei.openalliance.ad.views.d dVar = this.f20562w;
            if (dVar != null) {
                dVar.V(this.f20563x);
            }
            this.f20563x = null;
        }
        bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.PPSLinkedView.17
            @Override // java.lang.Runnable
            public void run() {
                if (PPSLinkedView.this.f20561v != null) {
                    if (PPSLinkedView.this.f20561v.isAttachedToWindow()) {
                        PPSLinkedView.this.G.removeView(PPSLinkedView.this.f20561v);
                    }
                    PPSLinkedView.this.f20561v.I();
                    PPSLinkedView.this.f20561v = null;
                }
            }
        }, 20L);
        PPSSplashProView pPSSplashProView = this.aQ;
        if (pPSSplashProView != null) {
            pPSSplashProView.Code();
        }
        PPSSplashSwipeView pPSSplashSwipeView = this.aR;
        if (pPSSplashSwipeView != null) {
            pPSSplashSwipeView.V();
        }
        jn jnVar = this.aT;
        if (jnVar != null) {
            jnVar.V();
        }
        jm jmVar = this.aU;
        if (jmVar != null) {
            jmVar.V();
        }
    }

    private void setDestViewClickable(PPSDestView pPSDestView) {
        ArrayList arrayList = new ArrayList();
        arrayList.add(pPSDestView);
        V(arrayList);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setPlaying(boolean z10) {
        this.aF = z10;
    }

    private void setSkipBtnDelayTime(AdContentData adContentData) {
        if (adContentData == null || adContentData.aq() <= 0) {
            return;
        }
        this.aO = adContentData.aq();
    }

    private void setSplashViewClickable(SplashLinkedVideoView splashLinkedVideoView) {
        ArrayList arrayList = new ArrayList();
        arrayList.add(splashLinkedVideoView);
        V(arrayList);
    }

    private void t() {
        ex.V("PPSLinkedView", "addMonitor");
        fv fvVar = new fv(this, this);
        this.f20551k = fvVar;
        fvVar.D();
        l lVar = this.f20552l;
        if (lVar != null) {
            this.f20551k.V(lVar.s(), this.f20552l.t());
        }
        this.f20551k.Code(this.f20552l);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void u() {
        ex.V("PPSLinkedView", "startScaleDown. ");
        v();
        if (!p()) {
            if (this.au || this.f20530ac == -1) {
                return;
            }
            this.f20556p.Code(System.currentTimeMillis() - this.f20530ac, 100);
            this.f20530ac = -1L;
            return;
        }
        this.aD = true;
        m();
        this.f20561v.setClickable(false);
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        this.aE = valueAnimatorOfFloat;
        valueAnimatorOfFloat.setInterpolator(new ed(0.4f, 0.0f, 0.2f, 1.0f));
        this.aE.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.huawei.openalliance.ad.views.PPSLinkedView.18
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public void onAnimationUpdate(ValueAnimator valueAnimator) {
                try {
                    float fD = r.d(PPSLinkedView.this.ap, 1.0f, valueAnimator.getAnimatedFraction(), 1.0f);
                    float fD2 = r.d(PPSLinkedView.this.ar, 1.0f, valueAnimator.getAnimatedFraction(), 1.0f);
                    PPSLinkedView.this.f20563x.Code(fD, valueAnimator.getAnimatedFraction() * PPSLinkedView.this.aq, fD2, (int) (PPSLinkedView.this.ak * fD2), (int) (PPSLinkedView.this.aj * fD));
                } catch (Throwable th2) {
                    ex.V("PPSLinkedView", "scaleAndTransAnimation err: %s", th2.getClass().getSimpleName());
                }
            }
        });
        this.aE.addListener(new Animator.AnimatorListener() { // from class: com.huawei.openalliance.ad.views.PPSLinkedView.19
            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationCancel(Animator animator) {
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                LinkedSurfaceView linkedSurfaceView;
                float fFloatValue;
                float f10;
                int i10;
                PPSLinkedView pPSLinkedView;
                ex.V("PPSLinkedView", "onAnimationEnd");
                try {
                    if (PPSLinkedView.this.al > 0 && PPSLinkedView.this.f20555o != null) {
                        if (PPSLinkedView.this.f20555o.g().floatValue() < 1.0f) {
                            linkedSurfaceView = PPSLinkedView.this.f20563x;
                            fFloatValue = (PPSLinkedView.this.am * 1.0f) / (PPSLinkedView.this.al * 1.0f);
                            f10 = (PPSLinkedView.this.am * 1.0f) / (PPSLinkedView.this.al * 1.0f);
                            i10 = PPSLinkedView.this.am;
                            pPSLinkedView = PPSLinkedView.this;
                        } else {
                            linkedSurfaceView = PPSLinkedView.this.f20563x;
                            fFloatValue = PPSLinkedView.this.f20555o.g().floatValue();
                            f10 = (PPSLinkedView.this.am * 1.0f) / (PPSLinkedView.this.al * 1.0f);
                            i10 = PPSLinkedView.this.am;
                            pPSLinkedView = PPSLinkedView.this;
                        }
                        linkedSurfaceView.Code(fFloatValue, f10, i10, pPSLinkedView.al);
                    }
                    PPSLinkedView.this.o();
                    PPSLinkedView.this.an = 2;
                } catch (Throwable th2) {
                    ex.V("PPSLinkedView", "onAnimationEnd err: %s", th2.getClass().getSimpleName());
                }
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationRepeat(Animator animator) {
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationStart(Animator animator) {
                ex.V("PPSLinkedView", "onAnimationStart");
                if (PPSLinkedView.this.f20546e != null) {
                    PPSLinkedView.this.f20546e.setVisibility(8);
                }
                if (PPSLinkedView.this.K != null) {
                    PPSLinkedView.this.K.setVisibility(8);
                }
                if (PPSLinkedView.this.J != null) {
                    PPSLinkedView.this.J.setVisibility(8);
                }
                if (PPSLinkedView.this.f20550i != null) {
                    PPSLinkedView.this.f20550i.Code();
                    PPSLinkedView.this.f20550i.setVisibility(8);
                }
                if (PPSLinkedView.this.f20549h != null) {
                    PPSLinkedView.this.f20549h.setVisibility(8);
                }
                if (PPSLinkedView.this.R != null) {
                    PPSLinkedView.this.R.setVisibility(8);
                }
                if (PPSLinkedView.this.aQ != null) {
                    PPSLinkedView.this.aQ.setVisibility(8);
                    PPSLinkedView.this.aQ.Code();
                }
                if (PPSLinkedView.this.aR != null) {
                    PPSLinkedView.this.aR.setVisibility(8);
                    PPSLinkedView.this.aR.V();
                }
                if (PPSLinkedView.this.aS != null) {
                    PPSLinkedView.this.aS.setVisibility(8);
                }
                if (PPSLinkedView.this.bi != null) {
                    PPSLinkedView.this.bi.setVisibility(8);
                }
                if (PPSLinkedView.this.f20543bh != null) {
                    PPSLinkedView.this.f20543bh.setVisibility(8);
                }
                if (PPSLinkedView.this.f20561v != null) {
                    PPSLinkedView.this.f20561v.setOnTouchListener(null);
                }
                if (PPSLinkedView.this.aT != null) {
                    PPSLinkedView.this.aT.V();
                }
                if (PPSLinkedView.this.aU != null) {
                    PPSLinkedView.this.aU.V();
                }
            }
        });
        this.aE.setDuration(1000L).start();
    }

    private void v() {
        h hVar = this.N;
        if (hVar != null) {
            hVar.cancel();
            this.N = null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void w() {
        long jCurrentTimeMillis = System.currentTimeMillis();
        this.f20528aa = jCurrentTimeMillis;
        fs fsVar = this.f20553m;
        if (fsVar != null) {
            fsVar.Code(jCurrentTimeMillis);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void x() {
        if (!this.f20532ae) {
            this.f20532ae = true;
            l lVar = this.f20552l;
            if (lVar != null && lVar.I()) {
                com.huawei.openalliance.ad.ipc.d.Code(getContext()).Code(fc.f15690l, null, null, null);
            }
            this.f20530ac = System.currentTimeMillis();
            if (!this.f20548g.k()) {
                Code((Long) null, (Integer) null, (Integer) 8, false);
                this.au = true;
            }
            if (this.an == 1) {
                P();
                N();
                V(this.f20552l);
                A();
                Code(this.f20552l);
            }
        }
        View view = this.O;
        if (view != null) {
            view.setVisibility(8);
            this.O = null;
        }
        if (this.E != null) {
            ex.Code("PPSLinkedView", "PPSSplashView is not null. ");
            this.E.setVisibility(8);
            this.E = null;
        }
        View view2 = this.T;
        if (view2 != null) {
            view2.setVisibility(8);
            this.T = null;
        }
    }

    private void y() {
        int iY = this.f20548g.y();
        if (iY > 0) {
            RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams) this.aQ.getLayoutParams();
            int iV = w.V(getContext(), iY);
            this.aQ.setPadding(iV, iV, iV, iV);
            if (layoutParams.isMarginRelative()) {
                layoutParams.setMarginStart(layoutParams.leftMargin - iV);
                layoutParams.setMarginEnd(layoutParams.rightMargin - iV);
            } else {
                layoutParams.setMargins(layoutParams.leftMargin - iV, layoutParams.topMargin, layoutParams.rightMargin - iV, layoutParams.bottomMargin);
            }
            this.aQ.setLayoutParams(layoutParams);
        }
    }

    private void z() {
        jn jnVar = new jn(getContext());
        this.aT = jnVar;
        jnVar.Code(new d());
        this.aT.Code();
        jm jmVar = new jm(getContext());
        this.aU = jmVar;
        jmVar.Code(new c());
        this.aU.Code();
    }

    @Override // com.huawei.hms.ads.fv.a
    public void B() {
        ex.V("PPSLinkedView", "onViewShownBetweenFullAndPartial: ");
        if (this.f20564y == null || this.H == null) {
            return;
        }
        ex.V("PPSLinkedView", "onViewShownBetweenFullAndPartial, start mute");
        this.H.D();
        this.H.e();
        u uVar = this.f20555o;
        if (uVar != null) {
            uVar.Code("n");
        }
    }

    @Override // com.huawei.hms.ads.fv.a
    public void Code() {
        ex.V("PPSLinkedView", "onViewShowStartRecord");
        l lVar = this.f20552l;
        if (lVar == null || !this.at) {
            return;
        }
        ex.Code("PPSLinkedView", "ad.getMinEffectiveShowTime: %s. ", Long.valueOf(lVar.s()));
        bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.PPSLinkedView.1
            @Override // java.lang.Runnable
            public void run() {
                PPSLinkedView pPSLinkedView;
                Long lValueOf;
                Integer numValueOf;
                int i10;
                l lVar2 = PPSLinkedView.this.f20552l;
                if (lVar2 != null) {
                    if (PPSLinkedView.this.an == 2) {
                        pPSLinkedView = PPSLinkedView.this;
                        lValueOf = Long.valueOf(lVar2.s());
                        numValueOf = Integer.valueOf(PPSLinkedView.this.f20551k.B());
                        i10 = 9;
                    } else {
                        pPSLinkedView = PPSLinkedView.this;
                        lValueOf = Long.valueOf(lVar2.s());
                        numValueOf = Integer.valueOf(PPSLinkedView.this.f20551k.B());
                        i10 = 8;
                    }
                    pPSLinkedView.Code(lValueOf, numValueOf, Integer.valueOf(i10), false);
                }
            }
        }, this.f20534ag, lVar.s());
    }

    @Override // com.huawei.hms.ads.fv.a
    public void Code(long j, int i10) {
        ex.V("PPSLinkedView", "onViewShowEndRecord");
        bd.Code(this.f20534ag);
        if (!this.f20551k.Code(j) || this.f20533af) {
            return;
        }
        this.f20533af = true;
        Code(Long.valueOf(j), Integer.valueOf(i10), Integer.valueOf(this.an == 2 ? 9 : 8), false);
    }

    public void Code(Integer num, boolean z10) {
        ex.Code("PPSLinkedView", "reportSplashAdShowEvent. ");
        Code(Long.valueOf(System.currentTimeMillis() - this.f20529ab), (Integer) 100, num, z10);
    }

    public void D() {
        ex.V("PPSLinkedView", "unregister. ");
        H();
    }

    @Override // com.huawei.hms.ads.fv.a
    public void I() {
        u uVar;
        ex.V("PPSLinkedView", "onViewFullShown: ");
        if (this.f20564y == null || (uVar = this.f20555o) == null || this.H == null) {
            return;
        }
        int iL = uVar.L();
        if (O()) {
            return;
        }
        ex.V("PPSLinkedView", "onViewFullShown, start play, duration: %s, playProgress: %s", this.aJ, Integer.valueOf(iL));
        this.H.I(iL);
        this.H.V();
        setPlaying(true);
        Integer num = this.aJ;
        if (num == null || Math.abs(num.intValue() - iL) >= 1000) {
            this.H.Code(iL, 3);
        } else {
            ex.V("PPSLinkedView", "onViewFullShown, seek to 0");
            this.H.Code(0L, 3);
        }
    }

    @Override // com.huawei.hms.ads.fv.a
    public void V() {
        l lVar;
        ex.V("PPSLinkedView", "onViewPhysicalShowStart");
        if (!this.at || (lVar = this.f20552l) == null || lVar.aB()) {
            return;
        }
        w();
        i();
    }

    @Override // com.huawei.hms.ads.fv.a
    public void V(long j, int i10) {
        ex.V("PPSLinkedView", "onViewPhysicalShowEnd: ");
        bd.Code(this.f20534ag);
        l lVar = this.f20552l;
        if (lVar != null) {
            lVar.F(false);
        }
        if (this.f20564y != null) {
            ex.V("PPSLinkedView", "onViewPhysicalShowEnd, start pause. ");
            this.H.Z();
            this.H.e();
            setPlaying(false);
        }
        ex.Code("PPSLinkedView", "onViewPhysicalShowEnd, noPhyImp: %s. ", Boolean.valueOf(this.au));
        if (this.au || i10 <= 0) {
            return;
        }
        ex.Code("PPSLinkedView", "report phyImp. ");
        if (this.f20530ac == -1) {
            this.f20556p.Code(j, i10);
        } else {
            this.f20556p.Code(System.currentTimeMillis() - this.f20530ac, i10);
            this.f20530ac = -1L;
        }
    }

    @Override // com.huawei.hms.ads.fv.a
    public void Z() {
        ex.V("PPSLinkedView", "onViewPartialHidden: ");
        if (this.f20564y == null || this.H == null) {
            return;
        }
        ex.V("PPSLinkedView", "onViewPartialHidden, start pause");
        this.H.D();
        u uVar = this.f20555o;
        if (uVar != null) {
            uVar.Code("n");
        }
        this.H.Z();
        this.H.e();
        setPlaying(false);
    }

    @Override // android.view.ViewGroup, android.view.View
    public boolean dispatchTouchEvent(MotionEvent motionEvent) {
        try {
            int iCode = jr.Code(motionEvent);
            if (iCode == 0) {
                this.f20545d = jr.Code(this, motionEvent);
            }
            if (1 == iCode) {
                jr.Code(this, motionEvent, null, this.f20545d);
            }
        } catch (Throwable th2) {
            ex.I("PPSLinkedView", "dispatchTouchEvent exception : %s", th2.getClass().getSimpleName());
        }
        return super.dispatchTouchEvent(motionEvent);
    }

    @Override // com.huawei.hms.ads.jx
    public String getSplashViewSlotPosition() {
        return bb.Code((gb) this.E);
    }

    public SplashLinkedVideoView h() {
        return this.f20561v;
    }

    @Override // android.view.View
    public WindowInsets onApplyWindowInsets(WindowInsets windowInsets) {
        int i10 = Build.VERSION.SDK_INT;
        ex.V("PPSLinkedView", "onApplyWindowInsets, sdk: %s", Integer.valueOf(i10));
        if (bb.V() && windowInsets != null) {
            DisplayCutout displayCutout = windowInsets.getDisplayCutout();
            if (displayCutout != null) {
                List<Rect> boundingRects = displayCutout.getBoundingRects();
                if (!ad.Code(boundingRects)) {
                    this.f20535ah = boundingRects.get(0).height();
                }
            } else {
                ex.V("PPSLinkedView", "DisplayCutout is null");
            }
        }
        if (this.f20535ah <= 0 && i10 >= 26 && cl.Code(this.f20547f).Code(getContext())) {
            this.f20535ah = Math.max(this.f20535ah, cl.Code(this.f20547f).Code(this));
        }
        ex.V("PPSLinkedView", "notchHeight:" + this.f20535ah);
        return super.onApplyWindowInsets(windowInsets);
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onAttachedToWindow() {
        super.onAttachedToWindow();
        ex.Code("PPSLinkedView", "onAttachedToWindow");
        fv fvVar = this.f20551k;
        if (fvVar != null) {
            fvVar.D();
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        ex.Code("PPSLinkedView", "onDetechedFromWindow");
        fv fvVar = this.f20551k;
        if (fvVar != null) {
            fvVar.L();
        }
        bd.Code(this.aP);
    }

    @Override // android.widget.RelativeLayout, android.view.View
    public void onMeasure(int i10, int i11) {
        super.onMeasure(i10, i11);
    }

    @Override // android.view.View
    public void onVisibilityChanged(View view, int i10) {
        super.onVisibilityChanged(view, i10);
        ex.Code("PPSLinkedView", "onVisibilityChanged:");
        fv fvVar = this.f20551k;
        if (fvVar != null) {
            fvVar.a();
        }
    }

    public void setLinkedAdActionListener(com.huawei.openalliance.ad.inter.listeners.a aVar) {
        ex.V("PPSLinkedView", "setLinkedAdActionListener. ");
        iu iuVar = this.f20556p;
        if (iuVar != null) {
            iuVar.Code(aVar);
        }
    }

    public void setMuteOnlyOnLostAudioFocus(boolean z10) {
        this.aI = z10;
    }

    public void setOnLinkedAdClickListener(e eVar) {
        this.f20558r = eVar;
    }

    public void setOnLinkedAdPreparedListener(f fVar) {
        this.f20559s = fVar;
    }

    public void setOnLinkedAdSwitchListener(g gVar) {
        this.f20557q = gVar;
    }
}
