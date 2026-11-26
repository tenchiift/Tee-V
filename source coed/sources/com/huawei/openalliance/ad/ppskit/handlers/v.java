package com.huawei.openalliance.ad.ppskit.handlers;

import android.content.Context;
import android.content.SharedPreferences;
import com.huawei.openalliance.ad.ppskit.kc;
import com.huawei.openalliance.ad.ppskit.utils.de;

/* JADX INFO: loaded from: classes3.dex */
public class v implements kc {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f16011a = "InsAppsSpHandler";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f16012c = "HiAd_InsAppsSharedPreferences";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static kc f16013e = null;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final byte[] f16014f = new byte[0];

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final String f16015h = "mnt_apps_list";

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final String f16016i = "TGT_ACTS_list";
    private static final String j = "INS_APPS_ENCODED";

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private static final String f16017k = "ENCODING_MODE";

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private static final String f16018l = "SHA256";

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private static final String f16019m = "support_sdk_server_gzip";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private Context f16020b;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final SharedPreferences f16021d;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final byte[] f16022g = new byte[0];

    private v(Context context) {
        Context contextF = com.huawei.openalliance.ad.ppskit.utils.ah.f(context.getApplicationContext());
        this.f16020b = contextF;
        this.f16021d = contextF.getSharedPreferences(f16012c, 0);
    }

    public static kc a(Context context) {
        return b(context);
    }

    private static kc b(Context context) {
        kc kcVar;
        synchronized (f16014f) {
            try {
                if (f16013e == null) {
                    f16013e = new v(context);
                }
                kcVar = f16013e;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return kcVar;
    }

    private String c(Integer num) {
        if (num == null) {
            return f16018l;
        }
        return "SHA256_" + num;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kc
    public String a() {
        String string;
        synchronized (this.f16022g) {
            string = this.f16021d.getString(f16015h, "");
        }
        return string;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kc
    public String a(Integer num) {
        String string;
        synchronized (this.f16022g) {
            string = this.f16021d.getString(c(num), "");
        }
        return string;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kc
    public void a(Integer num, String str) {
        synchronized (this.f16022g) {
            if (str != null) {
                try {
                    this.f16021d.edit().putString(c(num), str).commit();
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kc
    public void a(String str) {
        synchronized (this.f16022g) {
            this.f16021d.edit().putString(f16015h, str).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kc
    public String b() {
        String string;
        synchronized (this.f16022g) {
            string = this.f16021d.getString(f16016i, "");
        }
        return string;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kc
    public void b(Integer num) {
        synchronized (this.f16022g) {
            if (num != null) {
                try {
                    this.f16021d.edit().putInt("support_sdk_server_gzip", num.intValue()).commit();
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kc
    public void b(String str) {
        synchronized (this.f16022g) {
            this.f16021d.edit().putString(f16016i, str).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kc
    public String c() {
        String string;
        synchronized (this.f16022g) {
            string = this.f16021d.getString(j, "");
        }
        return string;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kc
    public void c(String str) {
        synchronized (this.f16022g) {
            this.f16021d.edit().putString(j, str).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kc
    public String d() {
        String string;
        synchronized (this.f16022g) {
            string = this.f16021d.getString(f16017k, de.a((Object) 1));
        }
        return string;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kc
    public void d(String str) {
        synchronized (this.f16022g) {
            this.f16021d.edit().putString(f16017k, str).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kc
    public boolean e() {
        boolean z10;
        synchronized (this.f16022g) {
            z10 = this.f16021d.getInt("support_sdk_server_gzip", 0) == 1;
        }
        return z10;
    }
}
