package com.huawei.openalliance.ad.views;

import android.content.Context;
import android.view.MotionEvent;
import android.view.View;
import android.widget.RelativeLayout;
import com.huawei.hms.ads.ec;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.fs;
import com.huawei.hms.ads.fx;
import com.huawei.hms.ads.go;
import com.huawei.hms.ads.ha;
import com.huawei.hms.ads.hw;
import com.huawei.hms.ads.iw;
import com.huawei.hms.ads.jf;
import com.huawei.hms.ads.jm;
import com.huawei.hms.ads.kc;
import com.huawei.openalliance.ad.beans.metadata.InteractCfg;
import com.huawei.openalliance.ad.constant.w;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.inter.data.MaterialClickInfo;
import com.huawei.openalliance.ad.utils.bd;

/* JADX INFO: loaded from: classes3.dex */
public abstract class PPSBaseView<P extends iw> extends RelativeLayout implements kc {
    protected P B;
    protected ha C;
    protected fs D;
    protected int F;
    protected AdContentData S;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private boolean f20499a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private Long f20500b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private View f20501c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private jm f20502d;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private int f20503l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private int f20504m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private int f20505n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private int f20506o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private MaterialClickInfo f20507p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private fx f20508q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private View.OnTouchListener f20509r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private View.OnTouchListener f20510s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private View.OnTouchListener f20511t;

    public class a implements jm.a {
        private a() {
        }

        @Override // com.huawei.hms.ads.jm.a
        public void Code(float f10, float f11, float f12) {
            float fSqrt = (float) Math.sqrt((f12 * f12) + (f11 * f11) + (f10 * f10));
            if (ex.Code()) {
                ex.Code("PPSBaseView", "accLimitNew: %s, xAcc: %s yAcc: %s zAcc: %s, sqrtAcc: %s", Integer.valueOf(PPSBaseView.this.f20505n), Float.valueOf(f10), Float.valueOf(f11), Float.valueOf(f12), Float.valueOf(fSqrt));
            }
            if (PPSBaseView.this.f20500b == null || fSqrt < PPSBaseView.this.f20505n) {
                return;
            }
            ex.V("PPSBaseView", "meet, accLimitNew: %s, sqrtAcc: %s", Integer.valueOf(PPSBaseView.this.f20505n), Float.valueOf(fSqrt));
            PPSBaseView.this.f20502d.V();
            PPSBaseView.this.f20507p = new MaterialClickInfo.a().I(w.f13346da).Code(PPSBaseView.this.getWidth() + "*" + PPSBaseView.this.getHeight()).Code(Float.valueOf(com.huawei.openalliance.ad.utils.d.a(PPSBaseView.this.getContext()))).Code();
            PPSBaseView pPSBaseView = PPSBaseView.this;
            pPSBaseView.B.Code(0, 0, pPSBaseView.S, pPSBaseView.f20500b, PPSBaseView.this.f20507p, 19);
            PPSBaseView.this.C.Code(hw.CLICK);
        }
    }

