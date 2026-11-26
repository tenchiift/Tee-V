package com.applovin.impl;

import android.content.Context;

/* JADX INFO: loaded from: classes.dex */
public class r4 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final String f8018a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final String f8019b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final boolean f8020c;

    public r4(String str, String str2, Context context) {
        this.f8018a = str.replace("android.permission.", "");
        this.f8019b = str2;
        this.f8020c = p0.a(str, context);
    }

    public String a() {
        return this.f8019b;
    }

    public String b() {
        return this.f8018a;
    }

    public boolean c() {
        return this.f8020c;
    }
}
