package com.google.protobuf;

/* JADX INFO: loaded from: classes.dex */
public final class UInt64ValueKtKt {
    /* JADX INFO: renamed from: -initializeuInt64Value, reason: not valid java name */
    public static final UInt64Value m184initializeuInt64Value(pc.l<? super UInt64ValueKt.Dsl, cc.r> lVar) {
        UInt64ValueKt.Dsl dsl_create = UInt64ValueKt.Dsl.Companion._create(UInt64Value.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final UInt64Value copy(UInt64Value uInt64Value, pc.l<? super UInt64ValueKt.Dsl, cc.r> lVar) {
        UInt64ValueKt.Dsl dsl_create = UInt64ValueKt.Dsl.Companion._create(uInt64Value.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
