package com.iab.omid.library.applovin.walking;

import com.iab.omid.library.applovin.walking.async.d;
import com.iab.omid.library.applovin.walking.async.e;
import com.iab.omid.library.applovin.walking.async.f;
import java.util.HashSet;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class b implements com.iab.omid.library.applovin.walking.async.b.InterfaceC0192b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private JSONObject f21067a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final com.iab.omid.library.applovin.walking.async.c f21068b;

    public b(com.iab.omid.library.applovin.walking.async.c cVar) {
        this.f21068b = cVar;
    }

    @Override // com.iab.omid.library.applovin.walking.async.b.InterfaceC0192b
    public JSONObject a() {
        return this.f21067a;
    }

    @Override // com.iab.omid.library.applovin.walking.async.b.InterfaceC0192b
    public void a(JSONObject jSONObject) {
        this.f21067a = jSONObject;
    }

    public void a(JSONObject jSONObject, HashSet<String> hashSet, long j) {
        this.f21068b.b(new e(this, hashSet, jSONObject, j));
    }

    public void b() {
        this.f21068b.b(new d(this));
    }

    public void b(JSONObject jSONObject, HashSet<String> hashSet, long j) {
        this.f21068b.b(new f(this, hashSet, jSONObject, j));
    }
}
