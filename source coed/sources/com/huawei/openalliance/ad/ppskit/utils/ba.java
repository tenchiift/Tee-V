package com.huawei.openalliance.ad.ppskit.utils;

import com.huawei.openalliance.ad.ppskit.lw;
import okhttp3.Request;

/* JADX INFO: loaded from: classes3.dex */
public class ba {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18355a = "HttpUtils";

    public boolean a() {
        try {
            new Request.Builder();
            return true;
        } catch (Throwable th2) {
            lw.d(f18355a, "check okhttp error:%s", th2.getClass().getSimpleName());
            return false;
        }
    }
}
