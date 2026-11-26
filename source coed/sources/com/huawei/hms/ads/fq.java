package com.huawei.hms.ads;

import android.content.Context;
import com.huawei.openalliance.ad.beans.parameter.AdSlotParam;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.ipc.CallResult;
import java.util.concurrent.Callable;

/* JADX INFO: loaded from: classes3.dex */
public class fq extends fo {
    public fq(ka kaVar) {
        super(kaVar);
    }

    private void n() {
        com.huawei.openalliance.ad.utils.bd.Code(new Runnable() { // from class: com.huawei.hms.ads.fq.3
            @Override // java.lang.Runnable
            public void run() {
                fq.this.c();
            }
        }, 2000L);
    }

    @Override // com.huawei.hms.ads.fo
    public void I(AdContentData adContentData) {
    }

    @Override // com.huawei.hms.ads.fo
    public String d() {
        return String.valueOf(1);
    }

    @Override // com.huawei.hms.ads.fs
    public void l() {
        ex.V("CacheAdMediator", "start");
        ka kaVarG = g();
        if (kaVarG == null) {
            I(-4);
            a();
            return;
        }
        AdContentData adContentData = this.C.Z() != 0 ? (AdContentData) com.huawei.openalliance.ad.utils.az.Code(new Callable<AdContentData>() { // from class: com.huawei.hms.ads.fq.1
            @Override // java.util.concurrent.Callable
            /* JADX INFO: renamed from: Code, reason: merged with bridge method [inline-methods] */
            public AdContentData call() {
                Context context;
                AdSlotParam adSlotParamB = fq.this.b();
                if (adSlotParamB == null || (context = fq.this.f12798e) == null) {
                    ex.I("CacheAdMediator", "adslot is null");
                    return null;
                }
                CallResult callResultCode = com.huawei.openalliance.ad.ipc.b.Code(context).Code(com.huawei.openalliance.ad.ppskit.ez.j, com.huawei.openalliance.ad.utils.aa.V(adSlotParamB), String.class);
                fq.this.f12797d = (String) callResultCode.getData();
                return (AdContentData) com.huawei.openalliance.ad.utils.aa.V((String) callResultCode.getData(), AdContentData.class, new Class[0]);
            }
        }, null) : null;
        this.B = adContentData;
        this.S = true;
        if (adContentData == null) {
            ex.V("CacheAdMediator", "show sloganView");
            kaVarG.Code(new ko() { // from class: com.huawei.hms.ads.fq.2
                @Override // com.huawei.hms.ads.ko
                public void Code() {
                    ex.V("CacheAdMediator", "on Slogan Reach Min Show Time");
                }

                @Override // com.huawei.hms.ads.ko
                public void V() {
                    ex.V("CacheAdMediator", "on Slogan Show End");
                    com.huawei.openalliance.ad.utils.bd.Code(new Runnable() { // from class: com.huawei.hms.ads.fq.2.1
                        @Override // java.lang.Runnable
                        public void run() {
                            fq.this.I(498);
                            fq.this.a();
                        }
                    });
                }
            });
        } else {
            if (adContentData.k() == 12) {
                if (Z() != 1 || !(I() instanceof com.huawei.openalliance.ad.inter.listeners.m)) {
                    I(1200);
                    m();
                    n();
                    return;
                }
                com.huawei.openalliance.ad.inter.listeners.m mVar = (com.huawei.openalliance.ad.inter.listeners.m) I();
                com.huawei.openalliance.ad.inter.data.l lVarCode = ji.Code(adContentData);
                ex.V("CacheAdMediator", "on content find, linkedAd loaded. ");
                this.F = System.currentTimeMillis();
                mVar.Code(lVarCode);
                this.L = adContentData;
                n();
                B(200);
                return;
            }
            if (!V(adContentData)) {
                I(497);
                m();
            }
        }
        n();
    }

    @Override // com.huawei.hms.ads.fs
    public void m() {
        ex.V("CacheAdMediator", "onAdFailToDisplay");
        a();
    }
}
