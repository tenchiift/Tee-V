package com.iab.omid.library.applovin.attestation;

import j$.util.DesugarCollections;
import java.util.Collections;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Map<String, String> f20927a;

    public a(Map<String, String> map) {
        this.f20927a = map == null ? Collections.EMPTY_MAP : DesugarCollections.unmodifiableMap(new HashMap(map));
    }

    public Map<String, String> a() {
        return this.f20927a;
    }
}
