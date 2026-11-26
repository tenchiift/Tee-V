package com.huawei.openalliance.ad.ppskit.handlers;

import android.content.Context;
import android.content.SharedPreferences;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.js;
import com.huawei.openalliance.ad.ppskit.utils.cw;

/* JADX INFO: loaded from: classes3.dex */
public class e implements js {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f15909a = "AppDataSpHandler";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f15910c = "HiAd_AppDataSharedPreferences";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f15911d = "HiAd_AppDataSharedPreferences_sec";

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static js f15912g = null;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final byte[] f15913h = new byte[0];

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private static final String f15914k = "app_install_list_last_time";

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private static final String f15915l = "app_install_list";

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private static final String f15916m = "all_app_install_list_time";

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private static final String f15917n = "app_install_list_uuid";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private Context f15918b;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final SharedPreferences f15919e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final SharedPreferences f15920f;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private final byte[] f15921i = new byte[0];
    private final byte[] j = new byte[0];

    private e(Context context) {
        Context contextF = com.huawei.openalliance.ad.ppskit.utils.ah.f(context.getApplicationContext());
        this.f15918b = contextF;
        this.f15919e = contextF.getSharedPreferences(f15910c, 0);
        this.f15920f = this.f15918b.getSharedPreferences(f15911d, 0);
    }

    public static js a(Context context) {
        return b(context);
    }

    private static js b(Context context) {
        js jsVar;
        synchronized (f15913h) {
            try {
                if (f15912g == null) {
                    f15912g = new e(context);
                }
                jsVar = f15912g;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return jsVar;
    }

    @Override // com.huawei.openalliance.ad.ppskit.js
    public long a() {
        long j;
        synchronized (this.f15921i) {
            j = this.f15919e.getLong(f15914k, 0L);
        }
        return j;
    }

    @Override // com.huawei.openalliance.ad.ppskit.js
    public void a(long j) {
        synchronized (this.f15921i) {
            this.f15919e.edit().putLong(f15916m, j).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.js
    public void a(String str) {
        synchronized (this.j) {
            try {
                if (!TextUtils.isEmpty(str)) {
                    this.f15920f.edit().putString(f15915l, com.huawei.openalliance.ad.ppskit.utils.j.a(str, cw.c(this.f15918b))).commit();
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.js
    public String b() {
        String strB;
        synchronized (this.j) {
            strB = null;
            String string = this.f15920f.getString(f15915l, null);
            if (!TextUtils.isEmpty(string)) {
                strB = com.huawei.openalliance.ad.ppskit.utils.j.b(string, cw.c(this.f15918b));
            }
        }
        return strB;
    }

    @Override // com.huawei.openalliance.ad.ppskit.js
    public void b(long j) {
        synchronized (this.f15921i) {
            SharedPreferences.Editor editorEdit = this.f15919e.edit();
            editorEdit.putLong(f15914k, j);
            editorEdit.commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.js
    public void b(String str) {
        synchronized (this.f15921i) {
            try {
                if (!TextUtils.isEmpty(str)) {
                    this.f15919e.edit().putString(f15917n, str).commit();
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.js
    public long c() {
        long j;
        synchronized (this.f15921i) {
            j = this.f15919e.getLong(f15916m, 0L);
        }
        return j;
    }

    @Override // com.huawei.openalliance.ad.ppskit.js
    public String d() {
        String string;
        synchronized (this.f15921i) {
            string = this.f15919e.getString(f15917n, null);
        }
        return string;
    }
}
