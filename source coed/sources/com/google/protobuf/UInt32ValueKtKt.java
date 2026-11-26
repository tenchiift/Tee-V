package com.google.protobuf;

/* JADX INFO: loaded from: classes.dex */
public final class UInt32ValueKtKt {
    /* JADX INFO: renamed from: -initializeuInt32Value, reason: not valid java name */
    public static final UInt32Value m183initializeuInt32Value(pc.l<? super UInt32ValueKt.Dsl, cc.r> lVar) {
        UInt32ValueKt.Dsl dsl_create = UInt32ValueKt.Dsl.Companion._create(UInt32Value.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final UInt32Value copy(UInt32Value uInt32Value, pc.l<? super UInt32ValueKt.Dsl, cc.r> lVar) {
        UInt32ValueKt.Dsl dsl_create = UInt32ValueKt.Dsl.Companion._create(uInt32Value.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
