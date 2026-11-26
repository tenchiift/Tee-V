package com.google.protobuf;

/* JADX INFO: loaded from: classes.dex */
public final class DoubleValueKtKt {
    /* JADX INFO: renamed from: -initializedoubleValue, reason: not valid java name */
    public static final DoubleValue m164initializedoubleValue(pc.l<? super DoubleValueKt.Dsl, cc.r> lVar) {
        DoubleValueKt.Dsl dsl_create = DoubleValueKt.Dsl.Companion._create(DoubleValue.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final DoubleValue copy(DoubleValue doubleValue, pc.l<? super DoubleValueKt.Dsl, cc.r> lVar) {
        DoubleValueKt.Dsl dsl_create = DoubleValueKt.Dsl.Companion._create(doubleValue.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
