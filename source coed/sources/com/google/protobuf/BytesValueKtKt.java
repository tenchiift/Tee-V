package com.google.protobuf;

/* JADX INFO: loaded from: classes.dex */
public final class BytesValueKtKt {
    /* JADX INFO: renamed from: -initializebytesValue, reason: not valid java name */
    public static final BytesValue m163initializebytesValue(pc.l<? super BytesValueKt.Dsl, cc.r> lVar) {
        BytesValueKt.Dsl dsl_create = BytesValueKt.Dsl.Companion._create(BytesValue.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final BytesValue copy(BytesValue bytesValue, pc.l<? super BytesValueKt.Dsl, cc.r> lVar) {
        BytesValueKt.Dsl dsl_create = BytesValueKt.Dsl.Companion._create(bytesValue.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
