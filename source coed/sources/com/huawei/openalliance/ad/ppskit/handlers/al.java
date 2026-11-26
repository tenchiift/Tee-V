package com.huawei.openalliance.ad.ppskit.handlers;

import android.content.Context;
import android.content.SharedPreferences;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.kp;

/* JADX INFO: loaded from: classes3.dex */
public class al implements kp {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f15870a = "UaSpHandler";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15871b = "last_query_time";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f15872c = "ua_key";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f15873d = "HiAdSharedPreferences_ua";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static al f15874e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final byte[] f15875f = new byte[0];

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final byte[] f15876g = new byte[0];

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private Context f15877h;

    private al(Context context) {
        this.f15877h = com.huawei.openalliance.ad.ppskit.utils.ah.f(context.getApplicationContext());
    }

    public static al a(Context context) {
        return b(context);
    }

    private static al b(Context context) {
        al alVar;
        synchronized (f15875f) {
            try {
                if (f15874e == null) {
                    f15874e = new al(context);
                }
                alVar = f15874e;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return alVar;
    }

    private SharedPreferences c() {
        return this.f15877h.getSharedPreferences(f15873d, 4);
    }

    @Override // com.huawei.openalliance.ad.ppskit.kp
    public long a() {
        long j;
        synchronized (this.f15876g) {
            j = c().getLong(f15871b, 0L);
        }
        return j;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kp
    public void a(long j) {
        synchronized (this.f15876g) {
            c().edit().putLong(f15871b, j).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kp
    public void a(String str) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        synchronized (this.f15876g) {
            c().edit().putString(f15872c, str).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kp
    public String b() {
        String string;
        synchronized (this.f15876g) {
            string = c().getString(f15872c, "");
        }
        return string;
    }
}
