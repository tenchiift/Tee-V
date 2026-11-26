package com.google.protobuf;

/* JADX INFO: loaded from: classes.dex */
public final class StringValueKtKt {
    /* JADX INFO: renamed from: -initializestringValue, reason: not valid java name */
    public static final StringValue m179initializestringValue(pc.l<? super StringValueKt.Dsl, cc.r> lVar) {
        StringValueKt.Dsl dsl_create = StringValueKt.Dsl.Companion._create(StringValue.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final StringValue copy(StringValue stringValue, pc.l<? super StringValueKt.Dsl, cc.r> lVar) {
        StringValueKt.Dsl dsl_create = StringValueKt.Dsl.Companion._create(stringValue.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
