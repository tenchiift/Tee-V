package com.huawei.openalliance.ad.ppskit.constant;

import j$.util.DesugarCollections;
import java.util.HashSet;
import java.util.Set;

/* JADX INFO: loaded from: classes3.dex */
public class bc {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Set<String> f14378a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f14379b = "com.android.browser";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f14380c = "com.huawei.browser";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final Set<String> f14381d;

    static {
        HashSet hashSet = new HashSet();
        f14381d = hashSet;
        hashSet.add(f14379b);
        hashSet.add("com.huawei.browser");
        f14378a = DesugarCollections.unmodifiableSet(hashSet);
    }
}
