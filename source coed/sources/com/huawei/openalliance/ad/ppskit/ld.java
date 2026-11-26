package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.os.IBinder;
import android.os.IInterface;
import android.os.RemoteException;

/* JADX INFO: loaded from: classes3.dex */
public class ld extends la<com.huawei.android.hms.ppskit.e> {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f16516d = "com.huawei.android.hms.ppskit.PPS_API_SERVICE";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final String f16517e = "com.huawei.android.hms.ppskit.PpsCoreService";

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final String f16518f = "PPSApiServiceManager";

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static ld f16519g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final byte[] f16520h = new byte[0];

    public static class a extends la.a<com.huawei.android.hms.ppskit.e> {
        private a() {
        }

        @Override // com.huawei.openalliance.ad.ppskit.la.a
        public void a(com.huawei.android.hms.ppskit.e eVar) {
            try {
                eVar.a();
            } catch (RemoteException unused) {
                lw.c(ld.f16518f, "OnRequestingAdTask RemoteException");
            }
        }
    }

    private ld(Context context) {
        super(context);
    }

    public static ld a(Context context) {
        ld ldVar;
        synchronized (f16520h) {
            try {
                if (f16519g == null) {
                    f16519g = new ld(context);
                }
                ldVar = f16519g;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return ldVar;
    }

    @Override // com.huawei.openalliance.ad.ppskit.la
    public String a() {
        return f16518f;
    }

    @Override // com.huawei.openalliance.ad.ppskit.la
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public com.huawei.android.hms.ppskit.e a(IBinder iBinder) {
        int i10 = com.huawei.android.hms.ppskit.e.a.f12631a;
        if (iBinder == null) {
            return null;
        }
        IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface("com.huawei.android.hms.ppskit.IPPSServiceApi");
        if (iInterfaceQueryLocalInterface != null && (iInterfaceQueryLocalInterface instanceof com.huawei.android.hms.ppskit.e)) {
            return (com.huawei.android.hms.ppskit.e) iInterfaceQueryLocalInterface;
        }
        com.huawei.android.hms.ppskit.e.a.C0098a c0098a = new com.huawei.android.hms.ppskit.e.a.C0098a();
        c0098a.f12632a = iBinder;
        return c0098a;
    }

    @Override // com.huawei.openalliance.ad.ppskit.la
    public String b() {
        return f16516d;
    }

    @Override // com.huawei.openalliance.ad.ppskit.la
    public String c() {
        return com.huawei.openalliance.ad.ppskit.utils.n.c(this.f16493b);
    }

    @Override // com.huawei.openalliance.ad.ppskit.la
    public void e() {
    }

    @Override // com.huawei.openalliance.ad.ppskit.la
    public void f() {
    }

    @Override // com.huawei.openalliance.ad.ppskit.la
    public String h() {
        return "com.huawei.android.hms.ppskit.PpsCoreService";
    }

    @Override // com.huawei.openalliance.ad.ppskit.la
    public boolean i() {
        return false;
    }

    @Override // com.huawei.openalliance.ad.ppskit.la
    public String j() {
        return null;
    }

    public void k() {
        lw.b(a(), "onRequestingAd");
        a(new a(), 3000L);
    }
}
