package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.os.IBinder;
import android.os.IInterface;
import android.os.RemoteException;
import com.huawei.android.hms.ppskit.d;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class le extends la<com.huawei.android.hms.ppskit.e> {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f16521d = "com.huawei.android.hms.ppskit.PPS_API_SERVICE";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final String f16522e = "com.huawei.android.hms.ppskit.PpsCoreService";

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final String f16523f = "AdsCore.PPSApiServiceManager";

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final String f16524g = "AidlConnectMonitorMethod";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static le f16525h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final byte[] f16526i = new byte[0];
    private long j;

    public static class a<T> extends la.a<com.huawei.android.hms.ppskit.e> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private String f16527a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private String f16528b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private lf<T> f16529c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private Class<T> f16530d;

        public a(String str, String str2, lf<T> lfVar, Class<T> cls) {
            this.f16527a = str;
            this.f16528b = str2;
            this.f16529c = lfVar;
            this.f16530d = cls;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void a(lf lfVar, String str, lb lbVar) {
            if (lfVar != null) {
                lfVar.a(str, lbVar);
            }
        }

        private void b(String str) {
            lw.c(le.f16523f, str);
            lb lbVar = new lb();
            lbVar.a(-1);
            lbVar.a(str);
            a(this.f16529c, this.f16527a, lbVar);
        }

        @Override // com.huawei.openalliance.ad.ppskit.la.a
        public void a(com.huawei.android.hms.ppskit.e eVar) {
            String strConcat;
            try {
                JSONObject jSONObject = new JSONObject();
                jSONObject.put("sdk_version", com.huawei.openalliance.ad.ppskit.constant.aq.f14160a);
                jSONObject.put("content", this.f16528b);
                eVar.d0(this.f16527a, jSONObject.toString(), new d.a() { // from class: com.huawei.openalliance.ad.ppskit.le.a.1
                    /* JADX WARN: Multi-variable type inference failed */
                    @Override // com.huawei.android.hms.ppskit.d
                    public void a(String str, int i10, String str2) {
                        String strConcat2;
                        if (lw.a()) {
                            lw.a(le.f16523f, "call: %s code: %s result: %s", str, Integer.valueOf(i10), com.huawei.openalliance.ad.ppskit.utils.dp.a(str2));
                        }
                        lb lbVar = new lb();
                        lbVar.a(i10);
                        try {
                            if (i10 == 200) {
                                lbVar.a(lg.a(str2, a.this.f16530d));
                            } else {
                                lbVar.a(str2);
                            }
                        } catch (IllegalArgumentException e10) {
                            e = e10;
                            strConcat2 = "onCallResult IllegalArgumentException";
                            lw.c(le.f16523f, strConcat2);
                            lbVar.a(-1);
                            lbVar.a(e.getMessage());
                        } catch (Throwable th2) {
                            e = th2;
                            strConcat2 = "onCallResult ".concat(e.getClass().getSimpleName());
                            lw.c(le.f16523f, strConcat2);
                            lbVar.a(-1);
                            lbVar.a(e.getMessage());
                        }
                        a aVar = a.this;
                        aVar.a(aVar.f16529c, str, lbVar);
                    }
                });
            } catch (RemoteException unused) {
                strConcat = "remote call RemoteException";
                b(strConcat);
            } catch (Throwable th2) {
                strConcat = "remote call ".concat(th2.getClass().getSimpleName());
                b(strConcat);
            }
        }

        @Override // com.huawei.openalliance.ad.ppskit.la.a
        public void a(String str) {
            b("onServiceCallFailed");
        }
    }

    public le(Context context) {
        super(context);
    }

    public static le b(Context context) {
        le leVar;
        synchronized (f16526i) {
            try {
                if (f16525h == null) {
                    f16525h = new le(context);
                }
                leVar = f16525h;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return leVar;
    }

    @Override // com.huawei.openalliance.ad.ppskit.la
    public String a() {
        return f16523f;
    }

    public <T> void a(String str, String str2, lf<T> lfVar, Class<T> cls) {
        lw.b(a(), "call remote method: " + str);
        a(new a(str, str2, lfVar, cls), 3000L);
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
        return f16521d;
    }

    @Override // com.huawei.openalliance.ad.ppskit.la
    public String c() {
        return this.f16493b.getPackageName();
    }

    @Override // com.huawei.openalliance.ad.ppskit.la
    public void e() {
        this.j = System.currentTimeMillis();
    }

    @Override // com.huawei.openalliance.ad.ppskit.la
    public void f() {
        a("AidlConnectMonitorMethod", String.valueOf(System.currentTimeMillis() - this.j), null, null);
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
}
