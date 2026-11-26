package com.huawei.openalliance.ad.ppskit.handlers;

import android.content.Context;
import android.content.SharedPreferences;
import com.huawei.openalliance.ad.ppskit.kr;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.de;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class an implements kr {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f15878a = "UserTagSpHandler";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15879b = "hiad_user_tags_sp";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f15880c = "last_query_tag_time";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f15881d = "user_tag";

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static kr f15882f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final byte[] f15883g = new byte[0];

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final SharedPreferences f15884e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final byte[] f15885h = new byte[0];

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private Map<String, String> f15886i;

    private an(Context context) {
        try {
            this.f15884e = context.getApplicationContext().getSharedPreferences(f15879b, 0);
        } catch (Throwable th2) {
            try {
                lw.c(f15878a, "get SharedPreference exception: %s", th2.getClass().getSimpleName());
            } finally {
                this.f15884e = null;
            }
        }
    }

    public static kr a(Context context) {
        return b(context);
    }

    private static kr b(Context context) {
        kr krVar;
        synchronized (f15883g) {
            try {
                if (f15882f == null) {
                    f15882f = new an(context);
                }
                krVar = f15882f;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return krVar;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kr
    public long a() {
        synchronized (this.f15885h) {
            try {
                SharedPreferences sharedPreferences = this.f15884e;
                if (sharedPreferences == null) {
                    return 0L;
                }
                return sharedPreferences.getLong(f15880c, 0L);
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kr
    public void a(long j) {
        synchronized (this.f15885h) {
            try {
                SharedPreferences sharedPreferences = this.f15884e;
                if (sharedPreferences != null) {
                    sharedPreferences.edit().putLong(f15880c, j).commit();
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kr
    public void a(String str) {
        synchronized (this.f15885h) {
            try {
                if (this.f15884e != null) {
                    lw.a(f15878a, "save user tag: %s", str);
                    this.f15886i = (Map) bq.b(str, Map.class, new Class[0]);
                    this.f15884e.edit().putString(f15881d, str).commit();
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kr
    public Map<String, String> b() {
        synchronized (this.f15885h) {
            try {
                SharedPreferences sharedPreferences = this.f15884e;
                if (sharedPreferences != null) {
                    Map<String, String> map = this.f15886i;
                    if (map != null) {
                        return map;
                    }
                    String string = sharedPreferences.getString(f15881d, "");
                    if (!de.a(string)) {
                        Map<String, String> map2 = (Map) bq.b(string, Map.class, new Class[0]);
                        this.f15886i = map2;
                        return map2;
                    }
                }
                return null;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }
}
