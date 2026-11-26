package com.huawei.openalliance.ad.ppskit;

/* JADX INFO: loaded from: classes3.dex */
public abstract class hp {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private hp f16085a = null;

    public void a(hp hpVar) {
        this.f16085a = hpVar;
    }

    public abstract boolean a(String str);

    public boolean b(String str) {
        hp hpVar = this.f16085a;
        if (hpVar != null) {
            return hpVar.a(str);
        }
        return false;
    }
}
