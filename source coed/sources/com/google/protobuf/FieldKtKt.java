package com.google.protobuf;

/* JADX INFO: loaded from: classes.dex */
public final class FieldKtKt {
    /* JADX INFO: renamed from: -initializefield, reason: not valid java name */
    public static final Field m169initializefield(pc.l<? super FieldKt.Dsl, cc.r> lVar) {
        FieldKt.Dsl dsl_create = FieldKt.Dsl.Companion._create(Field.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final Field copy(Field field, pc.l<? super FieldKt.Dsl, cc.r> lVar) {
        FieldKt.Dsl dsl_create = FieldKt.Dsl.Companion._create(field.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
