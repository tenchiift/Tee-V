package com.google.protobuf;

/* JADX INFO: loaded from: classes.dex */
public final class AnyKtKt {
    /* JADX INFO: renamed from: -initializeany, reason: not valid java name */
    public static final Any m160initializeany(pc.l<? super AnyKt.Dsl, cc.r> lVar) {
        AnyKt.Dsl dsl_create = AnyKt.Dsl.Companion._create(Any.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final Any copy(Any any, pc.l<? super AnyKt.Dsl, cc.r> lVar) {
        AnyKt.Dsl dsl_create = AnyKt.Dsl.Companion._create(any.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
