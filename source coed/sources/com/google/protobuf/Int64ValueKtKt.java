package com.google.protobuf;

/* JADX INFO: loaded from: classes.dex */
public final class Int64ValueKtKt {
    /* JADX INFO: renamed from: -initializeint64Value, reason: not valid java name */
    public static final Int64Value m173initializeint64Value(pc.l<? super Int64ValueKt.Dsl, cc.r> lVar) {
        Int64ValueKt.Dsl dsl_create = Int64ValueKt.Dsl.Companion._create(Int64Value.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final Int64Value copy(Int64Value int64Value, pc.l<? super Int64ValueKt.Dsl, cc.r> lVar) {
        Int64ValueKt.Dsl dsl_create = Int64ValueKt.Dsl.Companion._create(int64Value.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
