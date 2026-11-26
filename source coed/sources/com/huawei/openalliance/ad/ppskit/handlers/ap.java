package com.huawei.openalliance.ad.ppskit.handlers;

import android.content.Context;
import android.content.SharedPreferences;

/* JADX INFO: loaded from: classes3.dex */
public class ap implements u {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15894b = "HiAd_interval_cache_sp";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final byte[] f15895c = new byte[0];

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static u f15896e = null;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final String f15897f = "display_ad_min_time_sleep";

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final String f15898g = "display_ad_min_time_close";

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private Context f15899a;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final byte[] f15900d = new byte[0];

    private ap(Context context) {
        this.f15899a = com.huawei.openalliance.ad.ppskit.utils.ah.f(context.getApplicationContext());
    }

    public static u a(Context context) {
        return b(context);
    }

    private static u b(Context context) {
        u uVar;
        synchronized (f15895c) {
            try {
                if (f15896e == null) {
                    f15896e = new ap(context);
                }
                uVar = f15896e;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return uVar;
    }

    private SharedPreferences c() {
        return this.f15899a.getSharedPreferences(f15894b, 0);
    }

    @Override // com.huawei.openalliance.ad.ppskit.handlers.u
    public int a() {
        int i10;
        synchronized (this.f15900d) {
            i10 = c().getInt(f15897f, 0);
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.handlers.u
    public void a(Integer num) {
        if (num == null || num.intValue() < 0) {
            return;
        }
        synchronized (this.f15900d) {
            SharedPreferences.Editor editorEdit = c().edit();
            editorEdit.putInt(f15897f, num.intValue());
            editorEdit.commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.handlers.u
    public int b() {
        int i10;
        synchronized (this.f15900d) {
            i10 = c().getInt(f15898g, 0);
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.handlers.u
    public void b(Integer num) {
        if (num == null || num.intValue() < 0) {
            return;
        }
        synchronized (this.f15900d) {
            SharedPreferences.Editor editorEdit = c().edit();
            editorEdit.putInt(f15898g, num.intValue());
            editorEdit.commit();
        }
    }
}
