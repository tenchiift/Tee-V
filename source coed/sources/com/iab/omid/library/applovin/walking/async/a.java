package com.iab.omid.library.applovin.walking.async;

import java.util.HashSet;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public abstract class a extends b {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected final HashSet<String> f21058c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    protected final JSONObject f21059d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    protected final long f21060e;

    public a(b.InterfaceC0192b interfaceC0192b, HashSet<String> hashSet, JSONObject jSONObject, long j) {
        super(interfaceC0192b);
        this.f21058c = new HashSet<>(hashSet);
        this.f21059d = jSONObject;
        this.f21060e = j;
    }
}
