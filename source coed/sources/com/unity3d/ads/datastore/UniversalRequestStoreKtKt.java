package com.unity3d.ads.datastore;

import cc.r;
import pc.l;

/* JADX INFO: loaded from: classes3.dex */
public final class UniversalRequestStoreKtKt {
    /* JADX INFO: renamed from: -initializeuniversalRequestStore, reason: not valid java name */
    public static final UniversalRequestStoreOuterClass.UniversalRequestStore m228initializeuniversalRequestStore(l<? super UniversalRequestStoreKt.Dsl, r> lVar) {
        UniversalRequestStoreKt.Dsl dsl_create = UniversalRequestStoreKt.Dsl.Companion._create(UniversalRequestStoreOuterClass.UniversalRequestStore.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final UniversalRequestStoreOuterClass.UniversalRequestStore copy(UniversalRequestStoreOuterClass.UniversalRequestStore universalRequestStore, l<? super UniversalRequestStoreKt.Dsl, r> lVar) {
        UniversalRequestStoreKt.Dsl dsl_create = UniversalRequestStoreKt.Dsl.Companion._create(universalRequestStore.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
