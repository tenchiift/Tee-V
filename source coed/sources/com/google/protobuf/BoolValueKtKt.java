package com.google.protobuf;

/* JADX INFO: loaded from: classes.dex */
public final class BoolValueKtKt {
    /* JADX INFO: renamed from: -initializeboolValue, reason: not valid java name */
    public static final BoolValue m162initializeboolValue(pc.l<? super BoolValueKt.Dsl, cc.r> lVar) {
        BoolValueKt.Dsl dsl_create = BoolValueKt.Dsl.Companion._create(BoolValue.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final BoolValue copy(BoolValue boolValue, pc.l<? super BoolValueKt.Dsl, cc.r> lVar) {
        BoolValueKt.Dsl dsl_create = BoolValueKt.Dsl.Companion._create(boolValue.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
