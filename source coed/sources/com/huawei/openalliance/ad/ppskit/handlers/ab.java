package com.huawei.openalliance.ad.ppskit.handlers;

import android.content.Context;
import android.content.SharedPreferences;

/* JADX INFO: loaded from: classes3.dex */
public class ab {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f15784a = "PpsKitSpHandler";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15785b = "ppskit_data";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f15786c = "oaid_key_last_send_time";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f15787d = "account_info_last_query_time";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static volatile ab f15788e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final byte[] f15789f = new byte[0];

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final byte[] f15790g = new byte[0];

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final Context f15791h;

    private ab(Context context) {
        this.f15791h = com.huawei.openalliance.ad.ppskit.utils.ah.f(context);
    }

    public static ab a(Context context) {
        return b(context);
    }

    private static ab b(Context context) {
        if (f15788e == null) {
            synchronized (f15789f) {
                try {
                    if (f15788e == null) {
                        f15788e = new ab(context);
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
        return f15788e;
    }

    private SharedPreferences c() {
        return this.f15791h.getSharedPreferences(f15785b, 4);
    }

    public long a() {
        long j;
        synchronized (this.f15790g) {
            j = c().getLong(f15786c, 0L);
        }
        return j;
    }

    public void a(long j) {
        synchronized (this.f15790g) {
            c().edit().putLong(f15786c, j).apply();
        }
    }

    public long b() {
        long j;
        synchronized (this.f15790g) {
            j = c().getLong("account_info_last_query_time", 0L);
        }
        return j;
    }

    public void b(long j) {
        synchronized (this.f15790g) {
            c().edit().putLong("account_info_last_query_time", j).apply();
        }
    }
}
