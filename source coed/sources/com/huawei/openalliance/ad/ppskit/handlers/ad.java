package com.huawei.openalliance.ad.ppskit.handlers;

import android.content.Context;
import android.content.SharedPreferences;
import com.huawei.openalliance.ad.ppskit.kj;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.de;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class ad implements kj {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f15800a = "ReportSpHandler";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15801b = "last_rpt_time_";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f15802c = "hiad_report";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f15803d = "minSmartImpDelay";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final String f15804e = "maxSmartImpDelay";

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final String f15805f = "smartImpDelay";

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static ad f15806g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final byte[] f15807h = new byte[0];

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private final byte[] f15808i = new byte[0];
    private Context j;

    private ad(Context context) {
        this.j = com.huawei.openalliance.ad.ppskit.utils.ah.f(context.getApplicationContext());
    }

    public static ad a(Context context) {
        return b(context);
    }

    private static ad b(Context context) {
        ad adVar;
        synchronized (f15807h) {
            try {
                if (f15806g == null) {
                    f15806g = new ad(context);
                }
                adVar = f15806g;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return adVar;
    }

    private SharedPreferences c() {
        return this.j.getSharedPreferences(f15802c, 4);
    }

    @Override // com.huawei.openalliance.ad.ppskit.kj
    public int a() {
        int i10;
        synchronized (this.f15808i) {
            i10 = c().getInt(f15803d, 0);
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kj
    public long a(String str) {
        long j;
        synchronized (this.f15808i) {
            j = c().getLong(f15801b + str, 0L);
        }
        return j;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kj
    public void a(int i10) {
        synchronized (this.f15808i) {
            c().edit().putInt(f15803d, i10).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kj
    public void a(String str, long j) {
        synchronized (this.f15808i) {
            c().edit().putLong(f15801b + str, j).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kj
    public int b() {
        int i10;
        synchronized (this.f15808i) {
            i10 = c().getInt(f15804e, 0);
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kj
    public void b(int i10) {
        synchronized (this.f15808i) {
            c().edit().putInt(f15804e, i10).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kj
    public void b(String str) {
        if (de.a(str)) {
            lw.a(f15800a, "saveConfigMapSmartImpDelay(), configMap is blank");
            return;
        }
        try {
            String str2 = (String) new JSONObject(str).get(f15805f);
            if (de.a(str2)) {
                return;
            }
            lw.a(f15800a, "saveConfigMapSmartImpDelay(), hasSmartImpDelay:" + str2);
            String[] strArrSplit = str2.trim().split(",");
            if (strArrSplit.length > 1) {
                a(Integer.valueOf(strArrSplit[0]).intValue());
                b(Integer.valueOf(strArrSplit[1]).intValue());
            }
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("saveConfigMapSmartImpDelay(), exception:", f15800a, th2);
        }
    }
}
