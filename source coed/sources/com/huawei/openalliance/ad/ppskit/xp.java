package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.util.Pair;

/* JADX INFO: loaded from: classes3.dex */
public class xp implements xm {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f20164a = "NonHmsGroupIdAccessor";

    @Override // com.huawei.openalliance.ad.ppskit.xm
    public Pair<String, Integer> a(Context context) {
        try {
            return xo.a(context.getApplicationContext());
        } catch (Throwable th2) {
            lw.c(f20164a, "getGroupId ex: %s", th2.getClass().getSimpleName());
            return new Pair<>("", 2);
        }
    }
}
