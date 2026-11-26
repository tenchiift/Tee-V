package com.google.protobuf;

/* JADX INFO: loaded from: classes.dex */
public final class EnumValueKtKt {
    /* JADX INFO: renamed from: -initializeenumValue, reason: not valid java name */
    public static final EnumValue m168initializeenumValue(pc.l<? super EnumValueKt.Dsl, cc.r> lVar) {
        EnumValueKt.Dsl dsl_create = EnumValueKt.Dsl.Companion._create(EnumValue.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final EnumValue copy(EnumValue enumValue, pc.l<? super EnumValueKt.Dsl, cc.r> lVar) {
        EnumValueKt.Dsl dsl_create = EnumValueKt.Dsl.Companion._create(enumValue.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
