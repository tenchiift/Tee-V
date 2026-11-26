package com.huawei.openalliance.ad.ppskit.handlers;

import android.content.Context;
import android.content.SharedPreferences;
import com.huawei.openalliance.ad.ppskit.jv;

/* JADX INFO: loaded from: classes3.dex */
public class l implements jv {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f15986a = "hiad_brain_config";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15987b = "last_delete_time";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f15988c = "group_id";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f15989d = "groupIdInPermitList";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final String f15990e = "pps_ads_brain_kit_ver_code";

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final String f15991f = "privacy_notify_times";

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static jv f15992g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final byte[] f15993h = new byte[0];

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final byte[] f15994i = new byte[0];
    private Context j;

    private l(Context context) {
        this.j = com.huawei.openalliance.ad.ppskit.utils.ah.f(context);
    }

    public static jv a(Context context) {
        return b(context);
    }

    private static jv b(Context context) {
        jv jvVar;
        synchronized (f15993h) {
            try {
                if (f15992g == null) {
                    f15992g = new l(context);
                }
                jvVar = f15992g;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return jvVar;
    }

    private SharedPreferences f() {
        return this.j.getSharedPreferences("hiad_brain_config", 4);
    }

    @Override // com.huawei.openalliance.ad.ppskit.jv
    public long a() {
        long j;
        synchronized (f15994i) {
            j = f().getLong(f15987b, 0L);
        }
        return j;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jv
    public void a(long j) {
        synchronized (f15994i) {
            f().edit().putLong(f15987b, j).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jv
    public String b() {
        String string;
        synchronized (f15994i) {
            string = f().getString(f15988c, "");
        }
        return string;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jv
    public boolean c() {
        boolean z10;
        synchronized (f15994i) {
            z10 = f().getBoolean(f15989d, false);
        }
        return z10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jv
    public int d() {
        int i10;
        synchronized (f15994i) {
            i10 = f().getInt(f15990e, -1);
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jv
    public int e() {
        int i10;
        synchronized (f15994i) {
            i10 = f().getInt(f15991f, 0);
        }
        return i10;
    }
}
