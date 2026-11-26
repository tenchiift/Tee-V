package com.huawei.hms.ads;

import android.content.Context;

/* JADX INFO: loaded from: classes3.dex */
public class cq extends cn {
    private static cw I;
    private static final byte[] Z = new byte[0];
    private com.huawei.openalliance.ad.utils.k B;

    private cq(Context context) {
        super(context);
        this.B = new com.huawei.openalliance.ad.utils.k(context);
    }

    private static cw I(Context context) {
        cw cwVar;
        synchronized (Z) {
            try {
                if (I == null) {
                    I = new cq(context);
                }
                cwVar = I;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return cwVar;
    }

    public static cw V(Context context) {
        return I(context);
    }

    @Override // com.huawei.hms.ads.cn, com.huawei.hms.ads.cw
    public boolean Code() {
        return "CN".equalsIgnoreCase(this.B.Code());
    }

    @Override // com.huawei.hms.ads.cn, com.huawei.hms.ads.cw
    public boolean I() {
        return false;
    }

    @Override // com.huawei.hms.ads.cn, com.huawei.hms.ads.cw
    public boolean V() {
        return Code();
    }
}
