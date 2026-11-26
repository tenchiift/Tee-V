package com.huawei.hms.ads;

/* JADX INFO: loaded from: classes3.dex */
public abstract class dh {
    private static final byte[] I = new byte[0];
    private static com.huawei.openalliance.ad.inter.data.m V;

    public static com.huawei.openalliance.ad.inter.data.m Code() {
        com.huawei.openalliance.ad.inter.data.m mVar;
        synchronized (I) {
            mVar = V;
        }
        return mVar;
    }

    public static void Code(com.huawei.openalliance.ad.inter.data.m mVar) {
        synchronized (I) {
            try {
                if (mVar == null) {
                    ex.Code("GlobalDataShare", "set native ad null");
                    V = null;
                } else {
                    V = mVar;
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }
}
