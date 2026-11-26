package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.android.hms.ppskit.d;

/* JADX INFO: loaded from: classes3.dex */
public abstract class bk implements fa {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f14036b = "API: ";

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected String f14037a;

    public bk(String str) {
        this.f14037a = str;
    }

    public static void a(d dVar, String str, int i10, String str2) {
        if (lw.a()) {
            lw.a(f14036b, "call: %s code: %s result: %s", str, Integer.valueOf(i10), com.huawei.openalliance.ad.ppskit.utils.dp.a(str2));
        }
        if (dVar != null) {
            try {
                dVar.a(str, i10, str2);
            } catch (Throwable th2) {
                androidx.appcompat.widget.q.e("notifyResultCallback: ", f14036b, th2);
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.fa
    public int a() {
        return 1;
    }

    @Override // com.huawei.openalliance.ad.ppskit.fa
    public String a(Context context, String str, String str2, String str3) {
        lw.c(f14036b + this.f14037a, "direct call is not implemented!");
        throw new IllegalStateException("direct call is not implemented!");
    }

    @Override // com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) {
        lw.c(f14036b + this.f14037a, "async execute is not implemented!");
        throw new IllegalStateException("async execute is not implemented!");
    }

    public void a(d dVar) {
        a(dVar, this.f14037a, -1, "");
    }

    @Override // com.huawei.openalliance.ad.ppskit.fa
    public int b() {
        return 11;
    }

    public void b(d dVar) {
        a(dVar, this.f14037a, 200, "ok");
    }
}
