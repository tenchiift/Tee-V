package com.google.protobuf;

/* JADX INFO: loaded from: classes.dex */
public final class FieldMaskKtKt {
    /* JADX INFO: renamed from: -initializefieldMask, reason: not valid java name */
    public static final FieldMask m170initializefieldMask(pc.l<? super FieldMaskKt.Dsl, cc.r> lVar) {
        FieldMaskKt.Dsl dsl_create = FieldMaskKt.Dsl.Companion._create(FieldMask.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final FieldMask copy(FieldMask fieldMask, pc.l<? super FieldMaskKt.Dsl, cc.r> lVar) {
        FieldMaskKt.Dsl dsl_create = FieldMaskKt.Dsl.Companion._create(fieldMask.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
