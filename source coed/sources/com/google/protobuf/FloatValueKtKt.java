package com.google.protobuf;

/* JADX INFO: loaded from: classes.dex */
public final class FloatValueKtKt {
    /* JADX INFO: renamed from: -initializefloatValue, reason: not valid java name */
    public static final FloatValue m171initializefloatValue(pc.l<? super FloatValueKt.Dsl, cc.r> lVar) {
        FloatValueKt.Dsl dsl_create = FloatValueKt.Dsl.Companion._create(FloatValue.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final FloatValue copy(FloatValue floatValue, pc.l<? super FloatValueKt.Dsl, cc.r> lVar) {
        FloatValueKt.Dsl dsl_create = FloatValueKt.Dsl.Companion._create(floatValue.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
