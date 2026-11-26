package com.huawei.openalliance.ad.views;

import android.content.Context;
import android.content.Intent;
import android.media.AudioFocusRequest;
import android.media.AudioManager;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import com.huawei.hms.ads.ck;
import com.huawei.hms.ads.ec;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.fg;
import com.huawei.hms.ads.fh;
import com.huawei.hms.ads.fj;
import com.huawei.hms.ads.fl;
import com.huawei.hms.ads.fm;
import com.huawei.hms.ads.fn;
import com.huawei.hms.ads.ft;
import com.huawei.hms.ads.fu;
import com.huawei.hms.ads.go;
import com.huawei.hms.ads.ha;
import com.huawei.hms.ads.hk;
import com.huawei.hms.ads.hl;
import com.huawei.hms.ads.hw;
import com.huawei.hms.ads.hy;
import com.huawei.hms.ads.hz;
import com.huawei.hms.ads.ik;
import com.huawei.hms.ads.ix;
import com.huawei.hms.ads.je;
import com.huawei.hms.ads.jr;
import com.huawei.hms.ads.jz;
import com.huawei.hms.ads.ke;
import com.huawei.hms.ads.kf;
import com.huawei.hms.ads.km;
import com.huawei.openalliance.ad.activity.ComplianceActivity;
import com.huawei.openalliance.ad.constant.bn;
import com.huawei.openalliance.ad.constant.bx;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.inter.data.MaterialClickInfo;
import com.huawei.openalliance.ad.inter.data.o;
import com.huawei.openalliance.ad.inter.data.q;
import com.huawei.openalliance.ad.ppskit.constant.fv;
import com.huawei.openalliance.ad.utils.ad;
import com.huawei.openalliance.ad.utils.ax;
import com.huawei.openalliance.ad.utils.bd;
import com.huawei.openalliance.ad.utils.bf;
import com.huawei.openalliance.ad.utils.p;
import com.huawei.openalliance.ad.utils.w;
import com.unity3d.services.core.device.MimeTypes;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class PPSPlacementView extends AutoScaleSizeRelativeLayout implements fl, fn, ft, jz, km {
    private boolean A;
    protected ha Code;
    private fu D;
    private boolean E;
    private ix F;
    private boolean G;
    private boolean H;
    protected ha I;
    private MaterialClickInfo J;
    private List<View> K;
    private List<o> L;
    private boolean M;
    private long N;
    private fj O;
    private int P;
    private boolean Q;
    private AudioManager R;
    private boolean S;
    private Object T;
    private bn U;
    protected ha V;
    private fm W;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private o f20590a;

    /* JADX INFO: renamed from: aa, reason: collision with root package name */
    private Handler f20591aa;

    /* JADX INFO: renamed from: ab, reason: collision with root package name */
    private fn f20592ab;

    /* JADX INFO: renamed from: ac, reason: collision with root package name */
    private View.OnClickListener f20593ac;

    /* JADX INFO: renamed from: ad, reason: collision with root package name */
    private AudioManager.OnAudioFocusChangeListener f20594ad;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private o f20595b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private int f20596c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private a f20597d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private List<View> f20598e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private boolean f20599f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private boolean f20600g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private PlacementMediaView f20601h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private PlacementMediaView f20602i;
    private PlacementMediaView j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private fg f20603k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private fl f20604l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private fh f20605m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private kf f20606n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private ke f20607o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private int[] f20608p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private PlacementMediaView f20609q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private boolean f20610r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private boolean f20611s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private int f20612t;
    private int u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private boolean f20613v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private boolean f20614w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    private int f20615x;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    private ImageView f20616z;

    public interface a {
        void Code();
    }

    public static class b implements AudioManager.OnAudioFocusChangeListener {
        private WeakReference<PPSPlacementView> Code;

        public b(PPSPlacementView pPSPlacementView) {
            this.Code = new WeakReference<>(pPSPlacementView);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void Code(PPSPlacementView pPSPlacementView) {
            V(pPSPlacementView);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void I(PPSPlacementView pPSPlacementView) {
            ex.V("PPSPlacementView", "handleAudioFocusGain.");
            if (!pPSPlacementView.Q || pPSPlacementView.f20609q == null) {
                return;
            }
            pPSPlacementView.f20609q.B();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void V(PPSPlacementView pPSPlacementView) {
            ex.V("PPSPlacementView", "handleAudioFocusLossTransientCanDuck soundMuted: " + pPSPlacementView.f20610r);
            if (pPSPlacementView.f20610r || pPSPlacementView.f20609q == null) {
                return;
            }
            pPSPlacementView.f20609q.I();
            pPSPlacementView.Q = true;
        }

        @Override // android.media.AudioManager.OnAudioFocusChangeListener
        public void onAudioFocusChange(final int i10) {
            bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.PPSPlacementView.b.1
                @Override // java.lang.Runnable
                public void run() {
                    PPSPlacementView pPSPlacementView = (PPSPlacementView) b.this.Code.get();
                    if (pPSPlacementView == null) {
                        return;
                    }
                    ex.V("PPSPlacementView", "onAudioFocusChange %d previous: %d", Integer.valueOf(i10), Integer.valueOf(pPSPlacementView.P));
                    int i11 = i10;
                    if (i11 == -3) {
                        b.this.V(pPSPlacementView);
                    } else if (i11 == -2 || i11 == -1) {
                        b.this.Code(pPSPlacementView);
                    } else if (i11 == 1 || i11 == 2) {
                        b.this.I(pPSPlacementView);
                    }
                    pPSPlacementView.P = i10;
                }
            });
        }
    }

    public PPSPlacementView(Context context) {
        super(context);
        this.S = true;
        this.Code = new go();
        this.V = new go();
        this.I = new go();
        this.L = new ArrayList(4);
        this.f20596c = 0;
        this.f20599f = false;
        this.f20600g = false;
        this.f20603k = null;
        this.f20604l = null;
        this.f20605m = null;
        this.f20606n = null;
        this.f20607o = null;
        this.f20608p = null;
        this.f20610r = false;
        this.f20611s = false;
        this.f20612t = -1;
        this.u = -1;
        this.f20613v = false;
        this.f20614w = false;
        this.f20615x = -1;
        this.f20616z = null;
        this.A = false;
        this.E = false;
        this.G = false;
        this.H = false;
        this.P = 0;
        this.Q = false;
        this.U = new bn();
        this.W = new fm() { // from class: com.huawei.openalliance.ad.views.PPSPlacementView.1
            @Override // com.huawei.hms.ads.fm
            public void Code() {
                ex.V("PPSPlacementView", "videoRenderStart");
                PPSPlacementView.this.k();
                if (!PPSPlacementView.this.E || PPSPlacementView.this.f20606n == null) {
                    return;
                }
                PPSPlacementView.this.E = false;
                PPSPlacementView.this.G = true;
                ex.V("PPSPlacementView", "onMediaStart callback, playTime: %s", Integer.valueOf(PPSPlacementView.this.f20612t));
                PPSPlacementView.this.f20606n.Code(PPSPlacementView.this.f20612t);
                PPSPlacementView.this.l();
            }
        };
        this.f20591aa = new Handler(Looper.myLooper(), new Handler.Callback() { // from class: com.huawei.openalliance.ad.views.PPSPlacementView.12
            @Override // android.os.Handler.Callback
            public boolean handleMessage(Message message) {
                int iD;
                o currentAd = PPSPlacementView.this.getCurrentAd();
                q currentMediaFile = PPSPlacementView.this.getCurrentMediaFile();
                String strZ = "";
                String strL = currentAd != null ? currentAd.L() : "";
                if (currentMediaFile != null) {
                    strZ = currentMediaFile.Z();
                    iD = (int) currentMediaFile.d();
                } else {
                    iD = 0;
                }
                ex.V("PPSPlacementView", "callback timeout: %s", strL);
                if (PPSPlacementView.this.f20609q != null) {
                    ex.V("PPSPlacementView", "notify Error");
                    PPSPlacementView.this.B(strL, strZ, iD);
                }
                return true;
            }
        });
        this.f20592ab = new fn() { // from class: com.huawei.openalliance.ad.views.PPSPlacementView.16
            @Override // com.huawei.hms.ads.fn
            public void Code(String str, String str2, int i10) {
                if (ex.Code()) {
                    ex.Code("PPSPlacementView", "OM onSegmentMediaStart");
                }
                PPSPlacementView.this.M = false;
                if (PPSPlacementView.this.f20609q instanceof PlacementVideoView) {
                    boolean zV = PPSPlacementView.this.U.V(bn.a.SINGLE_INST);
                    if (i10 > 0) {
                        if (zV) {
                            PPSPlacementView.this.I.f();
                            return;
                        } else if (PPSPlacementView.this.U.V(bn.a.MAIN_VIEW)) {
                            PPSPlacementView.this.Code.f();
                            return;
                        } else {
                            PPSPlacementView.this.V.f();
                            return;
                        }
                    }
                    if (zV) {
                        PPSPlacementView pPSPlacementView = PPSPlacementView.this;
                        pPSPlacementView.Code(pPSPlacementView.I);
                    } else if (PPSPlacementView.this.U.V(bn.a.MAIN_VIEW)) {
                        PPSPlacementView pPSPlacementView2 = PPSPlacementView.this;
                        pPSPlacementView2.Code(pPSPlacementView2.Code);
                    } else {
                        PPSPlacementView pPSPlacementView3 = PPSPlacementView.this;
                        pPSPlacementView3.Code(pPSPlacementView3.V);
                    }
                }
            }

            @Override // com.huawei.hms.ads.fn
            public void Code(String str, String str2, int i10, int i11) {
                ha haVar;
                if ((str == null || str.equalsIgnoreCase(PPSPlacementView.this.getCurrentContentId())) && !PPSPlacementView.this.M && (PPSPlacementView.this.f20609q instanceof PlacementVideoView)) {
                    if (PPSPlacementView.this.U.V(bn.a.SINGLE_INST)) {
                        haVar = PPSPlacementView.this.I;
                    } else {
                        haVar = PPSPlacementView.this.U.V(bn.a.MAIN_VIEW) ? PPSPlacementView.this.Code : PPSPlacementView.this.V;
                    }
                    haVar.Code(i10);
                }
            }

            @Override // com.huawei.hms.ads.fn
            public void Code(String str, String str2, int i10, int i11, int i12) {
            }

            @Override // com.huawei.hms.ads.fn
            public void I(String str, String str2, int i10) {
                if (ex.Code()) {
                    ex.Code("PPSPlacementView", "OM onSegmentMediaStop");
                }
                if (str != null && !str.equalsIgnoreCase(PPSPlacementView.this.getCurrentContentId())) {
                    ex.V("PPSPlacementView", "OM onSegmentMediaStop not equals");
                    return;
                }
                if (PPSPlacementView.this.M) {
                    return;
                }
                PPSPlacementView.this.M = true;
                if (PPSPlacementView.this.f20609q instanceof PlacementVideoView) {
                    if (PPSPlacementView.this.U.V(bn.a.SINGLE_INST)) {
                        PPSPlacementView.this.I.a();
                    } else if (PPSPlacementView.this.U.V(bn.a.MAIN_VIEW)) {
                        PPSPlacementView.this.Code.a();
                    } else {
                        PPSPlacementView.this.V.a();
                    }
                }
            }

            @Override // com.huawei.hms.ads.fn
            public void V(String str, String str2, int i10) {
                ha haVar;
                if (ex.Code()) {
                    ex.Code("PPSPlacementView", "OM onSegmentMediaPause");
                }
                if ((str == null || str.equalsIgnoreCase(PPSPlacementView.this.getCurrentContentId())) && (PPSPlacementView.this.f20609q instanceof PlacementVideoView)) {
                    if (PPSPlacementView.this.U.V(bn.a.SINGLE_INST)) {
                        haVar = PPSPlacementView.this.I;
                    } else {
                        haVar = PPSPlacementView.this.U.V(bn.a.MAIN_VIEW) ? PPSPlacementView.this.Code : PPSPlacementView.this.V;
                    }
                    haVar.e();
                }
            }

            @Override // com.huawei.hms.ads.fn
            public void Z(String str, String str2, int i10) {
                if (ex.Code()) {
                    ex.Code("PPSPlacementView", "OM onSegmentMediaCompletion");
                }
                if (str != null && !str.equalsIgnoreCase(PPSPlacementView.this.getCurrentContentId())) {
                    ex.V("PPSPlacementView", "OM onSegmentMediaCompletion not equals");
                    return;
                }
                if (PPSPlacementView.this.M) {
                    return;
                }
                PPSPlacementView.this.M = true;
                if (PPSPlacementView.this.f20609q instanceof PlacementVideoView) {
                    if (PPSPlacementView.this.U.V(bn.a.SINGLE_INST)) {
                        PPSPlacementView.this.I.a();
                    } else if (PPSPlacementView.this.U.V(bn.a.MAIN_VIEW)) {
                        PPSPlacementView.this.Code.a();
                    } else {
                        PPSPlacementView.this.V.a();
                    }
                }
            }
        };
        this.f20593ac = new View.OnClickListener() { // from class: com.huawei.openalliance.ad.views.PPSPlacementView.21
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.PPSPlacementView.21.1
                    @Override // java.lang.Runnable
                    public void run() {
                        PPSPlacementView.this.c();
                    }
                });
            }
        };
        this.f20594ad = new b(this);
        Code(context);
    }

    public PPSPlacementView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.S = true;
        this.Code = new go();
        this.V = new go();
        this.I = new go();
        this.L = new ArrayList(4);
        this.f20596c = 0;
        this.f20599f = false;
        this.f20600g = false;
        this.f20603k = null;
        this.f20604l = null;
        this.f20605m = null;
        this.f20606n = null;
        this.f20607o = null;
        this.f20608p = null;
        this.f20610r = false;
        this.f20611s = false;
        this.f20612t = -1;
        this.u = -1;
        this.f20613v = false;
        this.f20614w = false;
        this.f20615x = -1;
        this.f20616z = null;
        this.A = false;
        this.E = false;
        this.G = false;
        this.H = false;
        this.P = 0;
        this.Q = false;
        this.U = new bn();
        this.W = new fm() { // from class: com.huawei.openalliance.ad.views.PPSPlacementView.1
            @Override // com.huawei.hms.ads.fm
            public void Code() {
                ex.V("PPSPlacementView", "videoRenderStart");
                PPSPlacementView.this.k();
                if (!PPSPlacementView.this.E || PPSPlacementView.this.f20606n == null) {
                    return;
                }
                PPSPlacementView.this.E = false;
                PPSPlacementView.this.G = true;
                ex.V("PPSPlacementView", "onMediaStart callback, playTime: %s", Integer.valueOf(PPSPlacementView.this.f20612t));
                PPSPlacementView.this.f20606n.Code(PPSPlacementView.this.f20612t);
                PPSPlacementView.this.l();
            }
        };
        this.f20591aa = new Handler(Looper.myLooper(), new Handler.Callback() { // from class: com.huawei.openalliance.ad.views.PPSPlacementView.12
            @Override // android.os.Handler.Callback
            public boolean handleMessage(Message message) {
                int iD;
                o currentAd = PPSPlacementView.this.getCurrentAd();
                q currentMediaFile = PPSPlacementView.this.getCurrentMediaFile();
                String strZ = "";
                String strL = currentAd != null ? currentAd.L() : "";
                if (currentMediaFile != null) {
                    strZ = currentMediaFile.Z();
                    iD = (int) currentMediaFile.d();
                } else {
                    iD = 0;
                }
                ex.V("PPSPlacementView", "callback timeout: %s", strL);
                if (PPSPlacementView.this.f20609q != null) {
                    ex.V("PPSPlacementView", "notify Error");
                    PPSPlacementView.this.B(strL, strZ, iD);
                }
                return true;
            }
        });
        this.f20592ab = new fn() { // from class: com.huawei.openalliance.ad.views.PPSPlacementView.16
            @Override // com.huawei.hms.ads.fn
            public void Code(String str, String str2, int i10) {
                if (ex.Code()) {
                    ex.Code("PPSPlacementView", "OM onSegmentMediaStart");
                }
                PPSPlacementView.this.M = false;
                if (PPSPlacementView.this.f20609q instanceof PlacementVideoView) {
                    boolean zV = PPSPlacementView.this.U.V(bn.a.SINGLE_INST);
                    if (i10 > 0) {
                        if (zV) {
                            PPSPlacementView.this.I.f();
                            return;
                        } else if (PPSPlacementView.this.U.V(bn.a.MAIN_VIEW)) {
                            PPSPlacementView.this.Code.f();
                            return;
                        } else {
                            PPSPlacementView.this.V.f();
                            return;
                        }
                    }
                    if (zV) {
                        PPSPlacementView pPSPlacementView = PPSPlacementView.this;
                        pPSPlacementView.Code(pPSPlacementView.I);
                    } else if (PPSPlacementView.this.U.V(bn.a.MAIN_VIEW)) {
                        PPSPlacementView pPSPlacementView2 = PPSPlacementView.this;
                        pPSPlacementView2.Code(pPSPlacementView2.Code);
                    } else {
                        PPSPlacementView pPSPlacementView3 = PPSPlacementView.this;
                        pPSPlacementView3.Code(pPSPlacementView3.V);
                    }
                }
            }

            @Override // com.huawei.hms.ads.fn
            public void Code(String str, String str2, int i10, int i11) {
                ha haVar;
                if ((str == null || str.equalsIgnoreCase(PPSPlacementView.this.getCurrentContentId())) && !PPSPlacementView.this.M && (PPSPlacementView.this.f20609q instanceof PlacementVideoView)) {
                    if (PPSPlacementView.this.U.V(bn.a.SINGLE_INST)) {
                        haVar = PPSPlacementView.this.I;
                    } else {
                        haVar = PPSPlacementView.this.U.V(bn.a.MAIN_VIEW) ? PPSPlacementView.this.Code : PPSPlacementView.this.V;
                    }
                    haVar.Code(i10);
                }
            }

            @Override // com.huawei.hms.ads.fn
            public void Code(String str, String str2, int i10, int i11, int i12) {
            }

            @Override // com.huawei.hms.ads.fn
            public void I(String str, String str2, int i10) {
                if (ex.Code()) {
                    ex.Code("PPSPlacementView", "OM onSegmentMediaStop");
                }
                if (str != null && !str.equalsIgnoreCase(PPSPlacementView.this.getCurrentContentId())) {
                    ex.V("PPSPlacementView", "OM onSegmentMediaStop not equals");
                    return;
                }
                if (PPSPlacementView.this.M) {
                    return;
                }
                PPSPlacementView.this.M = true;
                if (PPSPlacementView.this.f20609q instanceof PlacementVideoView) {
                    if (PPSPlacementView.this.U.V(bn.a.SINGLE_INST)) {
                        PPSPlacementView.this.I.a();
                    } else if (PPSPlacementView.this.U.V(bn.a.MAIN_VIEW)) {
                        PPSPlacementView.this.Code.a();
                    } else {
                        PPSPlacementView.this.V.a();
                    }
                }
            }

            @Override // com.huawei.hms.ads.fn
            public void V(String str, String str2, int i10) {
                ha haVar;
                if (ex.Code()) {
                    ex.Code("PPSPlacementView", "OM onSegmentMediaPause");
                }
                if ((str == null || str.equalsIgnoreCase(PPSPlacementView.this.getCurrentContentId())) && (PPSPlacementView.this.f20609q instanceof PlacementVideoView)) {
                    if (PPSPlacementView.this.U.V(bn.a.SINGLE_INST)) {
                        haVar = PPSPlacementView.this.I;
                    } else {
                        haVar = PPSPlacementView.this.U.V(bn.a.MAIN_VIEW) ? PPSPlacementView.this.Code : PPSPlacementView.this.V;
                    }
                    haVar.e();
                }
            }

            @Override // com.huawei.hms.ads.fn
            public void Z(String str, String str2, int i10) {
                if (ex.Code()) {
                    ex.Code("PPSPlacementView", "OM onSegmentMediaCompletion");
                }
                if (str != null && !str.equalsIgnoreCase(PPSPlacementView.this.getCurrentContentId())) {
                    ex.V("PPSPlacementView", "OM onSegmentMediaCompletion not equals");
                    return;
                }
                if (PPSPlacementView.this.M) {
                    return;
                }
                PPSPlacementView.this.M = true;
                if (PPSPlacementView.this.f20609q instanceof PlacementVideoView) {
                    if (PPSPlacementView.this.U.V(bn.a.SINGLE_INST)) {
                        PPSPlacementView.this.I.a();
                    } else if (PPSPlacementView.this.U.V(bn.a.MAIN_VIEW)) {
                        PPSPlacementView.this.Code.a();
                    } else {
                        PPSPlacementView.this.V.a();
                    }
                }
            }
        };
        this.f20593ac = new View.OnClickListener() { // from class: com.huawei.openalliance.ad.views.PPSPlacementView.21
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.PPSPlacementView.21.1
                    @Override // java.lang.Runnable
                    public void run() {
                        PPSPlacementView.this.c();
                    }
                });
            }
        };
        this.f20594ad = new b(this);
        Code(context);
    }

    public PPSPlacementView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.S = true;
        this.Code = new go();
        this.V = new go();
        this.I = new go();
        this.L = new ArrayList(4);
        this.f20596c = 0;
        this.f20599f = false;
        this.f20600g = false;
        this.f20603k = null;
        this.f20604l = null;
        this.f20605m = null;
        this.f20606n = null;
        this.f20607o = null;
        this.f20608p = null;
        this.f20610r = false;
        this.f20611s = false;
        this.f20612t = -1;
        this.u = -1;
        this.f20613v = false;
        this.f20614w = false;
        this.f20615x = -1;
        this.f20616z = null;
        this.A = false;
        this.E = false;
        this.G = false;
        this.H = false;
        this.P = 0;
        this.Q = false;
        this.U = new bn();
        this.W = new fm() { // from class: com.huawei.openalliance.ad.views.PPSPlacementView.1
            @Override // com.huawei.hms.ads.fm
            public void Code() {
                ex.V("PPSPlacementView", "videoRenderStart");
                PPSPlacementView.this.k();
                if (!PPSPlacementView.this.E || PPSPlacementView.this.f20606n == null) {
                    return;
                }
                PPSPlacementView.this.E = false;
                PPSPlacementView.this.G = true;
                ex.V("PPSPlacementView", "onMediaStart callback, playTime: %s", Integer.valueOf(PPSPlacementView.this.f20612t));
                PPSPlacementView.this.f20606n.Code(PPSPlacementView.this.f20612t);
                PPSPlacementView.this.l();
            }
        };
        this.f20591aa = new Handler(Looper.myLooper(), new Handler.Callback() { // from class: com.huawei.openalliance.ad.views.PPSPlacementView.12
            @Override // android.os.Handler.Callback
            public boolean handleMessage(Message message) {
                int iD;
                o currentAd = PPSPlacementView.this.getCurrentAd();
                q currentMediaFile = PPSPlacementView.this.getCurrentMediaFile();
                String strZ = "";
                String strL = currentAd != null ? currentAd.L() : "";
                if (currentMediaFile != null) {
                    strZ = currentMediaFile.Z();
                    iD = (int) currentMediaFile.d();
                } else {
                    iD = 0;
                }
                ex.V("PPSPlacementView", "callback timeout: %s", strL);
                if (PPSPlacementView.this.f20609q != null) {
                    ex.V("PPSPlacementView", "notify Error");
                    PPSPlacementView.this.B(strL, strZ, iD);
                }
                return true;
            }
        });
        this.f20592ab = new fn() { // from class: com.huawei.openalliance.ad.views.PPSPlacementView.16
            @Override // com.huawei.hms.ads.fn
            public void Code(String str, String str2, int i11) {
                if (ex.Code()) {
                    ex.Code("PPSPlacementView", "OM onSegmentMediaStart");
                }
                PPSPlacementView.this.M = false;
                if (PPSPlacementView.this.f20609q instanceof PlacementVideoView) {
                    boolean zV = PPSPlacementView.this.U.V(bn.a.SINGLE_INST);
                    if (i11 > 0) {
                        if (zV) {
                            PPSPlacementView.this.I.f();
                            return;
                        } else if (PPSPlacementView.this.U.V(bn.a.MAIN_VIEW)) {
                            PPSPlacementView.this.Code.f();
                            return;
                        } else {
                            PPSPlacementView.this.V.f();
                            return;
                        }
                    }
                    if (zV) {
                        PPSPlacementView pPSPlacementView = PPSPlacementView.this;
                        pPSPlacementView.Code(pPSPlacementView.I);
                    } else if (PPSPlacementView.this.U.V(bn.a.MAIN_VIEW)) {
                        PPSPlacementView pPSPlacementView2 = PPSPlacementView.this;
                        pPSPlacementView2.Code(pPSPlacementView2.Code);
                    } else {
                        PPSPlacementView pPSPlacementView3 = PPSPlacementView.this;
                        pPSPlacementView3.Code(pPSPlacementView3.V);
                    }
                }
            }

            @Override // com.huawei.hms.ads.fn
            public void Code(String str, String str2, int i11, int i12) {
                ha haVar;
                if ((str == null || str.equalsIgnoreCase(PPSPlacementView.this.getCurrentContentId())) && !PPSPlacementView.this.M && (PPSPlacementView.this.f20609q instanceof PlacementVideoView)) {
                    if (PPSPlacementView.this.U.V(bn.a.SINGLE_INST)) {
                        haVar = PPSPlacementView.this.I;
                    } else {
                        haVar = PPSPlacementView.this.U.V(bn.a.MAIN_VIEW) ? PPSPlacementView.this.Code : PPSPlacementView.this.V;
                    }
                    haVar.Code(i11);
                }
            }

            @Override // com.huawei.hms.ads.fn
            public void Code(String str, String str2, int i11, int i12, int i13) {
            }

            @Override // com.huawei.hms.ads.fn
            public void I(String str, String str2, int i11) {
                if (ex.Code()) {
                    ex.Code("PPSPlacementView", "OM onSegmentMediaStop");
                }
                if (str != null && !str.equalsIgnoreCase(PPSPlacementView.this.getCurrentContentId())) {
                    ex.V("PPSPlacementView", "OM onSegmentMediaStop not equals");
                    return;
                }
                if (PPSPlacementView.this.M) {
                    return;
                }
                PPSPlacementView.this.M = true;
                if (PPSPlacementView.this.f20609q instanceof PlacementVideoView) {
                    if (PPSPlacementView.this.U.V(bn.a.SINGLE_INST)) {
                        PPSPlacementView.this.I.a();
                    } else if (PPSPlacementView.this.U.V(bn.a.MAIN_VIEW)) {
                        PPSPlacementView.this.Code.a();
                    } else {
                        PPSPlacementView.this.V.a();
                    }
                }
            }

            @Override // com.huawei.hms.ads.fn
            public void V(String str, String str2, int i11) {
                ha haVar;
                if (ex.Code()) {
                    ex.Code("PPSPlacementView", "OM onSegmentMediaPause");
                }
                if ((str == null || str.equalsIgnoreCase(PPSPlacementView.this.getCurrentContentId())) && (PPSPlacementView.this.f20609q instanceof PlacementVideoView)) {
                    if (PPSPlacementView.this.U.V(bn.a.SINGLE_INST)) {
                        haVar = PPSPlacementView.this.I;
                    } else {
                        haVar = PPSPlacementView.this.U.V(bn.a.MAIN_VIEW) ? PPSPlacementView.this.Code : PPSPlacementView.this.V;
                    }
                    haVar.e();
                }
            }

            @Override // com.huawei.hms.ads.fn
            public void Z(String str, String str2, int i11) {
                if (ex.Code()) {
                    ex.Code("PPSPlacementView", "OM onSegmentMediaCompletion");
                }
                if (str != null && !str.equalsIgnoreCase(PPSPlacementView.this.getCurrentContentId())) {
                    ex.V("PPSPlacementView", "OM onSegmentMediaCompletion not equals");
                    return;
                }
                if (PPSPlacementView.this.M) {
                    return;
                }
                PPSPlacementView.this.M = true;
                if (PPSPlacementView.this.f20609q instanceof PlacementVideoView) {
                    if (PPSPlacementView.this.U.V(bn.a.SINGLE_INST)) {
                        PPSPlacementView.this.I.a();
                    } else if (PPSPlacementView.this.U.V(bn.a.MAIN_VIEW)) {
                        PPSPlacementView.this.Code.a();
                    } else {
                        PPSPlacementView.this.V.a();
                    }
                }
            }
        };
        this.f20593ac = new View.OnClickListener() { // from class: com.huawei.openalliance.ad.views.PPSPlacementView.21
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.PPSPlacementView.21.1
                    @Override // java.lang.Runnable
                    public void run() {
                        PPSPlacementView.this.c();
                    }
                });
            }
        };
        this.f20594ad = new b(this);
        Code(context);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void B(final String str, final String str2, final int i10) {
        bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.PPSPlacementView.15
            @Override // java.lang.Runnable
            public void run() {
                PPSPlacementView.this.Code(str, str2, i10, -1, -1);
            }
        });
    }

    private ha Code(bn bnVar) {
        if (bnVar.V(bn.a.SINGLE_INST)) {
            this.I.I();
            go goVar = new go();
            this.I = goVar;
            return goVar;
        }
        if (bnVar.V(bn.a.MAIN_VIEW)) {
            this.Code.I();
            go goVar2 = new go();
            this.Code = goVar2;
            return goVar2;
        }
        this.V.I();
        go goVar3 = new go();
        this.V = goVar3;
        return goVar3;
    }

    private PlacementMediaView Code(o oVar) {
        if (oVar == null) {
            ex.I("PPSPlacementView", "create media view with null ad");
            return null;
        }
        ex.Code("PPSPlacementView", "create media view for content:%s", oVar.L());
        if (oVar.V()) {
            ex.V("PPSPlacementView", "create video view");
            return new PlacementVideoView(getContext());
        }
        if (oVar.I()) {
            ex.V("PPSPlacementView", "create image view");
            return new PlacementImageView(getContext());
        }
        ex.V("PPSPlacementView", "return image view for default");
        return new PlacementImageView(getContext());
    }

    private void Code(int i10) {
        int i11;
        if (this.f20611s && (i11 = this.f20612t) >= 0) {
            this.u = i10 - i11;
            this.f20611s = false;
        }
        this.f20612t = -1;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Code(long j) {
        if (this.H) {
            return;
        }
        this.H = true;
        ex.V("PPSPlacementView", "timeout, submit: %s", Long.valueOf(j));
        this.f20591aa.sendEmptyMessageDelayed(1001, j);
    }

    private void Code(Context context) {
        bn bnVar;
        bn.a aVar;
        setBackgroundColor(-16777216);
        setUseRatioInMatchParentMode(false);
        this.F = new ik(context, this);
        this.D = new fu(this, this);
        this.R = (AudioManager) context.getSystemService(MimeTypes.BASE_TYPE_AUDIO);
        if (ec.Code(context).aj()) {
            bnVar = this.U;
            aVar = bn.a.SINGLE_INST;
        } else {
            bnVar = this.U;
            aVar = bn.a.MAIN_VIEW;
        }
        bnVar.Code(aVar);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Code(ha haVar) {
        if (haVar == null || getCurrentAd() == null || getCurrentAd().S() == null) {
            return;
        }
        ex.V("PPSPlacementView", "om start");
        haVar.Code(getCurrentAd().S().d(), !"y".equals(getCurrentAd().S().S()));
    }

    private void Code(ha haVar, PlacementMediaView placementMediaView) {
        if (placementMediaView instanceof PlacementVideoView) {
            haVar.Code(hz.Code(0.0f, true, hy.STANDALONE));
            ((PlacementVideoView) placementMediaView).Code(haVar);
        } else if (placementMediaView instanceof PlacementImageView) {
            haVar.L();
        }
    }

    private void Code(bn bnVar, com.huawei.openalliance.ad.inter.data.d dVar, PlacementMediaView placementMediaView) {
        if (dVar instanceof o) {
            AdContentData adContentDataM = ((o) dVar).m();
            ha haVarCode = Code(bnVar);
            haVarCode.Code(getContext(), adContentDataM, placementMediaView, true);
            Z(haVarCode);
            haVarCode.Z();
            Code(haVarCode, placementMediaView);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Code(PlacementMediaView placementMediaView) {
        if (placementMediaView == null) {
            ex.I("PPSPlacementView", "show ad with null media view");
            return;
        }
        this.u = -1;
        ex.Code("PPSPlacementView", "showAd:%s", Integer.valueOf(this.f20596c));
        this.f20609q = placementMediaView;
        placementMediaView.setAlpha(1.0f);
        placementMediaView.Code(true, this.f20610r);
        if (!isShown()) {
            ex.I("PPSPlacementView", "view not visible, pause.");
            pauseView();
        }
        Code(placementMediaView.getDuration() * 2);
    }

    private void Code(final PlacementMediaView placementMediaView, boolean z10) {
        if (placementMediaView != null) {
            com.huawei.openalliance.ad.inter.data.h placementAd = placementMediaView.getPlacementAd();
            ex.V("PPSPlacementView", "unloadMediaView, contentId: %s, remove: %s", placementAd != null ? placementAd.L() : null, Boolean.valueOf(z10));
            placementMediaView.S();
            placementMediaView.setPlacementAd(null);
            final ViewParent parent = placementMediaView.getParent();
            if (parent == null || !(parent instanceof ViewGroup)) {
                return;
            }
            placementMediaView.setAlpha(0.0f);
            if (z10) {
                bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.PPSPlacementView.19
                    @Override // java.lang.Runnable
                    public void run() {
                        ViewParent viewParent = parent;
                        if (viewParent != null) {
                            ((ViewGroup) viewParent).removeView(placementMediaView);
                        }
                    }
                });
            }
        }
    }

    private void Code(Long l10, Integer num, Integer num2) {
        ha haVar;
        o currentAd = getCurrentAd();
        if (currentAd == null) {
            return;
        }
        boolean zCode = com.huawei.openalliance.ad.utils.c.Code(currentAd.b_(), num2);
        if (!currentAd.Y() || (zCode && !currentAd.U())) {
            this.F.Code(ax.Code(Long.valueOf(this.N)));
            this.F.Code(this.N);
            this.F.Code(l10.longValue(), num.intValue(), num2);
            if (zCode) {
                currentAd.Z(true);
            }
            if (currentAd.Y()) {
                return;
            }
            currentAd.B(true);
            if (this.U.V(bn.a.SINGLE_INST)) {
                haVar = this.I;
            } else {
                haVar = this.U.V(bn.a.MAIN_VIEW) ? this.Code : this.V;
            }
            I(haVar);
        }
    }

    private boolean Code(PlacementMediaView placementMediaView, o oVar) {
        if ((placementMediaView instanceof PlacementVideoView) && oVar.V()) {
            return true;
        }
        return (placementMediaView instanceof PlacementImageView) && oVar.I();
    }

    private void I(long j, int i10) {
        o currentAd = getCurrentAd();
        if (currentAd == null || this.f20599f || j <= currentAd.s()) {
            return;
        }
        this.f20599f = true;
        Code(Long.valueOf(j), Integer.valueOf(i10), (Integer) null);
    }

    private void I(ha haVar) {
        if (haVar != null) {
            haVar.D();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void I(List<com.huawei.openalliance.ad.inter.data.h> list) {
        q qVarS;
        q qVarS2;
        if (ad.Code(list)) {
            return;
        }
        ArrayList arrayList = new ArrayList(list);
        this.L.clear();
        int size = arrayList.size();
        for (int i10 = 0; i10 < size; i10++) {
            com.huawei.openalliance.ad.inter.data.h hVar = (com.huawei.openalliance.ad.inter.data.h) arrayList.get(i10);
            if ((hVar instanceof o) && (qVarS2 = hVar.S()) != null) {
                String strZ = qVarS2.Z();
                if (2 == qVarS2.c() || (strZ != null && strZ.startsWith(bx.CONTENT.toString()))) {
                    this.L.add((o) hVar);
                } else {
                    ex.V("PPSPlacementView", "has no cache, discard " + hVar.L());
                }
            }
        }
        int size2 = this.L.size();
        this.f20608p = new int[size2];
        if (ad.Code(this.L)) {
            return;
        }
        Collections.sort(this.L);
        for (int i11 = 0; i11 < size2; i11++) {
            o oVar = this.L.get(i11);
            int iD = (oVar == null || (qVarS = oVar.S()) == null) ? 0 : (int) qVarS.d();
            int[] iArr = this.f20608p;
            if (i11 == 0) {
                iArr[i11] = iD;
            } else {
                iArr[i11] = iD + iArr[i11 - 1];
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void L() {
        if (this.f20613v) {
            return;
        }
        this.f20613v = true;
        this.F.V();
    }

    private PlacementMediaView V(PlacementMediaView placementMediaView, o oVar) {
        if (oVar == null) {
            return null;
        }
        boolean z10 = true;
        ex.Code("PPSPlacementView", "init media view for content:%s", oVar.L());
        if (Code(placementMediaView, oVar)) {
            Code(placementMediaView, false);
        } else {
            Code(placementMediaView, true);
            placementMediaView = null;
        }
        if (placementMediaView == null) {
            placementMediaView = Code(oVar);
        } else {
            z10 = false;
        }
        if (placementMediaView != null) {
            ex.V("PPSPlacementView", "meida view created");
            placementMediaView.Code((fn) this);
            fg fgVar = this.f20603k;
            if (fgVar != null) {
                placementMediaView.Code(fgVar);
            }
            fm fmVar = this.W;
            if (fmVar != null) {
                placementMediaView.Code(fmVar);
            }
            fl flVar = this.f20604l;
            if (flVar != null) {
                placementMediaView.Code(flVar);
            }
            placementMediaView.Code((fl) this);
            fh fhVar = this.f20605m;
            if (fhVar != null) {
                placementMediaView.Code(fhVar);
            }
            fn fnVar = this.f20592ab;
            if (fnVar != null) {
                placementMediaView.I(fnVar);
            }
            if (z10) {
                RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-1, -1);
                layoutParams.addRule(13);
                addView(placementMediaView, layoutParams);
            }
            placementMediaView.setAlpha(0.0f);
            placementMediaView.setPlacementAd(oVar);
            placementMediaView.setAudioFocusType(2);
        }
        return placementMediaView;
    }

    private void V(ha haVar) {
        if (haVar != null) {
            haVar.Code(hw.CLICK);
        }
    }

    private void V(boolean z10) {
        if (this.f20596c < this.L.size() - 1) {
            h();
            if (z10) {
                return;
            }
            g();
        }
    }

    private void Z(ha haVar) {
        List<View> list;
        hl hlVarV = haVar.V();
        if (hlVarV == null || (list = this.K) == null || list.size() <= 0) {
            return;
        }
        Iterator<View> it = this.K.iterator();
        while (it.hasNext()) {
            hlVarV.Code(it.next(), hk.OTHER, null);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a() {
        bn bnVar;
        o oVar;
        PlacementMediaView placementMediaView;
        bn bnVar2 = this.U;
        bn.a aVar = bn.a.SINGLE_INST;
        ex.Code("PPSPlacementView", "initPlacementView, singlePlayerInst: %s", Boolean.valueOf(bnVar2.V(aVar)));
        this.D.V(this.f20590a.s(), this.f20590a.t());
        this.F.Code(this.f20590a);
        if (this.U.V(aVar)) {
            PlacementMediaView placementMediaViewV = V(this.j, this.f20590a);
            this.j = placementMediaViewV;
            placementMediaViewV.setMediaPlayerReleaseListener(this.O);
            bnVar = new bn(aVar);
            oVar = this.f20590a;
            placementMediaView = this.j;
        } else {
            this.f20601h = V(this.f20601h, this.f20590a);
            Code(new bn(bn.a.MAIN_VIEW), this.f20590a, this.f20601h);
            this.f20602i = V(this.f20602i, this.f20595b);
            bnVar = new bn(bn.a.BACKUP_VIEW);
            oVar = this.f20595b;
            placementMediaView = this.f20602i;
        }
        Code(bnVar, oVar, placementMediaView);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b() {
        String strValueOf = String.valueOf(this.N);
        this.F.Code(strValueOf);
        this.F.Code(this.N);
        PlacementMediaView placementMediaView = this.j;
        if (placementMediaView != null) {
            placementMediaView.Code(strValueOf);
            this.j.Code(this.N);
        }
        PlacementMediaView placementMediaView2 = this.f20601h;
        if (placementMediaView2 != null) {
            placementMediaView2.Code(strValueOf);
            this.f20601h.Code(this.N);
        }
        PlacementMediaView placementMediaView3 = this.f20602i;
        if (placementMediaView3 != null) {
            placementMediaView3.Code(strValueOf);
            this.f20602i.Code(this.N);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void c() {
        ha haVar;
        if (this.S) {
            p.V();
            this.S = false;
            ex.V("PPSPlacementView", "onClick");
            Code((Integer) 1);
            this.F.Code(this.J);
            this.J = null;
            if (this.U.V(bn.a.SINGLE_INST)) {
                haVar = this.I;
            } else {
                haVar = this.U.V(bn.a.MAIN_VIEW) ? this.Code : this.V;
            }
            V(haVar);
            a aVar = this.f20597d;
            if (aVar != null) {
                aVar.Code();
            }
            bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.PPSPlacementView.22
                @Override // java.lang.Runnable
                public void run() {
                    PPSPlacementView.this.S = true;
                }
            }, 500L);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void e() {
        ArrayList arrayList = new ArrayList();
        arrayList.add(this);
        this.f20598e = arrayList;
        V(arrayList);
    }

    private boolean f() {
        return this.f20596c == this.L.size() - 1;
    }

    private void g() {
        bn bnVar;
        o oVar;
        PlacementMediaView placementMediaView;
        this.f20596c++;
        ex.V("PPSPlacementView", "load " + this.f20596c + " ad");
        if (getNextAd() == null || this.U.V(bn.a.SINGLE_INST)) {
            return;
        }
        if (Math.abs(this.f20601h.getAlpha() - 1.0f) < 0.01f) {
            o nextAd = getNextAd();
            this.f20595b = nextAd;
            this.f20602i = V(this.f20602i, nextAd);
            bnVar = new bn(bn.a.BACKUP_VIEW);
            oVar = this.f20595b;
            placementMediaView = this.f20602i;
        } else {
            o nextAd2 = getNextAd();
            this.f20590a = nextAd2;
            this.f20601h = V(this.f20601h, nextAd2);
            bnVar = new bn(bn.a.MAIN_VIEW);
            oVar = this.f20590a;
            placementMediaView = this.f20601h;
        }
        Code(bnVar, oVar, placementMediaView);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public o getCurrentAd() {
        if (this.f20596c < this.L.size()) {
            return this.L.get(this.f20596c);
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public long getCurrentAdDuration() {
        q qVarS;
        o currentAd = getCurrentAd();
        if (currentAd == null || (qVarS = currentAd.S()) == null) {
            return 0L;
        }
        return qVarS.d();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String getCurrentContentId() {
        o currentAd = getCurrentAd();
        if (currentAd == null) {
            return null;
        }
        return currentAd.L();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public q getCurrentMediaFile() {
        if (getCurrentAd() != null) {
            return getCurrentAd().S();
        }
        return null;
    }

    private com.huawei.openalliance.ad.media.c getCurrentMediaState() {
        PlacementMediaView placementMediaView = this.f20609q;
        if (placementMediaView == null) {
            return null;
        }
        return placementMediaView.getMediaState();
    }

    private int getCurrentPlayTime() {
        int i10 = this.f20596c;
        if (i10 < 1) {
            return 0;
        }
        return this.f20608p[i10 - 1];
    }

    /* JADX INFO: Access modifiers changed from: private */
    public o getNextAd() {
        if (this.f20596c < this.L.size() - 1) {
            return this.L.get(this.f20596c + 1);
        }
        return null;
    }

    private void h() {
        PlacementMediaView placementMediaView;
        o nextAd = getNextAd();
        if (nextAd != null) {
            this.D.V(nextAd.s(), nextAd.t());
        }
        this.F.Code(nextAd);
        this.F.Z();
        bn bnVar = this.U;
        bn.a aVar = bn.a.SINGLE_INST;
        if (bnVar.V(aVar)) {
            this.j = V(this.j, nextAd);
            Code(new bn(aVar), nextAd, this.j);
            Code(this.j);
        } else {
            if (Math.abs(this.f20601h.getAlpha() - 1.0f) < 0.01f) {
                this.U.Code(bn.a.BACKUP_VIEW);
                Code(this.f20602i);
                placementMediaView = this.f20601h;
            } else {
                this.U.Code(bn.a.MAIN_VIEW);
                Code(this.f20601h);
                placementMediaView = this.f20602i;
            }
            Code(placementMediaView, false);
        }
        this.D.b();
        ex.V("PPSPlacementView", "show " + this.f20596c + " ad");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void i() {
        this.H = false;
        ex.V("PPSPlacementView", "timeout, cancel.");
        this.f20591aa.removeMessages(1001);
    }

    private void j() {
        if (this.f20616z == null) {
            return;
        }
        try {
            ex.V("PPSPlacementView", "showLastFrame");
            this.A = false;
            this.f20616z.setVisibility(0);
            this.f20616z.setScaleType(ImageView.ScaleType.FIT_CENTER);
            RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-1, -1);
            layoutParams.addRule(13);
            addView(this.f20616z, layoutParams);
        } catch (Throwable unused) {
            ex.I("PPSPlacementView", "showLastFrame error.");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void k() {
        bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.PPSPlacementView.14
            @Override // java.lang.Runnable
            public void run() {
                if (PPSPlacementView.this.f20616z == null) {
                    return;
                }
                try {
                    ex.V("PPSPlacementView", "hide last frame.");
                    PPSPlacementView.this.f20616z.setVisibility(8);
                    PPSPlacementView pPSPlacementView = PPSPlacementView.this;
                    pPSPlacementView.removeView(pPSPlacementView.f20616z);
                    PPSPlacementView.this.f20616z = null;
                    PPSPlacementView.this.A = true;
                } catch (Throwable unused) {
                    ex.I("PPSPlacementView", "hideLastFrame error.");
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void l() {
        String strConcat;
        if (!n()) {
            ex.I("PPSPlacementView", "audio focus is not needed");
            return;
        }
        try {
            ex.V("PPSPlacementView", "requestAudioFocus");
            if (Build.VERSION.SDK_INT < 26) {
                this.R.requestAudioFocus(this.f20594ad, 3, 2);
                return;
            }
            AudioFocusRequest audioFocusRequestBuild = new AudioFocusRequest.Builder(2).setOnAudioFocusChangeListener(this.f20594ad).build();
            this.T = audioFocusRequestBuild;
            this.R.requestAudioFocus(audioFocusRequestBuild);
        } catch (IllegalStateException unused) {
            strConcat = "requestAudioFocus IllegalStateException";
            ex.I("PPSPlacementView", strConcat);
        } catch (Exception e10) {
            strConcat = "requestAudioFocus ".concat(e10.getClass().getSimpleName());
            ex.I("PPSPlacementView", strConcat);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void m() {
        String strConcat;
        try {
            try {
                ex.V("PPSPlacementView", "abandonAudioFocus");
                if (Build.VERSION.SDK_INT < 26) {
                    this.R.abandonAudioFocus(this.f20594ad);
                } else {
                    Object obj = this.T;
                    if (androidx.transition.j.h(obj)) {
                        this.R.abandonAudioFocusRequest(a9.a.c(obj));
                    }
                    this.T = null;
                }
                this.Q = false;
                this.P = 0;
            } catch (IllegalStateException unused) {
                strConcat = "abandonAudioFocus IllegalStateException";
                ex.I("PPSPlacementView", strConcat);
                this.Q = false;
                this.P = 0;
            } catch (Exception e10) {
                strConcat = "abandonAudioFocus ".concat(e10.getClass().getSimpleName());
                ex.I("PPSPlacementView", strConcat);
                this.Q = false;
                this.P = 0;
            }
        } catch (Throwable th2) {
            this.Q = false;
            this.P = 0;
            throw th2;
        }
    }

    private boolean n() {
        ex.V("PPSPlacementView", "isNeedAudioFocus type: %s soundMute: %s", Integer.valueOf(this.f20615x), Boolean.valueOf(this.f20610r));
        int i10 = this.f20615x;
        if (i10 == 0) {
            return true;
        }
        if (i10 == 2) {
            return false;
        }
        return (i10 == 1 && this.f20610r) ? false : true;
    }

    public void C() {
        bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.PPSPlacementView.6
            @Override // java.lang.Runnable
            public void run() {
                boolean z10;
                ex.V("PPSPlacementView", "muteSound");
                boolean z11 = true;
                PPSPlacementView.this.f20610r = true;
                if (PPSPlacementView.this.f20615x == 1) {
                    PPSPlacementView.this.m();
                }
                if (PPSPlacementView.this.f20601h != null) {
                    PPSPlacementView.this.f20601h.I();
                    z10 = true;
                } else {
                    z10 = false;
                }
                if (PPSPlacementView.this.f20602i != null) {
                    PPSPlacementView.this.f20602i.I();
                    z10 = true;
                }
                if (PPSPlacementView.this.j != null) {
                    PPSPlacementView.this.j.I();
                } else {
                    z11 = z10;
                }
                if (z11) {
                    PPSPlacementView.this.F.Code(PPSPlacementView.this.f20610r);
                }
            }
        });
    }

    @Override // com.huawei.hms.ads.fl
    public void Code() {
        ex.V("PPSPlacementView", "onMute");
        this.f20610r = true;
    }

    @Override // com.huawei.hms.ads.ft
    public void Code(long j, int i10) {
        I(this.u, i10);
    }

    public void Code(fl flVar) {
        if (flVar == null) {
            return;
        }
        PlacementMediaView placementMediaView = this.f20601h;
        if (placementMediaView != null) {
            placementMediaView.Code(flVar);
        } else {
            this.f20604l = flVar;
        }
    }

    public void Code(ke keVar) {
        if (keVar == null) {
            return;
        }
        this.f20607o = keVar;
    }

    public void Code(kf kfVar) {
        if (kfVar == null) {
            return;
        }
        this.f20606n = kfVar;
    }

    public void Code(Integer num) {
        Code(Long.valueOf(System.currentTimeMillis() - this.D.Z()), Integer.valueOf(this.D.I()), num);
    }

    @Override // com.huawei.hms.ads.fn
    public void Code(String str, String str2, int i10) {
        ex.V("PPSPlacementView", "onSegmentMediaStart, contentId: %s, url: %s", str, bf.Code(str2));
        this.f20611s = true;
        this.f20612t = i10;
        PlacementMediaView placementMediaView = this.f20609q;
        if (placementMediaView != null) {
            placementMediaView.setAlpha(1.0f);
        }
        if (this.f20606n != null && this.f20596c == 0) {
            ex.V("PPSPlacementView", "need notify media start.");
            this.E = true;
        }
        if (this.f20607o == null || this.f20609q == null) {
            return;
        }
        ex.V("PPSPlacementView", "mediaChange callback.");
        this.f20607o.Code(this.f20609q.getPlacementAd());
    }

    /* JADX WARN: Code duplicated, block: B:34:0x0071  */
    /* JADX WARN: Code duplicated, block: B:36:0x0076  */
    /* JADX WARN: Code duplicated, block: B:41:0x008e  */
    /* JADX WARN: Code duplicated, block: B:53:0x00b2  */
    /* JADX WARN: Code duplicated, block: B:55:0x00c0  */
    /* JADX WARN: Code duplicated, block: B:58:? A[RETURN, SYNTHETIC] */
    @Override // com.huawei.hms.ads.fn
    public void Code(String str, String str2, int i10, int i11) {
        int i12;
        boolean z10;
        int currentPlayTime;
        int i13;
        kf kfVar;
        fn fnVar;
        kf kfVar2;
        com.huawei.openalliance.ad.media.c currentMediaState = getCurrentMediaState();
        if (currentMediaState != null && currentMediaState.V(com.huawei.openalliance.ad.media.e.PLAYING)) {
            ex.I("PPSPlacementView", "progress callback on nonPlaying state.");
            return;
        }
        String currentContentId = getCurrentContentId();
        if (str == null || str.equalsIgnoreCase(currentContentId)) {
            long currentAdDuration = getCurrentAdDuration();
            boolean z11 = this.f20611s;
            if (z11 || this.f20612t >= 0) {
                if (z11 && (i12 = this.f20612t) >= 0) {
                    int i14 = i11 - i12;
                    this.u = i14;
                    I(i14, this.D.I());
                    z10 = ((long) this.u) >= getCurrentAdDuration();
                    ix ixVar = this.F;
                    if (ixVar != null) {
                        ixVar.Code(getContext(), i11, currentAdDuration);
                    }
                }
                if (this.f20606n == null || this.f20611s || i11 > 0) {
                    if (i11 > currentAdDuration && currentAdDuration > 0) {
                        i11 = (int) currentAdDuration;
                    }
                    currentPlayTime = getCurrentPlayTime() + i11;
                    int[] iArr = this.f20608p;
                    i13 = currentPlayTime / iArr[iArr.length - 1];
                    kfVar = this.f20606n;
                    if (kfVar != null) {
                        kfVar.Code(i13, currentPlayTime);
                    }
                }
                if (i11 > 0 && !this.A) {
                    k();
                }
                if (i11 > 0 && this.E && (kfVar2 = this.f20606n) != null) {
                    this.E = false;
                    this.G = true;
                    kfVar2.Code(this.f20612t);
                    l();
                }
                if (z10) {
                    ex.V("PPSPlacementView", "time countdown finish, manual stop.");
                    this.f20609q.S();
                    fnVar = this.f20592ab;
                    if (fnVar != null) {
                        fnVar.Z(str, str2, i11);
                    }
                    Z(str, str2, i11);
                }
            }
            this.f20612t = i11;
            this.f20611s = true;
            z10 = false;
            if (this.f20606n == null) {
                if (i11 > currentAdDuration) {
                    i11 = (int) currentAdDuration;
                }
                currentPlayTime = getCurrentPlayTime() + i11;
                int[] iArr2 = this.f20608p;
                i13 = currentPlayTime / iArr2[iArr2.length - 1];
                kfVar = this.f20606n;
                if (kfVar != null) {
                    kfVar.Code(i13, currentPlayTime);
                }
            } else {
                if (i11 > currentAdDuration) {
                    i11 = (int) currentAdDuration;
                }
                currentPlayTime = getCurrentPlayTime() + i11;
                int[] iArr3 = this.f20608p;
                i13 = currentPlayTime / iArr3[iArr3.length - 1];
                kfVar = this.f20606n;
                if (kfVar != null) {
                    kfVar.Code(i13, currentPlayTime);
                }
            }
            if (i11 > 0) {
                k();
            }
            if (i11 > 0) {
                this.E = false;
                this.G = true;
                kfVar2.Code(this.f20612t);
                l();
            }
            if (z10) {
                ex.V("PPSPlacementView", "time countdown finish, manual stop.");
                this.f20609q.S();
                fnVar = this.f20592ab;
                if (fnVar != null) {
                    fnVar.Z(str, str2, i11);
                }
                Z(str, str2, i11);
            }
        }
    }

    @Override // com.huawei.hms.ads.fn
    public void Code(String str, String str2, int i10, int i11, int i12) {
        PlacementMediaView placementMediaView;
        q qVarS;
        ex.V("PPSPlacementView", "onSegmentMediaError, contentId: %s, url: %s", str, bf.Code(str2));
        String currentContentId = getCurrentContentId();
        if (str != null && !str.equalsIgnoreCase(currentContentId)) {
            ex.V("PPSPlacementView", "onError, contentId not match, currentConentId: %s", currentContentId);
            return;
        }
        k();
        i();
        ex.I("PPSPlacementView", "onSegmentMediaError:" + bf.Code(str2) + ", playTime:" + i10 + ",errorCode:" + i11 + ",extra:" + i12);
        Code(i10);
        if (this.f20606n != null) {
            int currentPlayTime = getCurrentPlayTime() + i10;
            ex.V("PPSPlacementView", "mediaError callback, playedTime: %s", Integer.valueOf(currentPlayTime));
            this.f20606n.Code(currentPlayTime, i11, i12);
        }
        if (!this.G) {
            ex.V("PPSPlacementView", "error before start callback.");
            this.E = true;
        }
        this.D.c();
        this.f20609q.Code(i10);
        o currentAd = getCurrentAd();
        if (currentAd != null && (qVarS = currentAd.S()) != null) {
            this.F.Code(qVarS.Z(), i11, i12, currentAd);
        }
        boolean zF = f();
        V(zF);
        if (this.f20606n == null || !zF || this.f20608p.length <= 0) {
            return;
        }
        ex.V("PPSPlacementView", "last ad play error");
        kf kfVar = this.f20606n;
        int[] iArr = this.f20608p;
        kfVar.Z(iArr[iArr.length - 1]);
        if (!this.U.V(bn.a.SINGLE_INST) || (placementMediaView = this.j) == null) {
            return;
        }
        placementMediaView.V();
    }

    public void Code(final List<com.huawei.openalliance.ad.inter.data.h> list) {
        bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.PPSPlacementView.17
            @Override // java.lang.Runnable
            public void run() {
                StringBuilder sb2 = new StringBuilder("register:");
                List list2 = list;
                sb2.append(list2 == null ? 0 : list2.size());
                ex.V("PPSPlacementView", sb2.toString());
                PPSPlacementView.this.I((List<com.huawei.openalliance.ad.inter.data.h>) list);
                if (ad.Code(list) || ad.Code(PPSPlacementView.this.L)) {
                    return;
                }
                PPSPlacementView.this.f20596c = 0;
                PPSPlacementView pPSPlacementView = PPSPlacementView.this;
                pPSPlacementView.f20590a = pPSPlacementView.getCurrentAd();
                PPSPlacementView pPSPlacementView2 = PPSPlacementView.this;
                pPSPlacementView2.f20595b = pPSPlacementView2.getNextAd();
                PPSPlacementView.this.a();
                PPSPlacementView.this.e();
                PlacementMediaView placementMediaView = PPSPlacementView.this.U.V(bn.a.SINGLE_INST) ? PPSPlacementView.this.j : PPSPlacementView.this.f20601h;
                PPSPlacementView.this.b();
                PPSPlacementView.this.Code(placementMediaView);
                if (PPSPlacementView.this.f20614w) {
                    PPSPlacementView.this.L();
                }
            }
        });
    }

    public void D() {
        this.f20606n = null;
    }

    public void F() {
        this.f20607o = null;
    }

    @Override // com.huawei.hms.ads.ft
    public void I() {
        ha haVar;
        this.f20614w = true;
        this.f20599f = false;
        this.f20600g = false;
        long jCode = w.Code();
        this.N = jCode;
        ex.Code("PPSPlacementView", "onViewPhysicalShowStart: %s", Long.valueOf(jCode));
        o currentAd = getCurrentAd();
        if (currentAd != null) {
            currentAd.B(false);
            currentAd.Z(false);
        }
        b();
        if (this.f20590a != null) {
            L();
            if (this.U.V(bn.a.SINGLE_INST)) {
                haVar = this.I;
            } else {
                haVar = this.U.V(bn.a.MAIN_VIEW) ? this.Code : this.V;
            }
            haVar.L();
        }
    }

    @Override // com.huawei.hms.ads.fn
    public void I(String str, String str2, int i10) {
        ex.V("PPSPlacementView", "onSegmentMediaStop, contentId: %s, url: %s", str, bf.Code(str2));
        if (str != null && str.equalsIgnoreCase(getCurrentContentId())) {
            Code(i10);
        }
        if (this.f20606n == null || !str.equalsIgnoreCase(getCurrentContentId())) {
            ex.V("PPSPlacementView", "skip mediaStop callback, listener null ? %s, currentContentId: %s", Boolean.valueOf(this.f20606n == null), getCurrentContentId());
            return;
        }
        int currentPlayTime = getCurrentPlayTime() + i10;
        ex.V("PPSPlacementView", "mediaStop callback, playedTime: %s", Integer.valueOf(currentPlayTime));
        this.f20606n.I(currentPlayTime);
    }

    public void S() {
        bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.PPSPlacementView.8
            @Override // java.lang.Runnable
            public void run() {
                ex.V("PPSPlacementView", "unmuteSound");
                boolean z10 = false;
                PPSPlacementView.this.f20610r = false;
                boolean z11 = true;
                if (PPSPlacementView.this.f20615x == 1) {
                    PPSPlacementView.this.l();
                }
                if (PPSPlacementView.this.f20601h != null) {
                    PPSPlacementView.this.f20601h.B();
                    z10 = true;
                }
                if (PPSPlacementView.this.f20602i != null) {
                    PPSPlacementView.this.f20602i.B();
                    z10 = true;
                }
                if (PPSPlacementView.this.j != null) {
                    PPSPlacementView.this.j.B();
                } else {
                    z11 = z10;
                }
                if (z11) {
                    PPSPlacementView.this.F.Code(PPSPlacementView.this.f20610r);
                }
            }
        });
    }

    @Override // com.huawei.hms.ads.fl
    public void V() {
        ex.V("PPSPlacementView", "onUnmute");
        this.f20610r = false;
    }

    @Override // com.huawei.hms.ads.ft
    public void V(long j, int i10) {
        if (!this.f20600g) {
            this.f20600g = true;
            this.F.Code(j, i10);
        }
        this.f20614w = false;
        this.f20613v = false;
    }

    public void V(fl flVar) {
        if (flVar == null) {
            return;
        }
        PlacementMediaView placementMediaView = this.f20601h;
        if (placementMediaView != null) {
            placementMediaView.V(flVar);
        } else {
            this.f20604l = null;
        }
    }

    @Override // com.huawei.hms.ads.fn
    public void V(String str, String str2, int i10) {
        ex.V("PPSPlacementView", "onSegmentMediaPause:" + bf.Code(str2));
        if (str != null && str.equalsIgnoreCase(getCurrentContentId())) {
            Code(i10);
        }
        if (this.f20606n != null) {
            int currentPlayTime = getCurrentPlayTime() + i10;
            ex.V("PPSPlacementView", "mediaPause callback, playedTime: %s", Integer.valueOf(currentPlayTime));
            this.f20606n.V(currentPlayTime);
        }
    }

    public void V(List<View> list) {
        if (list == null || list.isEmpty()) {
            return;
        }
        for (View view : list) {
            if (view instanceof PlacementVideoView) {
                view = (PlacementVideoView) view;
            }
            view.setOnClickListener(this.f20593ac);
        }
    }

    @Override // com.huawei.hms.ads.fn
    public void Z(String str, String str2, int i10) {
        PlacementMediaView placementMediaView;
        String currentContentId = getCurrentContentId();
        if (str != null && !str.equalsIgnoreCase(currentContentId)) {
            ex.V("PPSPlacementView", "onCompletion, %s not match current contentId: %s.", str, currentContentId);
            return;
        }
        boolean zF = f();
        if (!zF) {
            PlacementMediaView placementMediaView2 = this.f20609q;
            if (placementMediaView2 instanceof PlacementVideoView) {
                this.f20616z = placementMediaView2.getLastFrame();
                j();
            }
        }
        i();
        ex.V("PPSPlacementView", "onSegmentMediaCompletion, contentId: %s, url: %s", str, bf.Code(str2));
        Code(i10);
        this.D.c();
        this.f20609q.Code(i10);
        V(zF);
        if (this.f20606n != null && zF) {
            int currentPlayTime = getCurrentPlayTime() + i10;
            ex.V("PPSPlacementView", "mediaCompletion callback, playedTime: %s", Integer.valueOf(currentPlayTime));
            this.f20606n.Z(currentPlayTime);
            if (this.U.V(bn.a.SINGLE_INST) && (placementMediaView = this.j) != null) {
                placementMediaView.V();
            }
        }
        ix ixVar = this.F;
        if (ixVar != null) {
            long j = i10;
            ixVar.Code(getContext(), j, j);
        }
    }

    @Override // com.huawei.hms.ads.ft
    public void a_() {
        this.f20612t = -1;
        this.f20611s = false;
    }

    @Override // com.huawei.hms.ads.km
    public void destroyView() {
        bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.PPSPlacementView.11
            @Override // java.lang.Runnable
            public void run() {
                ex.V("PPSPlacementView", "destroyView");
                if (PPSPlacementView.this.f20609q != null) {
                    PPSPlacementView.this.f20609q.S();
                    PPSPlacementView.this.f20609q.destroyView();
                }
                PPSPlacementView.this.F();
                PPSPlacementView.this.D();
                PPSPlacementView.this.i();
                PPSPlacementView.this.Code.I();
                PPSPlacementView.this.V.I();
                PPSPlacementView.this.I.I();
            }
        });
    }

    @Override // android.view.ViewGroup, android.view.View
    public boolean dispatchTouchEvent(MotionEvent motionEvent) {
        try {
            int iCode = jr.Code(motionEvent);
            if (iCode == 0) {
                this.J = jr.Code(this, motionEvent);
            }
            if (1 == iCode) {
                jr.Code(this, motionEvent, null, this.J);
            }
        } catch (Throwable th2) {
            ex.I("PPSPlacementView", "dispatchTouchEvent exception : %s", th2.getClass().getSimpleName());
        }
        return super.dispatchTouchEvent(motionEvent);
    }

    public void hideAdvertiserInfoDialog() {
        com.huawei.openalliance.ad.msgnotify.b.Code(getContext(), "feedback_receive", new Intent("com.huawei.ads.feedback.action.FINISH_FEEDBACK_ACTIVITY"));
    }

    public void hideTransparencyDialog() {
        com.huawei.openalliance.ad.msgnotify.b.Code(getContext(), com.huawei.openalliance.ad.utils.f.I(getContext()), "feedback_receive", new Intent("com.huawei.ads.feedback.action.FINISH_FEEDBACK_ACTIVITY"));
    }

    public boolean isPlaying() {
        PlacementMediaView placementMediaView = this.f20609q;
        if (placementMediaView != null) {
            return placementMediaView.F();
        }
        return false;
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onAttachedToWindow() {
        super.onAttachedToWindow();
        ex.Code("PPSPlacementView", "onAttachedToWindow");
        this.D.D();
        je.Code(getContext()).V(getContext());
    }

    public void onClose() {
        bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.PPSPlacementView.2
            @Override // java.lang.Runnable
            public void run() {
                ha haVar;
                ex.V("PPSPlacementView", "onClose");
                PPSPlacementView.this.F.Code();
                if (PPSPlacementView.this.U.V(bn.a.SINGLE_INST)) {
                    haVar = PPSPlacementView.this.I;
                } else {
                    haVar = PPSPlacementView.this.U.V(bn.a.MAIN_VIEW) ? PPSPlacementView.this.Code : PPSPlacementView.this.V;
                }
                haVar.d();
                PPSPlacementView.this.Code.I();
                PPSPlacementView.this.V.I();
                PPSPlacementView.this.I.I();
            }
        });
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        ex.V("PPSPlacementView", "onDetechedFromWindow");
        this.D.L();
        this.Code.I();
        this.V.I();
        this.I.I();
    }

    @Override // android.view.View
    public void onVisibilityChanged(View view, int i10) {
        super.onVisibilityChanged(view, i10);
        this.D.a();
    }

    public void pause() {
        bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.PPSPlacementView.4
            @Override // java.lang.Runnable
            public void run() {
                ex.V("PPSPlacementView", fv.f15055z);
                if (PPSPlacementView.this.f20609q != null) {
                    PPSPlacementView.this.f20609q.C();
                }
            }
        });
    }

    @Override // com.huawei.hms.ads.km
    public void pauseView() {
        bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.PPSPlacementView.10
            @Override // java.lang.Runnable
            public void run() {
                ex.V("PPSPlacementView", "pauseView");
                if (PPSPlacementView.this.f20609q != null) {
                    PPSPlacementView.this.f20609q.pauseView();
                    PPSPlacementView.this.f20609q.C();
                    PPSPlacementView.this.i();
                }
            }
        });
    }

    @Override // com.huawei.hms.ads.km
    public void resumeView() {
        bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.PPSPlacementView.9
            @Override // java.lang.Runnable
            public void run() {
                ex.V("PPSPlacementView", "resumeView");
                if (PPSPlacementView.this.f20609q != null) {
                    PPSPlacementView.this.f20609q.resumeView();
                    PPSPlacementView.this.f20609q.Code(true, PPSPlacementView.this.f20610r);
                    PPSPlacementView pPSPlacementView = PPSPlacementView.this;
                    pPSPlacementView.Code(pPSPlacementView.getCurrentAdDuration() * 2);
                }
            }
        });
    }

    public void setAudioFocusType(int i10) {
        this.f20615x = i10;
    }

    public void setMediaPlayerReleaseListener(fj fjVar) {
        if (fjVar == null) {
            return;
        }
        this.O = fjVar;
    }

    public void setOnPlacementAdClickListener(a aVar) {
        this.f20597d = aVar;
    }

    public void setOverlays(List<View> list) {
        this.K = list;
    }

    public void setSoundVolume(final float f10) {
        bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.PPSPlacementView.7
            @Override // java.lang.Runnable
            public void run() {
                ha haVar;
                ex.V("PPSPlacementView", "set sound volume: %s", Float.valueOf(f10));
                if (PPSPlacementView.this.f20609q != null) {
                    PPSPlacementView.this.f20609q.setSoundVolume(f10);
                    if (PPSPlacementView.this.U.V(bn.a.SINGLE_INST)) {
                        haVar = PPSPlacementView.this.I;
                    } else {
                        haVar = PPSPlacementView.this.U.V(bn.a.MAIN_VIEW) ? PPSPlacementView.this.Code : PPSPlacementView.this.V;
                    }
                    haVar.V(f10);
                }
            }
        });
    }

    public void showAdvertiserInfoDialog(View view, boolean z10) {
        String str;
        if (view == null) {
            ex.I("PPSPlacementView", "anchorView is null");
        }
        try {
            o currentAd = getCurrentAd();
            if (currentAd == null) {
                str = "adInfo is null";
            } else {
                AdContentData adContentDataM = currentAd.m();
                if (!ad.Code(adContentDataM.aK())) {
                    ComplianceActivity.Code(getContext(), view, adContentDataM, z10);
                    return;
                }
                str = "advertiser Info is null";
            }
            ex.I("PPSPlacementView", str);
        } catch (Throwable th2) {
            ex.I("PPSPlacementView", "showAdvertiserInfoDialog has exception %s", th2.getClass().getSimpleName());
        }
    }

    public void showTransparencyDialog(View view) {
        if (view == null) {
            ex.I("PPSPlacementView", "anchorView is null");
        }
        try {
            o currentAd = getCurrentAd();
            if (currentAd == null) {
                ex.I("PPSPlacementView", "adInfo is null");
            } else {
                ck.Code(getContext(), view, currentAd.m());
            }
        } catch (Throwable th2) {
            ex.I("PPSPlacementView", "showTransparencyDialog has exception %s", th2.getClass().getSimpleName());
        }
    }

    public void showTransparencyDialog(View view, int[] iArr) {
        if (view == null) {
            ex.I("PPSPlacementView", "anchorView is null");
        }
        try {
            o currentAd = getCurrentAd();
            if (currentAd == null) {
                ex.I("PPSPlacementView", "adInfo is null");
            } else {
                ck.Code(getContext(), view, iArr, currentAd.m());
            }
        } catch (Throwable th2) {
            ex.I("PPSPlacementView", "showTransparencyDialog has exception %s", th2.getClass().getSimpleName());
        }
    }

    public void stop() {
        bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.PPSPlacementView.5
            @Override // java.lang.Runnable
            public void run() {
                ex.V("PPSPlacementView", "stop");
                if (PPSPlacementView.this.f20609q != null) {
                    PPSPlacementView.this.f20609q.S();
                }
            }
        });
    }
}
