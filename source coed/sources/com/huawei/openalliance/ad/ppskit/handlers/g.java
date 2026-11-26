package com.huawei.openalliance.ad.ppskit.handlers;

import android.content.Context;
import android.content.SharedPreferences;
import com.huawei.openalliance.ad.ppskit.ju;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.de;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class g implements ju {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f15926a = "AudIdSpHandler";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15927b = "hiad_audids";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f15928c = "last_query_audid_time";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f15929d = "aud_id";

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static ju f15930f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final byte[] f15931g = new byte[0];

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final SharedPreferences f15932e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final byte[] f15933h = new byte[0];

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private List<String> f15934i;

    private g(Context context) {
        try {
            this.f15932e = context.getApplicationContext().getSharedPreferences(f15927b, 0);
        } catch (Throwable th2) {
            try {
                lw.c(f15926a, "get SharedPreference exception: %s", th2.getClass().getSimpleName());
            } finally {
                this.f15932e = null;
            }
        }
    }

    public static ju a(Context context) {
        return b(context);
    }

    private static ju b(Context context) {
        ju juVar;
        synchronized (f15931g) {
            try {
                if (f15930f == null) {
                    f15930f = new g(context);
                }
                juVar = f15930f;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return juVar;
    }

    @Override // com.huawei.openalliance.ad.ppskit.ju
    public long a() {
        long j;
        synchronized (this.f15933h) {
            j = this.f15932e.getLong(f15928c, 0L);
        }
        return j;
    }

    @Override // com.huawei.openalliance.ad.ppskit.ju
    public void a(long j) {
        synchronized (this.f15933h) {
            this.f15932e.edit().putLong(f15928c, j).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ju
    public void a(String str) {
        synchronized (this.f15933h) {
            try {
                if (this.f15932e != null) {
                    lw.a(f15926a, "save aud id: %s", str);
                    this.f15934i = (List) bq.b(str, List.class, String.class);
                    this.f15932e.edit().putString(f15929d, str).commit();
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ju
    public List<String> b() {
        synchronized (this.f15933h) {
            try {
                SharedPreferences sharedPreferences = this.f15932e;
                if (sharedPreferences != null) {
                    List<String> list = this.f15934i;
                    if (list != null) {
                        return list;
                    }
                    String string = sharedPreferences.getString(f15929d, "");
                    if (!de.a(string)) {
                        List<String> list2 = (List) bq.b(string, List.class, String.class);
                        this.f15934i = list2;
                        return list2;
                    }
                }
                return null;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }
}
