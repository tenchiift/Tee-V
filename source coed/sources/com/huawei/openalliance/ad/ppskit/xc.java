package com.huawei.openalliance.ad.ppskit;

import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public abstract class xc {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected static final byte[] f20134b = new byte[0];

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected final Map<String, String> f20135a = new HashMap();

    public void a(String str) {
        synchronized (f20134b) {
            this.f20135a.remove(str);
        }
    }

    public void a(String str, String str2) {
        synchronized (f20134b) {
            this.f20135a.put(str, str2);
        }
    }

    public abstract void a(boolean z10);

    public abstract boolean a();

    public Map<String, String> b() {
        return this.f20135a;
    }
}
