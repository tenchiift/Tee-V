package com.applovin.impl;

import com.applovin.impl.sdk.utils.StringUtils;

/* JADX INFO: loaded from: classes.dex */
public class u0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final StringBuilder f8684a = new StringBuilder();

    private String a(w0 w0Var) {
        w0.b bVarD = w0Var.d();
        if (bVarD == w0.b.EVENT) {
            return ((z0) w0Var).g();
        }
        return bVarD == w0.b.DECISION ? StringUtils.emptyIfNull(w0Var.b()) : StringUtils.emptyIfNull(w0Var.e());
    }

    private void a(String str) {
        StringBuilder sb2 = this.f8684a;
        sb2.append(str);
        sb2.append("\n");
    }

    private void a(String str, long j) {
        a(str + " after " + j + "ms");
    }

    public void a() {
        this.f8684a.setLength(0);
    }

    public void a(w0 w0Var, long j) {
        if (w0Var.d() == w0.b.DECISION) {
            return;
        }
        a(a(w0Var), j);
    }

    public void a(w0 w0Var, boolean z10, long j) {
        a(a(w0Var) + ": " + z10, j);
    }

    public void b() {
        a("Invalid Activity");
    }

    public void b(String str) {
        a(androidx.appcompat.widget.y.e("Invalid state: ", str));
    }

    public String toString() {
        return this.f8684a.toString();
    }
}
