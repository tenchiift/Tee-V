package com.applovin.impl;

import android.text.TextUtils;
import com.applovin.impl.sdk.utils.StringUtils;
import java.util.Locale;
import java.util.UUID;

/* JADX INFO: loaded from: classes.dex */
public final class p7 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final com.applovin.impl.sdk.l f7813a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private String f7814b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final String f7815c = a(b5.f6257l);

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final String f7816d = a(b5.f6258m);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private String f7817e = (String) c5.a(b5.f6259n, (Object) null, com.applovin.impl.sdk.l.p());

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private String f7818f = (String) c5.a(b5.f6260o, (Object) null, com.applovin.impl.sdk.l.p());

    public p7(com.applovin.impl.sdk.l lVar) {
        this.f7813a = lVar;
        a(f());
    }

    private String a(b5 b5Var) {
        String str = (String) c5.a(b5Var, (Object) null, com.applovin.impl.sdk.l.p());
        if (StringUtils.isValidString(str)) {
            return str;
        }
        String lowerCase = UUID.randomUUID().toString().toLowerCase(Locale.US);
        c5.b(b5Var, lowerCase, com.applovin.impl.sdk.l.p());
        return lowerCase;
    }

    public static String a(com.applovin.impl.sdk.l lVar) {
        b5 b5Var = b5.f6261p;
        String str = (String) lVar.a(b5Var);
        if (!TextUtils.isEmpty(str)) {
            return str;
        }
        String strValueOf = String.valueOf(((int) (Math.random() * 100.0d)) + 1);
        lVar.b(b5Var, strValueOf);
        return strValueOf;
    }

    private String f() {
        if (!((Boolean) this.f7813a.a(z4.Q3)).booleanValue()) {
            this.f7813a.c(b5.f6256k);
        }
        String str = (String) this.f7813a.a(b5.f6256k);
        if (!StringUtils.isValidString(str)) {
            return null;
        }
        this.f7813a.Q();
        if (com.applovin.impl.sdk.p.a()) {
            this.f7813a.Q().a("AppLovinSdk", "Using identifier (" + str + ") from previous session");
        }
        return str;
    }

    public String a() {
        return this.f7816d;
    }

    public void a(String str) {
        if (((Boolean) this.f7813a.a(z4.Q3)).booleanValue()) {
            this.f7813a.b(b5.f6256k, str);
        }
        this.f7814b = str;
        this.f7813a.u().b(str, a());
    }

    public String b() {
        return this.f7817e;
    }

    public void b(String str) {
        this.f7817e = str;
        c5.b(b5.f6259n, str, com.applovin.impl.sdk.l.p());
    }

    public String c() {
        return this.f7815c;
    }

    public void c(String str) {
        this.f7818f = str;
        c5.b(b5.f6260o, str, com.applovin.impl.sdk.l.p());
    }

    public String d() {
        return this.f7818f;
    }

    public String e() {
        return this.f7814b;
    }
}
