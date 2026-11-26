package com.applovin.impl;

import com.applovin.mediation.MaxError;

/* JADX INFO: loaded from: classes.dex */
public class e5 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final f5 f6515a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final String f6516b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final String f6517c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final String f6518d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final MaxError f6519e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final long f6520f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final long f6521g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final boolean f6522h;

    public interface a {
        void a(e5 e5Var);
    }

    private e5(f5 f5Var, com.applovin.impl.mediation.h hVar, String str, MaxError maxError, long j, long j10) {
        this(f5Var, str, maxError, j, j10, hVar != null ? hVar.i() : null, hVar != null ? hVar.b() : null, false);
    }

    private e5(f5 f5Var, String str, MaxError maxError, long j, long j10, String str2, String str3, boolean z10) {
        this.f6515a = f5Var;
        this.f6518d = str;
        this.f6519e = maxError;
        this.f6520f = j;
        this.f6521g = j10;
        this.f6516b = str2;
        this.f6517c = str3;
        this.f6522h = z10;
    }

    public static e5 a(e5 e5Var) {
        return new e5(e5Var.f(), e5Var.e(), e5Var.c(), e5Var.f6520f, e5Var.f6521g, e5Var.d(), e5Var.a(), true);
    }

    public static e5 a(f5 f5Var, com.applovin.impl.mediation.h hVar, MaxError maxError, long j, long j10) {
        if (f5Var != null) {
            return new e5(f5Var, hVar, null, maxError, j, j10);
        }
        throw new IllegalArgumentException("No spec specified");
    }

    public static e5 a(f5 f5Var, com.applovin.impl.mediation.h hVar, String str, long j, long j10) {
        if (f5Var == null) {
            throw new IllegalArgumentException("No spec specified");
        }
        if (hVar != null) {
            return new e5(f5Var, hVar, str, null, j, j10);
        }
        throw new IllegalArgumentException("No adapterWrapper specified");
    }

    public static e5 a(f5 f5Var, MaxError maxError) {
        return a(f5Var, (com.applovin.impl.mediation.h) null, maxError, -1L, -1L);
    }

    public String a() {
        return this.f6517c;
    }

    public long b() {
        return this.f6521g;
    }

    public MaxError c() {
        return this.f6519e;
    }

    public String d() {
        return this.f6516b;
    }

    public String e() {
        return this.f6518d;
    }

    public f5 f() {
        return this.f6515a;
    }

    public boolean g() {
        return this.f6522h;
    }

    public String toString() {
        StringBuilder sb2 = new StringBuilder("SignalCollectionResult{mSignalProviderSpec=");
        sb2.append(this.f6515a);
        sb2.append(", mSdkVersion='");
        sb2.append(this.f6516b);
        sb2.append("', mAdapterVersion='");
        sb2.append(this.f6517c);
        sb2.append("', mSignalDataLength='");
        String str = this.f6518d;
        sb2.append(str != null ? str.length() : 0);
        sb2.append("', mErrorMessage=");
        MaxError maxError = this.f6519e;
        return androidx.appcompat.widget.x.e(sb2, maxError != null ? maxError.getMessage() : "", '}');
    }
}
