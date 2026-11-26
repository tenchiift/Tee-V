package com.huawei.hms.ads;

/* JADX INFO: loaded from: classes3.dex */
public abstract class dg {
    private static final byte[] I = new byte[0];
    private static com.huawei.openalliance.ad.inter.data.i V;

    public static com.huawei.openalliance.ad.inter.data.i Code() {
        com.huawei.openalliance.ad.inter.data.i iVar;
        synchronized (I) {
            iVar = V;
        }
        return iVar;
    }

    public static void Code(com.huawei.openalliance.ad.inter.data.i iVar) {
        synchronized (I) {
            try {
                if (iVar == null) {
                    ex.Code("GlobalDataShare", "set reward ad null");
                    V = null;
                } else {
                    V = iVar;
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }
}
