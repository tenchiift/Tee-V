package com.applovin.impl;

/* JADX INFO: loaded from: classes.dex */
public class r1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final long f7993a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private String f7994b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private a3 f7995c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private com.applovin.impl.sdk.ad.b f7996d;

    public r1(Object obj, long j) {
        this.f7993a = j;
        if (obj instanceof com.applovin.impl.sdk.ad.b) {
            com.applovin.impl.sdk.ad.b bVar = (com.applovin.impl.sdk.ad.b) obj;
            this.f7996d = bVar;
            this.f7994b = bVar.getAdZone().d() != null ? this.f7996d.getAdZone().d().getLabel() : null;
        } else if (obj instanceof a3) {
            a3 a3Var = (a3) obj;
            this.f7995c = a3Var;
            this.f7994b = a3Var.getFormat().getLabel();
        }
    }

    public Object a() {
        com.applovin.impl.sdk.ad.b bVar = this.f7996d;
        return bVar != null ? bVar : this.f7995c;
    }

    public void a(Object obj) {
        if (obj instanceof com.applovin.impl.sdk.ad.b) {
            this.f7996d = (com.applovin.impl.sdk.ad.b) obj;
        } else if (obj instanceof a3) {
            this.f7995c = (a3) obj;
        }
    }

    public long b() {
        return this.f7993a;
    }

    public com.applovin.impl.sdk.ad.b c() {
        return this.f7996d;
    }

    public String d() {
        String str = this.f7994b;
        return str != null ? str : "Unknown";
    }

    public a3 e() {
        return this.f7995c;
    }

    public String f() {
        if (this.f7996d != null) {
            return "AppLovin";
        }
        a3 a3Var = this.f7995c;
        return a3Var != null ? a3Var.getNetworkName() : "Unknown";
    }
}
