package com.iab.omid.library.applovin.attestation;

import android.content.Context;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public final class c {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final Map<String, k> f20928d = new HashMap();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static volatile c f20929e;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final d f20930a = new d();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final Context f20931b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private volatile List<b> f20932c;

    private c(Context context) {
        this.f20931b = context != null ? context.getApplicationContext() : null;
        c();
    }

    public static c a(Context context) {
        if (f20929e == null) {
            synchronized (c.class) {
                try {
                    if (f20929e == null) {
                        f20929e = new c(context);
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
        return f20929e;
    }

    private void c() {
        f20928d.put("FireTVFOSDAT", j.a(this.f20931b));
    }

    public List<b> a() {
        List<b> list;
        b bVarA;
        if (this.f20932c != null) {
            return this.f20932c;
        }
        synchronized (this) {
            if (this.f20932c != null) {
                list = this.f20932c;
            } else {
                try {
                    ArrayList arrayList = new ArrayList();
                    for (Map.Entry<String, k> entry : f20928d.entrySet()) {
                        if (entry.getValue().a() && (bVarA = this.f20930a.a(entry.getKey(), this.f20931b)) != null) {
                            arrayList.add(bVarA);
                        }
                    }
                    this.f20932c = arrayList;
                    list = this.f20932c;
                } catch (Exception e10) {
                    com.iab.omid.library.applovin.utils.d.a("Error getting supported attestation mechanisms", e10);
                    this.f20932c = new ArrayList();
                    return this.f20932c;
                }
            }
        }
        return list;
    }

    public boolean a(String str) {
        k kVar = f20928d.get(str);
        if (kVar != null) {
            return kVar.a();
        }
        return false;
    }

    public boolean b() {
        return a().size() > 0;
    }
}
