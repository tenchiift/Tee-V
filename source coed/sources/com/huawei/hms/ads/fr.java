package com.huawei.hms.ads;

import android.content.Context;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.ipc.CallResult;
import com.huawei.openalliance.ad.ipc.RemoteCallResultCallback;

/* JADX INFO: loaded from: classes3.dex */
public class fr extends fo {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    boolean f12816f;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final int f12817h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private boolean f12818i;
    private boolean j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private boolean f12819k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private boolean f12820l;

    public fr(ka kaVar) {
        super(kaVar);
        this.f12817h = hashCode();
        this.f12818i = false;
        this.j = false;
        this.f12816f = false;
        this.f12819k = false;
        this.f12820l = false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void p() {
        Context context;
        ex.V("RealtimeAdMediator", "doOnShowSloganEnd");
        this.j = true;
        if (this.f12819k) {
            ex.V("RealtimeAdMediator", "Ad fails to display or loading timeout, ad dismiss");
            I(499);
            a();
        } else {
            if (this.f12816f) {
                return;
            }
            ex.V(o(), "doOnShowSloganEnd Ad has been loaded, but not shown yet");
            if (this.f12820l && (context = this.f12798e) != null) {
                com.huawei.openalliance.ad.ipc.g.V(context).Code(com.huawei.openalliance.ad.ppskit.ez.aA, String.valueOf(this.C.I()), new RemoteCallResultCallback<AdContentData>() { // from class: com.huawei.hms.ads.fr.3
                    @Override // com.huawei.openalliance.ad.ipc.RemoteCallResultCallback
                    public void onRemoteCallResult(String str, final CallResult<AdContentData> callResult) {
                        com.huawei.openalliance.ad.utils.bd.Code(new Runnable() { // from class: com.huawei.hms.ads.fr.3.1
                            @Override // java.lang.Runnable
                            public void run() {
                                fr.this.B = (AdContentData) callResult.getData();
                                fr frVar = fr.this;
                                AdContentData adContentData = frVar.B;
                                String strO = frVar.o();
                                if (adContentData == null) {
                                    ex.V(strO, "linked loaded, do not call play");
                                    fr.this.I(-6);
                                    fr.this.a();
                                } else {
                                    ex.V(strO, "linked loaded, display normal when slogan ends");
                                    fr frVar2 = fr.this;
                                    frVar2.I(frVar2.B);
                                    fr.this.Z(com.huawei.openalliance.ad.constant.ag.f13157ah);
                                }
                            }
                        });
                    }
                }, AdContentData.class);
            } else if (this.B != null) {
                ex.V(o(), "show splash");
                I(this.B);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void q() {
        AdContentData adContentData;
        ex.V("RealtimeAdMediator", "doOnReachMinSloganShowTime");
        this.f12818i = true;
        if (!this.f12816f && (adContentData = this.B) != null) {
            I(adContentData);
            return;
        }
        ex.V("RealtimeAdMediator", "doOnReachMinSloganShowTime adFailToDisplay: %s", Boolean.valueOf(this.f12819k));
        if (this.f12819k) {
            ex.V("RealtimeAdMediator", "ad fail to load when reach min slogan show time");
            I(499);
            a();
        }
    }

    @Override // com.huawei.hms.ads.fo
    public void I(AdContentData adContentData) {
        ex.V("RealtimeAdMediator", "on content loaded");
        this.B = adContentData;
        if (adContentData == null) {
            I(494);
            m();
            return;
        }
        ka kaVarG = g();
        if (kaVarG == null) {
            I(497);
            m();
            return;
        }
        dd ddVar = new dd(kaVarG.getContext());
        if (ddVar.Code()) {
            I(496);
            m();
            return;
        }
        if (this.B.k() != 12) {
            if (!this.f12818i && !this.j) {
                ex.V("RealtimeAdMediator", "slogan hasn't reach min show time or end, show ad later");
                return;
            }
            if (ddVar.Code()) {
                I(496);
                m();
                return;
            }
            boolean zV = V(this.B);
            this.f12816f = true;
            if (zV) {
                return;
            }
            V(497);
            return;
        }
        if (Z() == 1 && (I() instanceof com.huawei.openalliance.ad.inter.listeners.m)) {
            ex.V("RealtimeAdMediator", "on linked loaded, sloganShowEnd:" + this.j);
            if (!this.j) {
                com.huawei.openalliance.ad.inter.listeners.m mVar = (com.huawei.openalliance.ad.inter.listeners.m) I();
                com.huawei.openalliance.ad.inter.data.l lVarCode = ji.Code(this.B);
                ex.V(o(), "on content loaded, linkedAd loaded. ");
                this.F = System.currentTimeMillis();
                mVar.Code(lVarCode);
                this.L = this.B;
                this.f12820l = true;
                B(200);
                return;
            }
        }
        com.huawei.openalliance.ad.utils.bd.Code(new Runnable() { // from class: com.huawei.hms.ads.fr.4
            @Override // java.lang.Runnable
            public void run() {
                fr.this.I(1200);
                fr.this.m();
            }
        });
    }

    @Override // com.huawei.hms.ads.fo
    public String d() {
        return String.valueOf(2);
    }

    @Override // com.huawei.hms.ads.fs
    public void l() {
        ex.V("RealtimeAdMediator", "start");
        ka kaVarG = g();
        if (kaVarG == null) {
            I(-4);
            a();
        } else {
            c();
            com.huawei.openalliance.ad.utils.g.Code(new Runnable() { // from class: com.huawei.hms.ads.fr.1
                @Override // java.lang.Runnable
                public void run() {
                    fr.this.D();
                }
            });
            kaVarG.Code(new ko() { // from class: com.huawei.hms.ads.fr.2
                @Override // com.huawei.hms.ads.ko
                public void Code() {
                    com.huawei.openalliance.ad.utils.bd.Code(new Runnable() { // from class: com.huawei.hms.ads.fr.2.1
                        @Override // java.lang.Runnable
                        public void run() {
                            fr.this.q();
                        }
                    });
                }

                @Override // com.huawei.hms.ads.ko
                public void V() {
                    com.huawei.openalliance.ad.utils.bd.Code(new Runnable() { // from class: com.huawei.hms.ads.fr.2.2
                        @Override // java.lang.Runnable
                        public void run() {
                            fr.this.p();
                        }
                    });
                }
            });
            e();
        }
    }

    @Override // com.huawei.hms.ads.fs
    public void m() {
        ex.V("RealtimeAdMediator", "onAdFailToDisplay - reachMinSloganShowTime: %s sloganShowEnd: %s", Boolean.valueOf(this.f12818i), Boolean.valueOf(this.j));
        this.f12819k = true;
        if (this.f12818i || this.j) {
            a();
        }
    }

    public String o() {
        return "RealtimeAdMediator" + this.f12817h;
    }
}