    public PPSBaseView(Context context) {
        super(context);
        this.C = new go();
        this.f20499a = false;
        this.f20500b = null;
        this.f20508q = new fx(this) { // from class: com.huawei.openalliance.ad.views.PPSBaseView.1
            @Override // com.huawei.hms.ads.fx
            public void Code() {
                fs fsVar = PPSBaseView.this.D;
                if (fsVar != null) {
                    fsVar.L();
                }
            }

            @Override // com.huawei.hms.ads.fx
            public void Code(long j, int i10) {
                PPSBaseView.this.S();
                if (PPSBaseView.this.f20500b == null) {
                    ex.I("PPSBaseView", "onViewShowEnd - no adShowStartTime");
                    return;
                }
                long jCurrentTimeMillis = System.currentTimeMillis() - PPSBaseView.this.f20500b.longValue();
                PPSBaseView pPSBaseView = PPSBaseView.this;
                P p6 = pPSBaseView.B;
                if (p6 != null) {
                    p6.Code(pPSBaseView.S, jCurrentTimeMillis, 100);
                    PPSBaseView.this.B.C();
                }
                PPSBaseView.this.f20500b = null;
                bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.PPSBaseView.1.1
                    @Override // java.lang.Runnable
                    public void run() {
                        PPSBaseView.this.C.I();
                    }
                }, 150L);
            }
        };
        this.f20509r = new View.OnTouchListener() { // from class: com.huawei.openalliance.ad.views.PPSBaseView.2
            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view, MotionEvent motionEvent) {
                return PPSBaseView.this.Code(view, motionEvent);
            }
        };
        this.f20510s = new View.OnTouchListener() { // from class: com.huawei.openalliance.ad.views.PPSBaseView.3
            private float I;
            private float V;

            private boolean Code(float f10, float f11) {
                if (PPSBaseView.this.f20506o == 0 && f11 >= PPSBaseView.this.f20503l) {
                    return true;
                }
                if (1 == PPSBaseView.this.f20506o) {
                    return Math.sqrt((double) ((f11 * f11) + (f10 * f10))) >= ((double) PPSBaseView.this.f20503l);
                }
                return false;
            }

            private boolean Code(MotionEvent motionEvent) {
                if (motionEvent.getAction() == 0) {
                    this.V = motionEvent.getX();
                    this.I = motionEvent.getY();
                    if (ex.Code()) {
                        ex.Code("PPSBaseView", "startX = %s, startY = %s", Float.valueOf(this.V), Float.valueOf(this.I));
                    }
                    PPSBaseView pPSBaseView = PPSBaseView.this;
                    pPSBaseView.f20507p = com.huawei.openalliance.ad.utils.j.Code(pPSBaseView, motionEvent);
                }
                if (2 == motionEvent.getAction()) {
                    float x2 = motionEvent.getX();
                    float y8 = motionEvent.getY();
                    if (ex.Code()) {
                        ex.Code("PPSBaseView", " endX= %s, endY = %s, startX - endX= %s, startY - endY= %s", Float.valueOf(x2), Float.valueOf(y8), Float.valueOf(this.V - x2), Float.valueOf(this.I - y8));
                    }
                    if (Code(this.V - x2, this.I - y8)) {
                        PPSBaseView.this.setOnTouchListener(null);
                        PPSBaseView pPSBaseView2 = PPSBaseView.this;
                        com.huawei.openalliance.ad.utils.j.Code(pPSBaseView2, motionEvent, w.cZ, pPSBaseView2.f20507p);
                        PPSBaseView pPSBaseView3 = PPSBaseView.this;
                        pPSBaseView3.B.Code(0, 0, pPSBaseView3.S, pPSBaseView3.f20500b, PPSBaseView.this.f20507p, 18);
                        PPSBaseView.this.f20507p = null;
                        PPSBaseView.this.C.Code(hw.CLICK);
                    }
                }
                return true;
            }

            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view, MotionEvent motionEvent) {
                return Code(motionEvent);
            }
        };
        this.f20511t = new View.OnTouchListener() { // from class: com.huawei.openalliance.ad.views.PPSBaseView.4
            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view, MotionEvent motionEvent) {
                return true;
            }
        };
        setOnTouchListener(this.f20509r);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean Code(View view, MotionEvent motionEvent) {
        if (motionEvent.getAction() == 0) {
            setOnTouchListener(null);
            view.setEnabled(false);
            float rawX = motionEvent.getRawX();
            float rawY = motionEvent.getRawY();
            if (ex.Code()) {
                ex.Code("PPSBaseView", "touch down image x=%f, y=%f", Float.valueOf(rawX), Float.valueOf(rawY));
            }
            MaterialClickInfo materialClickInfoCode = com.huawei.openalliance.ad.utils.j.Code(view, motionEvent);
            this.f20507p = materialClickInfoCode;
            if (materialClickInfoCode != null) {
                materialClickInfoCode.Code(w.cY);
                this.f20507p.Code(Float.valueOf(com.huawei.openalliance.ad.utils.d.a(getContext())));
            }
            P p6 = this.B;
            int i10 = (int) rawX;
            int i11 = (int) rawY;
            AdContentData adContentData = this.S;
            p6.Code(i10, i11, adContentData, this.f20500b, this.f20507p, 2 == jf.C(adContentData.u()) ? 17 : 7);
            this.C.Code(hw.CLICK);
        }
        return true;
    }

    private void L() {
        jm jmVar = new jm(getContext());
        this.f20502d = jmVar;
        jmVar.Code(new a());
        this.f20502d.Code();
    }

    @Override // com.huawei.hms.ads.kc
    public void B() {
        this.D.F();
    }

    @Override // com.huawei.hms.ads.kc
    public boolean C() {
        return false;
    }

    public void Code() {
        this.D.m();
    }

    @Override // com.huawei.hms.ads.kc
    public void Code(int i10) {
        this.D.V(i10);
    }

    @Override // com.huawei.hms.ads.kc
    public void Code(int i10, int i11) {
        ex.V("PPSBaseView", "user click skip button");
        this.B.Code(i10, i11, this.f20500b);
        this.C.d();
        this.C.I();
    }

    @Override // com.huawei.hms.ads.kc
    public void Code(View view, Integer num) {
        this.f20501c = view;
        if (view != null) {
            view.setOnTouchListener(this.f20509r);
        }
        AdContentData adContentData = this.S;
        String strU = adContentData == null ? null : adContentData.u();
        int iC = jf.C(strU);
        if (ex.Code()) {
            ex.Code("PPSBaseView", "ctrlswitch:%s", strU);
            ex.Code("PPSBaseView", "splashpro mode:%s, splashInteractCfg: %s", Integer.valueOf(iC), num);
        }
        if (iC == 2) {
            setOnTouchListener(null);
            if (num == null) {
                return;
            }
            if (1 == num.intValue() || 4 == num.intValue()) {
                setOnTouchListener(this.f20510s);
                if (this.f20501c == null || 1 != num.intValue()) {
                    return;
                }
            } else {
                if (2 != num.intValue() && 3 != num.intValue()) {
                    return;
                }
                setOnTouchListener(this.f20511t);
                L();
                if (this.f20501c == null || 2 != num.intValue()) {
                    return;
                }
            }
            this.f20501c.setOnTouchListener(null);
        }
    }

    @Override // com.huawei.hms.ads.kc
    public void Code(ha haVar) {
        if (haVar != null) {
            this.C = haVar;
        }
    }

    @Override // com.huawei.hms.ads.kc
    public void D() {
        P p6 = this.B;
        if (p6 != null) {
            p6.V(this.f20500b);
        }
    }

    @Override // com.huawei.hms.ads.kc
    public void F() {
        P p6 = this.B;
        if (p6 != null) {
            p6.Code(this.f20500b);
        }
    }

    @Override // com.huawei.hms.ads.kc
    public void I(int i10) {
        this.D.C(i10);
    }

    public void S() {
    }

    @Override // com.huawei.hms.ads.kc
    public void V() {
        ex.V("PPSBaseView", "show ad");
        this.B.Code(this.S);
    }

    public void V(int i10) {
        this.D.I(i10);
    }

    @Override // com.huawei.hms.ads.kc
    public void Z() {
        ex.V("PPSBaseView", "notifyAdLoaded");
        this.f20499a = true;
        this.f20500b = Long.valueOf(System.currentTimeMillis());
        this.D.Code(this.S);
    }

    @Override // com.huawei.hms.ads.km
    public void destroyView() {
        jm jmVar = this.f20502d;
        if (jmVar != null) {
            jmVar.V();
        }
    }

    @Override // com.huawei.hms.ads.kc
    public fs getAdMediator() {
        return this.D;
    }

    @Override // com.huawei.hms.ads.gk
    public View getOpenMeasureView() {
        return this;
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onAttachedToWindow() {
        super.onAttachedToWindow();
        fx fxVar = this.f20508q;
        if (fxVar != null) {
            fxVar.D();
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        ex.V("PPSBaseView", "detached from window");
        fx fxVar = this.f20508q;
        if (fxVar != null) {
            fxVar.L();
        }
        this.C.I();
    }

    @Override // android.view.View
    public void onVisibilityChanged(View view, int i10) {
        super.onVisibilityChanged(view, i10);
        fx fxVar = this.f20508q;
        if (fxVar != null) {
            fxVar.a();
        }
    }

    @Override // com.huawei.hms.ads.km
    public void pauseView() {
    }

    @Override // com.huawei.hms.ads.km
    public void resumeView() {
    }

    @Override // com.huawei.hms.ads.kc
    public void setAdContent(AdContentData adContentData) {
        this.S = adContentData;
        if (adContentData.az() == null) {
            this.f20503l = ec.Code(getContext()).A();
            this.f20505n = ec.Code(getContext()).H();
            this.f20504m = ec.Code(getContext()).G();
        } else {
            InteractCfg interactCfgAz = adContentData.az();
            this.f20503l = (interactCfgAz.V() == null || interactCfgAz.V().intValue() <= 0) ? ec.Code(getContext()).A() : interactCfgAz.V().intValue();
            this.f20505n = (interactCfgAz.I() == null || interactCfgAz.I().intValue() <= 0) ? ec.Code(getContext()).H() : interactCfgAz.I().intValue();
            this.f20504m = (interactCfgAz.Z() == null || interactCfgAz.Z().intValue() <= 0) ? ec.Code(getContext()).G() : interactCfgAz.Z().intValue();
            this.f20506o = interactCfgAz.C().intValue();
        }
    }

    @Override // com.huawei.hms.ads.kc
    public void setAdMediator(fs fsVar) {
        this.D = fsVar;
    }

    @Override // com.huawei.hms.ads.kc
    public void setAudioFocusType(int i10) {
    }

    @Override // com.huawei.hms.ads.kc
    public void setDisplayDuration(int i10) {
        this.F = i10;
    }
}
