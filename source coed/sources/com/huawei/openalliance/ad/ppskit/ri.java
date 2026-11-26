package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.os.IBinder;
import android.os.IInterface;
import android.os.RemoteException;
import android.text.TextUtils;
import com.huawei.android.hms.ppskit.b;

/* JADX INFO: loaded from: classes3.dex */
public class ri extends la<b> {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f17495d = "com.huawei.android.hms.CHANNEL_SERVICE";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final String f17496e = "com.huawei.android.hms.ppskit.PpsChannelInfoService";

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final String f17497f = "ChannelInfoService";

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static ri f17498g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final byte[] f17499h = new byte[0];

    public static class a extends la.a<b> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private String f17500a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private String f17501b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private int f17502c;

        public a(String str, String str2, int i10) {
            this.f17500a = str;
            this.f17501b = str2;
            this.f17502c = i10;
        }

        @Override // com.huawei.openalliance.ad.ppskit.la.a
        public void a(b bVar) {
            try {
                bVar.a(this.f17500a, this.f17501b, this.f17502c);
            } catch (RemoteException unused) {
                lw.c(ri.f17497f, "setInstallSource RemoteException");
            }
        }
    }

    private ri(Context context) {
        super(context);
    }

    public static ri a(Context context) {
        ri riVar;
        synchronized (f17499h) {
            try {
                if (f17498g == null) {
                    f17498g = new ri(context);
                }
                riVar = f17498g;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return riVar;
    }

    @Override // com.huawei.openalliance.ad.ppskit.la
    public String a() {
        return f17497f;
    }

    public void a(String str, String str2, int i10) {
        if (TextUtils.isEmpty(str) || TextUtils.isEmpty(str2)) {
            return;
        }
        a(new a(str, str2, i10), 3000L);
    }

    @Override // com.huawei.openalliance.ad.ppskit.la
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public b a(IBinder iBinder) {
        int i10 = b.a.f12625a;
        if (iBinder == null) {
            return null;
        }
        IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface("com.huawei.android.hms.ppskit.IPPSChannelInfoService");
        if (iInterfaceQueryLocalInterface != null && (iInterfaceQueryLocalInterface instanceof b)) {
            return (b) iInterfaceQueryLocalInterface;
        }
        b.a.C0096a c0096a = new b.a.C0096a();
        c0096a.f12626a = iBinder;
        return c0096a;
    }

    @Override // com.huawei.openalliance.ad.ppskit.la
    public String b() {
        return f17495d;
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
    public boolean g() {
        return false;
    }

    @Override // com.huawei.openalliance.ad.ppskit.la
    public String h() {
        return f17496e;
    }

    @Override // com.huawei.openalliance.ad.ppskit.la
    public boolean i() {
        return true;
    }

    @Override // com.huawei.openalliance.ad.ppskit.la
    public String j() {
        return am.M;
    }
}
