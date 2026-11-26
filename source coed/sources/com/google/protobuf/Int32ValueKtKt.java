package com.google.protobuf;

/* JADX INFO: loaded from: classes.dex */
public final class Int32ValueKtKt {
    /* JADX INFO: renamed from: -initializeint32Value, reason: not valid java name */
    public static final Int32Value m172initializeint32Value(pc.l<? super Int32ValueKt.Dsl, cc.r> lVar) {
        Int32ValueKt.Dsl dsl_create = Int32ValueKt.Dsl.Companion._create(Int32Value.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final Int32Value copy(Int32Value int32Value, pc.l<? super Int32ValueKt.Dsl, cc.r> lVar) {
        Int32ValueKt.Dsl dsl_create = Int32ValueKt.Dsl.Companion._create(int32Value.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
