package com.unity3d.ads.datastore;

import cc.r;
import pc.l;

/* JADX INFO: loaded from: classes3.dex */
public final class ByteStringStoreKtKt {
    /* JADX INFO: renamed from: -initializebyteStringStore, reason: not valid java name */
    public static final ByteStringStoreOuterClass.ByteStringStore m227initializebyteStringStore(l<? super ByteStringStoreKt.Dsl, r> lVar) {
        ByteStringStoreKt.Dsl dsl_create = ByteStringStoreKt.Dsl.Companion._create(ByteStringStoreOuterClass.ByteStringStore.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final ByteStringStoreOuterClass.ByteStringStore copy(ByteStringStoreOuterClass.ByteStringStore byteStringStore, l<? super ByteStringStoreKt.Dsl, r> lVar) {
        ByteStringStoreKt.Dsl dsl_create = ByteStringStoreKt.Dsl.Companion._create(byteStringStore.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
