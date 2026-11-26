package com.huawei.openalliance.ad.ppskit.constant;

import j$.util.DesugarCollections;
import java.util.HashSet;
import java.util.Set;

/* JADX INFO: loaded from: classes3.dex */
public class bd {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Set<String> f14382a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f14383b = "market:com.huawei.appmarket";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final Set<String> f14384c;

    static {
        HashSet hashSet = new HashSet();
        f14384c = hashSet;
        hashSet.add(f14383b);
        f14382a = DesugarCollections.unmodifiableSet(hashSet);
    }
}
