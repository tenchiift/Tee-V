package com.huawei.openalliance.ad.constant;

import j$.util.DesugarCollections;
import java.util.HashSet;
import java.util.Set;

/* JADX INFO: loaded from: classes3.dex */
public class z {
    public static final Set<String> Code;
    private static final String I = "com.huawei.browser";
    private static final String V = "com.android.browser";
    private static final Set<String> Z;

    static {
        HashSet hashSet = new HashSet();
        Z = hashSet;
        hashSet.add(V);
        hashSet.add("com.huawei.browser");
        Code = DesugarCollections.unmodifiableSet(hashSet);
    }
}
