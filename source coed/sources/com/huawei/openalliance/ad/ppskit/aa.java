package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.beans.inner.CountryCodeBean;

/* JADX INFO: loaded from: classes3.dex */
public class aa extends w {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static aj f13551c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final byte[] f13552d = new byte[0];

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private CountryCodeBean f13553e;

    public aa(Context context) {
        super(context);
        this.f13553e = new CountryCodeBean(context);
    }

    public static aj b(Context context) {
        return c(context);
    }

    private static aj c(Context context) {
        aj ajVar;
        synchronized (f13552d) {
            try {
                if (f13551c == null) {
                    f13551c = new aa(context);
                }
                ajVar = f13551c;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return ajVar;
    }

    @Override // com.huawei.openalliance.ad.ppskit.w, com.huawei.openalliance.ad.ppskit.aj
    public boolean a() {
        return "CN".equalsIgnoreCase(this.f13553e.a());
    }

    @Override // com.huawei.openalliance.ad.ppskit.w, com.huawei.openalliance.ad.ppskit.aj
    public boolean c() {
        return a();
    }

    @Override // com.huawei.openalliance.ad.ppskit.w, com.huawei.openalliance.ad.ppskit.aj
    public boolean i() {
        return false;
    }
}
