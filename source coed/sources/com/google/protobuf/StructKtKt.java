package com.google.protobuf;

/* JADX INFO: loaded from: classes.dex */
public final class StructKtKt {
    /* JADX INFO: renamed from: -initializestruct, reason: not valid java name */
    public static final Struct m180initializestruct(pc.l<? super StructKt.Dsl, cc.r> lVar) {
        StructKt.Dsl dsl_create = StructKt.Dsl.Companion._create(Struct.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final Struct copy(Struct struct, pc.l<? super StructKt.Dsl, cc.r> lVar) {
        StructKt.Dsl dsl_create = StructKt.Dsl.Companion._create(struct.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
