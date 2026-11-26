package com.huawei.hms.ads;

import android.app.Activity;
import android.content.Context;
import android.os.Bundle;
import android.os.CountDownTimer;
import android.view.View;
import com.huawei.hms.ads.dynamic.ObjectWrapper;
import com.huawei.hms.ads.reward.RewardVerifyConfig;
import com.huawei.hms.ads.splash.R;
import com.huawei.hms.ads.splash.SplashAdDisplayListener;
import com.huawei.hms.ads.splash.SplashView;
import com.huawei.hms.ads.uiengine.IRemoteCreator;
import com.huawei.hms.ads.uiengine.d;
import com.huawei.openalliance.ad.beans.inner.AnalysisEventReport;
import com.huawei.openalliance.ad.beans.inner.SplashAdReqParam;
import com.huawei.openalliance.ad.beans.metadata.DelayInfo;
import com.huawei.openalliance.ad.beans.metadata.MetaData;
import com.huawei.openalliance.ad.beans.parameter.AdSlotParam;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.inter.data.MaterialClickInfo;
import com.huawei.openalliance.ad.ipc.CallResult;
import com.huawei.openalliance.ad.ipc.RemoteCallResultCallback;
import com.huawei.openalliance.ad.utils.c;
import com.huawei.openalliance.ad.views.PPSSplashView;
import java.lang.ref.WeakReference;
import java.util.HashMap;
import java.util.List;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public abstract class fo implements fs {
    protected AdContentData B;
    protected ec C;
    private jn G;
    protected WeakReference<kc> I;
    protected AdContentData L;
    protected com.huawei.openalliance.ad.constant.b Z;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected RewardVerifyConfig f12795b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected int f12796c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    protected String f12797d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    protected Context f12798e;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private WeakReference<ka> f12800i;
    private com.huawei.openalliance.ad.inter.listeners.b j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private SplashView.SplashAdLoadListener f12801k;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private com.huawei.openalliance.ad.inter.listeners.a f12810t;
    private SplashAdDisplayListener u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private CountDownTimer f12811v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private String f12812w;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private ha f12799h = new go();

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private boolean f12802l = false;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private boolean f12803m = false;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private boolean f12804n = false;
    protected boolean S = false;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private boolean f12805o = false;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private final String f12806p = "load_timeout_" + hashCode();

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private boolean f12807q = false;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private boolean f12808r = false;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private boolean f12809s = false;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    private long f12813x = 0;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    private long f12814y = -1;
    protected long F = 0;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    private int f12815z = 0;
    protected boolean D = false;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected DelayInfo f12794a = new DelayInfo();
    private boolean A = false;
    private boolean E = false;

    /* JADX INFO: renamed from: com.huawei.hms.ads.fo$2, reason: invalid class name */
    public class AnonymousClass2 implements RemoteCallResultCallback<String> {
        final /* synthetic */ int Code;

        public AnonymousClass2(int i10) {
            this.Code = i10;
        }

        @Override // com.huawei.openalliance.ad.ipc.RemoteCallResultCallback
        public void onRemoteCallResult(String str, final CallResult<String> callResult) {
            com.huawei.openalliance.ad.utils.bd.Code(new Runnable() { // from class: com.huawei.hms.ads.fo.2.1
                @Override // java.lang.Runnable
                public void run() {
                    fo.this.f12797d = (String) callResult.getData();
                    final AdContentData adContentData = (AdContentData) com.huawei.openalliance.ad.utils.aa.V((String) callResult.getData(), AdContentData.class, new Class[0]);
                    if (adContentData != null) {
                        fo.this.F = System.currentTimeMillis();
                        AnonymousClass2 anonymousClass2 = AnonymousClass2.this;
                        fo.this.S(anonymousClass2.Code);
                        fo.this.B = adContentData;
                        com.huawei.openalliance.ad.utils.g.I(new Runnable() { // from class: com.huawei.hms.ads.fo.2.1.1
                            @Override // java.lang.Runnable
                            public void run() {
                                AnonymousClass2 anonymousClass3 = AnonymousClass2.this;
                                fo foVar = fo.this;
                                foVar.Code(foVar.f12798e, adContentData, anonymousClass3.Code);
                            }
                        });
                        if (fo.this.V(adContentData)) {
                            return;
                        } else {
                            fo.this.I(497);
                        }
                    } else {
                        AnonymousClass2 anonymousClass3 = AnonymousClass2.this;
                        fo.this.I(anonymousClass3.Code);
                    }
                    fo.this.m();
                }
            });
        }
    }

    /* JADX INFO: renamed from: com.huawei.hms.ads.fo$4, reason: invalid class name */
    public class AnonymousClass4 implements Runnable {
        final /* synthetic */ AdSlotParam Code;
        final /* synthetic */ SplashAdReqParam V;

        /* JADX INFO: renamed from: com.huawei.hms.ads.fo$4$1, reason: invalid class name */
        public class AnonymousClass1 implements RemoteCallResultCallback<String> {

            /* JADX INFO: renamed from: com.huawei.hms.ads.fo$4$1$1, reason: invalid class name and collision with other inner class name */
            public class RunnableC01141 implements Runnable {
                final /* synthetic */ long Code;
                final /* synthetic */ CallResult V;

                public RunnableC01141(long j, CallResult callResult) {
                    this.Code = j;
                    this.V = callResult;
                }

                @Override // java.lang.Runnable
                public void run() {
                    fo.this.f12794a.D(com.huawei.openalliance.ad.utils.w.Code() - this.Code);
                    fo.this.f12797d = (String) this.V.getData();
                    AdContentData adContentData = (AdContentData) com.huawei.openalliance.ad.utils.aa.V((String) this.V.getData(), AdContentData.class, new Class[0]);
                    if (adContentData != null) {
                        fo.this.f12812w = adContentData.K();
                    }
                    if (adContentData != null) {
                        fo.this.I(adContentData);
                    } else {
                        com.huawei.openalliance.ad.ipc.g.V(fo.this.f12798e).Code(com.huawei.openalliance.ad.ppskit.ez.ax, String.valueOf(fo.this.C.I()), new RemoteCallResultCallback<String>() { // from class: com.huawei.hms.ads.fo.4.1.1.1
                            @Override // com.huawei.openalliance.ad.ipc.RemoteCallResultCallback
                            public void onRemoteCallResult(String str, final CallResult<String> callResult) {
                                com.huawei.openalliance.ad.utils.bd.Code(new Runnable() { // from class: com.huawei.hms.ads.fo.4.1.1.1.1
                                    @Override // java.lang.Runnable
                                    public void run() {
                                        fo.this.f12797d = (String) callResult.getData();
                                        AdContentData adContentData2 = (AdContentData) com.huawei.openalliance.ad.utils.aa.V((String) callResult.getData(), AdContentData.class, new Class[0]);
                                        if (adContentData2 != null) {
                                            fo.this.Code(adContentData2, 494);
                                        } else {
                                            fo.this.I((AdContentData) null);
                                        }
                                    }
                                });
                            }
                        }, String.class);
                    }
                }
            }

            public AnonymousClass1() {
            }

            @Override // com.huawei.openalliance.ad.ipc.RemoteCallResultCallback
            public void onRemoteCallResult(String str, CallResult<String> callResult) {
                ex.V("AdMediator", "onDownloaded");
                fo foVar = fo.this;
                foVar.f12794a.Code(foVar.f12813x, System.currentTimeMillis());
                synchronized (fo.this) {
                    try {
                        ex.V("AdMediator", "onDownloaded, loadingTimeout:" + fo.this.f12802l);
                        fo foVar2 = fo.this;
                        if (!foVar2.S) {
                            foVar2.S = true;
                        }
                        if (callResult.getCode() != 200) {
                            fo.this.f12794a.V(Integer.valueOf(callResult.getCode()));
                        }
                        if (fo.this.f12802l) {
                            fo.this.f12794a.I(-2);
                            fo.this.f12805o = true;
                        } else {
                            fo.this.f12802l = true;
                            com.huawei.openalliance.ad.utils.bd.Code(fo.this.f12806p);
                            ex.V("AdMediator", "cancel loadTimeoutTask");
                            fo foVar3 = fo.this;
                            foVar3.f12794a.Z(foVar3.f12813x, System.currentTimeMillis());
                            com.huawei.openalliance.ad.utils.bd.Code(new RunnableC01141(com.huawei.openalliance.ad.utils.w.Code(), callResult));
                        }
                        if (fo.this.f12805o) {
                            fo.this.B((AdContentData) com.huawei.openalliance.ad.utils.aa.V(callResult.getData(), AdContentData.class, new Class[0]));
                        }
                    } catch (Throwable th2) {
                        throw th2;
                    }
                }
            }
        }

        public AnonymousClass4(AdSlotParam adSlotParam, SplashAdReqParam splashAdReqParam) {
            this.Code = adSlotParam;
            this.V = splashAdReqParam;
        }

        @Override // java.lang.Runnable
        public void run() {
            Context context = fo.this.f12798e;
            if (context == null) {
                return;
            }
            jd.Code(context, "reqSplashAd", this.Code, com.huawei.openalliance.ad.utils.aa.V(this.V), new AnonymousClass1(), String.class);
        }
    }

    /* JADX INFO: renamed from: com.huawei.hms.ads.fo$5, reason: invalid class name */
    public class AnonymousClass5 implements Runnable {
        public AnonymousClass5() {
        }

        @Override // java.lang.Runnable
        public void run() {
            synchronized (fo.this) {
                try {
                    ex.V("AdMediator", "on load task timeout, loadingTimeout: %s", Boolean.valueOf(fo.this.f12802l));
                    if (!fo.this.f12802l) {
                        fo.this.f12802l = true;
                        com.huawei.openalliance.ad.ipc.g.V(fo.this.f12798e).Code(com.huawei.openalliance.ad.ppskit.ez.ax, String.valueOf(fo.this.C.I()), new RemoteCallResultCallback<AdContentData>() { // from class: com.huawei.hms.ads.fo.5.1
                            @Override // com.huawei.openalliance.ad.ipc.RemoteCallResultCallback
                            public void onRemoteCallResult(String str, final CallResult<AdContentData> callResult) {
                                com.huawei.openalliance.ad.utils.bd.Code(new Runnable() { // from class: com.huawei.hms.ads.fo.5.1.1
                                    @Override // java.lang.Runnable
                                    public void run() {
                                        AdContentData adContentData = (AdContentData) callResult.getData();
                                        if (adContentData != null) {
                                            fo.this.Code(adContentData, -2);
                                        } else {
                                            fo.this.I(-2);
                                            fo.this.f();
                                        }
                                    }
                                });
                            }
                        }, AdContentData.class);
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
    }

    public fo(ka kaVar) {
        this.f12800i = new WeakReference<>(kaVar);
        this.f12796c = kaVar.getAdType();
        Context applicationContext = kaVar.getContext().getApplicationContext();
        this.f12798e = applicationContext;
        this.C = ec.Code(applicationContext);
        n();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void B(AdContentData adContentData) {
        if (this.S && this.f12805o && this.f12798e != null) {
            ex.V("AdMediator", "reportSplashCostTime");
            this.f12805o = false;
            this.f12794a.Code(d());
            this.f12794a.V(this.f12813x, this.F);
            cz.Code(this.f12798e, this.f12812w, this.f12796c, adContentData, this.f12794a);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void C(AdContentData adContentData) {
        if (adContentData == null) {
            return;
        }
        adContentData.m();
        Context context = this.f12798e;
        if (context != null) {
            com.huawei.openalliance.ad.ipc.g.V(context).Code(com.huawei.openalliance.ad.ppskit.ez.f15657k, com.huawei.openalliance.ad.utils.aa.V(adContentData), null, null);
        }
    }

    private void Code(int i10, int i11, com.huawei.openalliance.ad.uriaction.q qVar, Long l10, MaterialClickInfo materialClickInfo, int i12) {
        Code(l10, 1, true);
        jh.Code(this.f12798e, this.B, i10, i11, qVar.I(), i12, materialClickInfo, com.huawei.openalliance.ad.utils.b.Code(g()), com.huawei.openalliance.ad.utils.bb.V(g()));
        if (this.A) {
            ex.V("AdMediator", "onDoActionSucc hasShowFinish");
            return;
        }
        this.A = true;
        com.huawei.openalliance.ad.utils.ba.V(this.f12798e);
        S();
    }

    private void Code(int i10, String str, Long l10) {
        Code(l10, i10, false);
        if (this.A) {
            ex.V("AdMediator", str);
        } else {
            this.A = true;
            com.huawei.openalliance.ad.utils.ba.V(this.f12798e);
        }
    }

    private void Code(Context context, int i10, String str, String str2, AdContentData adContentData) {
        List<String> listCode;
        AnalysisEventReport analysisEventReport = new AnalysisEventReport();
        if (adContentData == null) {
            adContentData = new AdContentData();
        }
        adContentData.d(this.f12796c);
        analysisEventReport.Code(adContentData);
        analysisEventReport.Code(i10);
        analysisEventReport.I(str);
        analysisEventReport.S(adContentData.aD());
        analysisEventReport.F(adContentData.D());
        analysisEventReport.C(adContentData.L());
        analysisEventReport.I(adContentData.aE());
        try {
            analysisEventReport.V(Integer.parseInt(str2));
        } catch (NumberFormatException e10) {
            ex.Code("AdMediator", "setShowMode error%s", e10.getClass().getSimpleName());
        }
        if (b() != null && (listCode = b().Code()) != null && !listCode.isEmpty()) {
            ex.Code("AdMediator", "setSlotId: %s", listCode.get(0));
            analysisEventReport.Z(listCode.get(0));
        }
        if (context != null) {
            com.huawei.openalliance.ad.ipc.g.V(context).Code(com.huawei.openalliance.ad.ppskit.ez.f15641aa, com.huawei.openalliance.ad.utils.aa.V(analysisEventReport), null, null);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Code(Context context, AdContentData adContentData, int i10) {
        if (context == null) {
            return;
        }
        AnalysisEventReport analysisEventReport = new AnalysisEventReport();
        analysisEventReport.Code(adContentData);
        analysisEventReport.Code(i10);
        if (adContentData != null) {
            analysisEventReport.S(adContentData.aD());
            analysisEventReport.F(adContentData.D());
            analysisEventReport.C(adContentData.L());
            analysisEventReport.I(adContentData.aE());
        }
        com.huawei.openalliance.ad.ipc.g.V(context).Code(com.huawei.openalliance.ad.ppskit.ez.ay, com.huawei.openalliance.ad.utils.aa.V(analysisEventReport), null, null);
    }

    private void Code(kc kcVar, AdContentData adContentData, ka kaVar) {
        if (adContentData == null || kcVar == null || this.f12799h == null) {
            ex.I("AdMediator", "there is no splash ad or adView is null");
            return;
        }
        ex.V("AdMediator", "initOmsdkResource");
        this.f12799h.Code(this.f12798e, adContentData, kaVar, true);
        kcVar.Code(this.f12799h);
    }

    private void Code(AdSlotParam adSlotParam, SplashAdReqParam splashAdReqParam) {
        com.huawei.openalliance.ad.utils.g.Code(new AnonymousClass4(adSlotParam, splashAdReqParam), com.huawei.openalliance.ad.utils.g.a.SPLASH_NET, false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Code(final AdContentData adContentData, final int i10) {
        if (adContentData != null) {
            ex.V("AdMediator", "use spare ad");
            this.S = true;
            this.f12812w = adContentData.K();
            this.F = System.currentTimeMillis();
            S(i10);
            adContentData.S(true);
            com.huawei.openalliance.ad.utils.g.I(new Runnable() { // from class: com.huawei.hms.ads.fo.6
                @Override // java.lang.Runnable
                public void run() {
                    fo foVar = fo.this;
                    foVar.Code(foVar.f12798e, adContentData, i10);
                }
            });
            I(adContentData);
        }
    }

    private void Code(Long l10, int i10, boolean z10) {
        Code(l10 != null ? Long.valueOf(System.currentTimeMillis() - l10.longValue()) : null, (Integer) 100, Integer.valueOf(i10), z10);
    }

    private void F(int i10) {
        if (this.L != null) {
            Code(this.f12798e, i10, this.f12812w, d(), this.L);
            com.huawei.openalliance.ad.inter.listeners.b bVar = this.j;
            if (bVar instanceof com.huawei.openalliance.ad.inter.listeners.m) {
                bVar.Code(-6);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void S(int i10) {
        int i11;
        if (i10 == -6) {
            i11 = i10;
            Code(this.f12798e, i11, this.f12812w, d(), this.L);
        } else {
            i11 = i10;
            Code(this.f12798e, i11, this.f12812w, d(), this.B);
        }
        B(i11);
    }

    private void S(AdContentData adContentData) {
        if (this.f12799h == null) {
            return;
        }
        if (adContentData != null && adContentData.k() == 9) {
            this.f12799h.Code(hz.Code(0.0f, true, hy.STANDALONE));
        } else if (adContentData != null) {
            if (adContentData.k() == 4 || adContentData.k() == 2) {
                this.f12799h.L();
            }
        }
    }

    private void V(boolean z10) {
        this.f12807q = z10;
    }

    private void n() {
        com.huawei.openalliance.ad.utils.g.I(new Runnable() { // from class: com.huawei.hms.ads.fo.1
            @Override // java.lang.Runnable
            public void run() {
                try {
                    fo foVar = fo.this;
                    foVar.G = new jn(foVar.f12798e);
                    fo.this.G.Code();
                    d dVarV = g.V();
                    if (dVarV != null) {
                        dVarV.Code(fo.this.f12796c, (Bundle) null);
                    }
                } catch (Throwable th2) {
                    ex.V("AdMediator", "inform err: %s", th2.getClass().getSimpleName());
                }
            }
        });
    }

    private String o() {
        return com.huawei.openalliance.ad.utils.bb.Code(g());
    }

    private void p() {
        long jCode = this.f12814y;
        if (jCode <= 0) {
            jCode = com.huawei.openalliance.ad.utils.w.Code();
        }
        this.B.Z(jCode);
    }

    private void q() {
        CountDownTimer countDownTimer = new CountDownTimer(2000L, 500L) { // from class: com.huawei.hms.ads.fo.7
            @Override // android.os.CountDownTimer
            public void onFinish() {
                ex.V("AdMediator", "onFinish");
                fo foVar = fo.this;
                if (foVar.Z != com.huawei.openalliance.ad.constant.b.LOADED) {
                    foVar.I(-10);
                    fo.this.m();
                }
            }

            @Override // android.os.CountDownTimer
            public void onTick(long j) {
                ex.Code("AdMediator", "onTick = %s", Long.valueOf(j));
            }
        };
        this.f12811v = countDownTimer;
        countDownTimer.start();
    }

    private boolean r() {
        return this.f12807q;
    }

    private void s() {
        ex.Code("AdMediator", "onAdEnd");
        try {
            if (this.E) {
                ex.V("AdMediator", "already end");
                return;
            }
            ex.V("AdMediator", "onAdEnd");
            this.E = true;
            jn jnVar = this.G;
            if (jnVar != null) {
                jnVar.V();
            }
            d dVarV = g.V();
            if (dVarV != null) {
                dVarV.V(this.f12796c, (Bundle) null);
            }
        } catch (Throwable th2) {
            ex.V("AdMediator", "end err: %s", th2.getClass().getSimpleName());
        }
    }

    @Override // com.huawei.hms.ads.fs
    public void B() {
        Code(10, "onWhyThisAd hasShowFinish", Long.valueOf(this.F));
        kc kcVarH = h();
        if (kcVarH != null) {
            kcVarH.F();
        }
    }

    public void B(int i10) {
        this.f12805o = true;
        this.f12794a.I(i10);
        B(this.B);
    }

    @Override // com.huawei.hms.ads.fs
    public void C() {
        Code(11, "feedback hasShowFinish", Long.valueOf(this.F));
        kc kcVarH = h();
        if (kcVarH != null) {
            kcVarH.D();
        }
    }

    @Override // com.huawei.hms.ads.fs
    public void C(int i10) {
        ka kaVarG = g();
        if (kaVarG != null) {
            kaVarG.I(i10);
        }
    }

    public kc Code(AdContentData adContentData, ka kaVar) {
        if (adContentData == null) {
            return null;
        }
        kc kcVarV = kaVar.V(adContentData.k());
        if (kcVarV != null) {
            kcVarV.setAdContent(adContentData);
            kcVarV.setAdMediator(this);
            if (adContentData.k() == 2 || adContentData.k() == 4) {
                kcVarV.setDisplayDuration((adContentData.aq() > 0 ? adContentData.aq() : 0) + (adContentData.ar() >= 2000 ? adContentData.ar() : this.C.V()));
            }
            Code(kcVarV, adContentData, kaVar);
        }
        return kcVarV;
    }

    @Override // com.huawei.hms.ads.fs
    public void Code(int i10) {
        this.f12815z = i10;
    }

    @Override // com.huawei.hms.ads.fs
    public void Code(int i10, int i11) {
        kc kcVarH = h();
        if (kcVarH != null) {
            kcVarH.Code(i10, i11);
        }
        if (this.A) {
            return;
        }
        this.A = true;
        com.huawei.openalliance.ad.utils.ba.V(this.f12798e);
        jh.Code(this.f12798e, this.B, i10, i11, (List<String>) null);
        Code(Long.valueOf(this.F), 3, false);
        a();
    }

    @Override // com.huawei.hms.ads.fs
    public void Code(long j) {
        this.f12814y = j;
    }

    @Override // com.huawei.hms.ads.fs
    public void Code(RewardVerifyConfig rewardVerifyConfig) {
        this.f12795b = rewardVerifyConfig;
    }

    @Override // com.huawei.hms.ads.fs
    public void Code(SplashAdDisplayListener splashAdDisplayListener) {
        this.u = splashAdDisplayListener;
    }

    @Override // com.huawei.hms.ads.fs
    public void Code(SplashView.SplashAdLoadListener splashAdLoadListener) {
        this.f12801k = splashAdLoadListener;
    }

    @Override // com.huawei.hms.ads.fs
    public void Code(final AdContentData adContentData) {
        com.huawei.openalliance.ad.utils.g.Code(new Runnable() { // from class: com.huawei.hms.ads.fo.3
            @Override // java.lang.Runnable
            public void run() {
                fo.this.C(adContentData);
            }
        });
        ka kaVarG = g();
        if (kaVarG != null) {
            int iB = adContentData.b();
            kaVarG.Code(adContentData.b(), adContentData.aD() == null);
            kaVarG.V();
            if (adContentData.aD() == null) {
                kaVarG.Code(adContentData, this.C.F());
                kaVarG.Code(jf.C(adContentData.u()), jf.S(adContentData.u()), adContentData.au(), 1 == iB, kaVarG.Code(adContentData));
            }
        }
        this.Z = com.huawei.openalliance.ad.constant.b.LOADED;
        CountDownTimer countDownTimer = this.f12811v;
        if (countDownTimer != null) {
            countDownTimer.cancel();
        }
        ex.V("AdMediator", "ad loaded");
        this.F = System.currentTimeMillis();
        com.huawei.openalliance.ad.inter.listeners.b bVar = this.j;
        if (bVar != null) {
            bVar.Code();
        }
        if (this.f12801k != null) {
        }
        p();
        L();
        if (!this.C.k()) {
            Code((Long) null, (Integer) null, (Integer) null, false);
        }
        B(200);
    }

    @Override // com.huawei.hms.ads.fs
    public void Code(AdContentData adContentData, long j, int i10) {
        s();
        if (!this.C.k()) {
            ex.I("AdMediator", "onAdShowEnd - use old adshow event");
            return;
        }
        ex.V("AdMediator", "onAdShowEnd duration: %d showRatio: %d", Long.valueOf(j), Integer.valueOf(i10));
        jh.Code(this.f12798e, adContentData, j, i10);
        if (adContentData == null) {
            ex.I("AdMediator", "onAdShowEnd - content record is null");
            return;
        }
        MetaData metaDataS = adContentData.S();
        if (metaDataS == null) {
            ex.I("AdMediator", "onAdShowEnd - metaData is null");
        } else if (j < metaDataS.S() || i10 < metaDataS.F()) {
            ex.I("AdMediator", "duration or show ratio is invalid for showId %s", adContentData.F());
        } else {
            Code(Long.valueOf(j), Integer.valueOf(i10), (Integer) null, false);
        }
    }

    @Override // com.huawei.hms.ads.fs
    public void Code(com.huawei.openalliance.ad.inter.listeners.a aVar) {
        this.f12810t = aVar;
    }

    @Override // com.huawei.hms.ads.fs
    public void Code(com.huawei.openalliance.ad.inter.listeners.b bVar) {
        this.j = bVar;
    }

    public void Code(Long l10, Integer num, Integer num2, boolean z10) {
        AdContentData adContentData = this.B;
        boolean zCode = c.Code(adContentData != null ? adContentData.V() : null, num2);
        if (r() && (!zCode || Code())) {
            ex.I("AdMediator", "show event already reported before, ignore this");
            return;
        }
        String strO = o();
        AdContentData adContentData2 = this.B;
        if (adContentData2 != null) {
            ex.Code("AdMediator", "slotId: %s, contentId: %s, slot pos: %s", adContentData2.D(), this.B.L(), strO);
        }
        jg.a aVar = new jg.a();
        if (z10) {
            aVar.V(Long.valueOf(com.huawei.openalliance.ad.utils.w.Code()));
        }
        if (!com.huawei.openalliance.ad.utils.ax.Code(strO)) {
            aVar.I(strO);
        }
        aVar.Code(l10).Code(num).V(num2).Code(com.huawei.openalliance.ad.utils.b.Code(g()));
        jh.Code(this.f12798e, this.B, aVar.Code());
        if (zCode) {
            Code(true);
        }
        if (r()) {
            return;
        }
        V(true);
        com.huawei.openalliance.ad.inter.listeners.a aVar2 = this.f12810t;
        if (aVar2 != null) {
            aVar2.Code();
        }
        if (this.u != null) {
        }
        ha haVar = this.f12799h;
        if (haVar != null) {
            haVar.D();
        }
    }

    public void Code(boolean z10) {
        this.f12808r = z10;
    }

    public boolean Code() {
        return this.f12808r;
    }

    @Override // com.huawei.hms.ads.fs
    public boolean Code(int i10, int i11, AdContentData adContentData, Long l10, MaterialClickInfo materialClickInfo, int i12) {
        boolean z10;
        ex.V("AdMediator", "onTouch");
        Context context = g() instanceof View ? ((View) g()).getContext() : this.f12798e;
        com.huawei.openalliance.ad.uriaction.q qVarCode = com.huawei.openalliance.ad.uriaction.r.Code(context, adContentData, new HashMap(0));
        if (qVarCode instanceof com.huawei.openalliance.ad.uriaction.e) {
            qVarCode.Code(new jq() { // from class: com.huawei.hms.ads.fo.9
            });
        }
        if (qVarCode.Code()) {
            if (18 == i12 && (context instanceof Activity)) {
                ((Activity) context).overridePendingTransition(R.anim.hiad_open, R.anim.hiad_close);
            }
            Code(i10, i11, qVarCode, l10, materialClickInfo, i12);
            z10 = true;
        } else {
            z10 = false;
        }
        com.huawei.openalliance.ad.inter.d.Code(this.f12798e).Code(false);
        return z10;
    }

    public void D() {
        Context context = this.f12798e;
        if (context != null) {
            com.huawei.openalliance.ad.ipc.g.V(context).Code(com.huawei.openalliance.ad.ppskit.ez.f15658l, null, null, null);
        }
    }

    @Override // com.huawei.hms.ads.fs
    public void F() {
        this.f12794a.I(this.f12813x, System.currentTimeMillis());
    }

    public com.huawei.openalliance.ad.inter.listeners.b I() {
        return this.j;
    }

    @Override // com.huawei.hms.ads.fs
    public void I(int i10) {
        ex.V("AdMediator", "ad failed:" + i10);
        if (this.f12804n) {
            ex.V("AdMediator", "ad is already failed");
            return;
        }
        this.f12804n = true;
        this.F = System.currentTimeMillis();
        com.huawei.openalliance.ad.inter.listeners.b bVar = this.j;
        if (bVar != null) {
            bVar.Code(i10);
        }
        SplashView.SplashAdLoadListener splashAdLoadListener = this.f12801k;
        if (splashAdLoadListener != null) {
            splashAdLoadListener.onAdFailedToLoad(ci.Code(i10));
        }
        com.huawei.openalliance.ad.utils.ba.V(this.f12798e);
        s();
        S(i10);
    }

    public abstract void I(AdContentData adContentData);

    @Override // com.huawei.hms.ads.fs
    public void L() {
        if (this.f12809s) {
            return;
        }
        this.f12809s = true;
        jh.Code(this.f12798e, this.B);
        ha haVar = this.f12799h;
        if (haVar != null) {
            haVar.L();
        }
    }

    public void S() {
        com.huawei.openalliance.ad.inter.listeners.a aVar = this.f12810t;
        if (aVar != null) {
            aVar.V();
        }
        if (this.u != null) {
        }
        com.huawei.openalliance.ad.utils.ba.V(this.f12798e);
    }

    @Override // com.huawei.hms.ads.fs
    public com.huawei.openalliance.ad.constant.b V() {
        return this.Z;
    }

    @Override // com.huawei.hms.ads.fs
    public void V(int i10) {
        Context context;
        ex.V("AdMediator", "toShowSpare");
        if (!this.B.ap() && (context = this.f12798e) != null) {
            com.huawei.openalliance.ad.ipc.g.V(context).Code(com.huawei.openalliance.ad.ppskit.ez.ax, String.valueOf(this.C.I()), new AnonymousClass2(i10), String.class);
        } else {
            I(i10);
            m();
        }
    }

    @Override // com.huawei.hms.ads.fs
    public void V(long j) {
        this.f12813x = j;
    }

    public boolean V(AdContentData adContentData) {
        ex.V("AdMediator", "showAdContent");
        if (this.f12795b != null) {
            ex.V("AdMediator", "set verifyConfig.");
            adContentData.q(this.f12795b.getData());
            adContentData.r(this.f12795b.getUserId());
        }
        this.D = true;
        ka kaVarG = g();
        if (kaVarG == null) {
            return false;
        }
        ex.V("AdMediator", "showAdContent, getTemplateIdV3 = %s", adContentData.aD());
        if (adContentData.aD() == null) {
            this.I = null;
            kc kcVarCode = Code(adContentData, kaVarG);
            if (kcVarCode == null) {
                return false;
            }
            ha haVar = this.f12799h;
            if (haVar != null) {
                haVar.Z();
            }
            S(adContentData);
            kaVarG.Code(kcVarCode, kaVarG.Code(adContentData));
            kcVarCode.V();
            this.I = new WeakReference<>(kcVarCode);
        } else {
            if (!(kaVarG instanceof PPSSplashView)) {
                ex.I("AdMediator", "not PPSSplashView");
                return false;
            }
            IRemoteCreator iRemoteCreatorCode = g.Code(this.f12798e);
            if (iRemoteCreatorCode == null) {
                ex.V("AdMediator", "Creator is null");
                return false;
            }
            cg cgVar = new cg(kaVarG.getContext(), this, adContentData);
            Bundle bundle = new Bundle();
            bundle.putInt("audioFocusType", kaVarG.getAudioFocusType());
            PPSSplashView pPSSplashView = (PPSSplashView) kaVarG;
            bundle.putInt(com.huawei.openalliance.ad.constant.bk.f.S, pPSSplashView.getMediaNameResId());
            bundle.putInt(com.huawei.openalliance.ad.constant.bk.f.C, pPSSplashView.getLogoResId());
            bundle.putString("content", this.f12797d);
            AdSlotParam adSlotParamB = b();
            if (adSlotParamB != null) {
                bundle.putInt("orientation", adSlotParamB.V());
                bundle.putInt(com.huawei.openalliance.ad.constant.bk.f.B, adSlotParamB.f() != null ? adSlotParamB.f().intValue() : 1);
            }
            try {
                View view = (View) ObjectWrapper.unwrap(iRemoteCreatorCode.newSplashTemplateView(bundle, cgVar));
                if (view == null) {
                    ex.I("AdMediator", "templateView is null;");
                    return false;
                }
                this.f12799h = null;
                kaVarG.Code(view);
                iRemoteCreatorCode.bindData(ObjectWrapper.wrap(view), this.f12797d);
                q();
            } catch (Throwable th2) {
                ex.I("AdMediator", "create splashTemplateView err: %s", th2.getClass().getSimpleName());
                return false;
            }
        }
        return true;
    }

    public int Z() {
        return this.f12815z;
    }

    public void Z(int i10) {
        F(i10);
    }

    @Override // com.huawei.hms.ads.fs
    public void Z(AdContentData adContentData) {
        final String string;
        if (adContentData == null) {
            return;
        }
        try {
            if (com.huawei.openalliance.ad.utils.w.I() || com.huawei.openalliance.ad.utils.w.L(this.f12798e)) {
                JSONObject jSONObject = new JSONObject();
                jSONObject.put("content_id", adContentData.L());
                jSONObject.put("templateId", adContentData.aD());
                jSONObject.put("slotid", adContentData.D());
                jSONObject.put("apiVer", adContentData.aE());
                string = jSONObject.toString();
            } else {
                string = adContentData.L();
            }
            com.huawei.openalliance.ad.utils.g.Code(new Runnable() { // from class: com.huawei.hms.ads.fo.8
                @Override // java.lang.Runnable
                public void run() {
                    com.huawei.openalliance.ad.utils.g.I(new Runnable() { // from class: com.huawei.hms.ads.fo.8.1
                        @Override // java.lang.Runnable
                        public void run() {
                            com.huawei.openalliance.ad.ipc.g.V(fo.this.f12798e).Code("delContentById", string, null, null);
                        }
                    });
                }
            });
        } catch (Throwable th2) {
            ex.V("AdMediator", "onMaterialLoadFailed err: %s", th2.getClass().getSimpleName());
        }
    }

    @Override // com.huawei.hms.ads.fs
    public void a() {
        ex.V("AdMediator", "notifyAdDismissed");
        if (this.f12803m) {
            ex.V("AdMediator", "ad already dismissed");
            return;
        }
        this.f12803m = true;
        com.huawei.openalliance.ad.inter.listeners.b bVar = this.j;
        if (bVar != null) {
            bVar.V();
        }
        SplashView.SplashAdLoadListener splashAdLoadListener = this.f12801k;
        if (splashAdLoadListener != null) {
            splashAdLoadListener.onAdDismissed();
        }
        AdContentData adContentData = this.B;
        if (adContentData != null && adContentData.aE() != 3) {
            jk.Code(this.f12798e).Code(this.B, -10);
        }
        kc kcVarH = h();
        if (kcVarH != null) {
            kcVarH.destroyView();
        }
    }

    public AdSlotParam b() {
        ka kaVarG = g();
        if (kaVarG == null) {
            return null;
        }
        AdSlotParam adSlotParam = kaVarG.getAdSlotParam();
        if (adSlotParam != null) {
            this.f12794a.Code(adSlotParam.Code());
        }
        return adSlotParam;
    }

    public void c() {
        AdSlotParam adSlotParamB = b();
        if (adSlotParamB == null) {
            I((AdContentData) null);
            return;
        }
        Context context = this.f12798e;
        adSlotParamB.I(context != null ? com.huawei.openalliance.ad.inter.g.Code(context).I() : null);
        SplashAdReqParam splashAdReqParam = new SplashAdReqParam();
        splashAdReqParam.Code(d());
        splashAdReqParam.Code(this.f12813x);
        String strB = com.huawei.openalliance.ad.utils.w.B();
        this.f12812w = strB;
        adSlotParamB.V(strB);
        adSlotParamB.Code(this.f12796c);
        Code(adSlotParamB, splashAdReqParam);
    }

    public abstract String d();

    public void e() {
        int iA = this.C.a();
        ex.V("AdMediator", "startAdLoadTimeoutTask - max load time: %d", Integer.valueOf(iA));
        com.huawei.openalliance.ad.utils.bd.Code(new AnonymousClass5(), this.f12806p, iA);
    }

    public void f() {
        a();
    }

    public ka g() {
        return this.f12800i.get();
    }

    public kc h() {
        WeakReference<kc> weakReference = this.I;
        if (weakReference == null) {
            return null;
        }
        return weakReference.get();
    }

    @Override // com.huawei.hms.ads.fs
    public void j() {
        ex.V("AdMediator", "onDisplayTimeUp hasShowFinish: %s", Boolean.valueOf(this.A));
        if (this.A) {
            return;
        }
        this.A = true;
        com.huawei.openalliance.ad.utils.ba.V(this.f12798e);
        a();
    }

    @Override // com.huawei.hms.ads.fs
    public String k() {
        AdContentData adContentData = this.B;
        if (adContentData != null) {
            return adContentData.Y();
        }
        return null;
    }
}
