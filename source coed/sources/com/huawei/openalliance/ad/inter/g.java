package com.huawei.openalliance.ad.inter;

import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import com.huawei.hms.ads.cj;
import com.huawei.hms.ads.cl;
import com.huawei.hms.ads.ec;
import com.huawei.hms.ads.ex;
import com.huawei.openalliance.ad.beans.parameter.AdSlotParam;
import com.huawei.openalliance.ad.ppskit.ez;
import com.huawei.openalliance.ad.utils.aa;
import com.huawei.openalliance.ad.utils.af;

/* JADX INFO: loaded from: classes3.dex */
public final class g implements h {
    private static final byte[] I = new byte[0];
    private static g V;
    private ec B;
    private AdSlotParam C;
    private com.huawei.openalliance.ad.inter.listeners.f F;
    private Integer S = null;
    private Context Z;

    private g(Context context) {
        this.Z = context.getApplicationContext();
        this.B = ec.Code(context);
        if (cl.V(this.Z)) {
            IntentFilter intentFilter = new IntentFilter("com.huawei.hms.EXSPLASH_START_LINKED");
            Intent intentRegisterReceiver = this.Z.registerReceiver(null, intentFilter, "com.huawei.permission.app.DOWNLOAD", null);
            if (intentRegisterReceiver != null && intentRegisterReceiver.getAction() != null && intentRegisterReceiver.getAction().equals("com.huawei.hms.EXSPLASH_START_LINKED")) {
                new c(this.Z).onReceive(this.Z, intentRegisterReceiver);
            }
            this.Z.registerReceiver(new c(this.Z), intentFilter, "com.huawei.permission.app.DOWNLOAD", null);
            d.Code(this.Z).V();
        }
    }

    public static h Code(Context context) {
        return I(context);
    }

    private static h I(Context context) {
        g gVar;
        synchronized (I) {
            try {
                if (V == null) {
                    V = new g(context);
                }
                gVar = V;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return gVar;
    }

    @Override // com.huawei.openalliance.ad.inter.h
    public com.huawei.openalliance.ad.inter.listeners.f C() {
        return this.F;
    }

    @Override // com.huawei.openalliance.ad.inter.h
    public void C(int i10) {
        if (1 == i10 || 2 == i10) {
            ec.Code(this.Z).S(i10);
        }
    }

    @Override // com.huawei.openalliance.ad.inter.h
    public void Code() {
        Z(this.C);
    }

    @Override // com.huawei.openalliance.ad.inter.h
    public Integer I() {
        return this.S;
    }

    public void I(AdSlotParam adSlotParam) {
        if (adSlotParam != null) {
            this.C = adSlotParam.g();
        }
    }

    public void Z(final AdSlotParam adSlotParam) {
        ex.V("HiAdSplash", "preloadAd request");
        if (adSlotParam != null) {
            ex.V("HiAdSplash", "request preload splash ad");
            com.huawei.openalliance.ad.utils.g.V(new Runnable() { // from class: com.huawei.openalliance.ad.inter.g.2
                @Override // java.lang.Runnable
                public void run() {
                    adSlotParam.Code(true);
                    adSlotParam.I(g.this.S);
                    AdSlotParam adSlotParam2 = adSlotParam;
                    adSlotParam2.Code(cj.Code(adSlotParam2.B()));
                    if (cl.Code(g.this.Z).V()) {
                        adSlotParam.I(com.huawei.openalliance.ad.utils.a.Code(g.this.Z));
                    }
                    adSlotParam.a(com.huawei.openalliance.ad.utils.d.d(g.this.Z));
                    adSlotParam.Z(com.huawei.hms.ads.g.Code());
                    com.huawei.openalliance.ad.ipc.g.V(g.this.Z).Code(ez.f15655h, aa.V(adSlotParam), null, null);
                }
            });
            af.Code(this.Z, adSlotParam.B());
        }
    }
}
