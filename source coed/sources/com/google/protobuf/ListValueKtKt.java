package com.google.protobuf;

/* JADX INFO: loaded from: classes.dex */
public final class ListValueKtKt {
    /* JADX INFO: renamed from: -initializelistValue, reason: not valid java name */
    public static final ListValue m174initializelistValue(pc.l<? super ListValueKt.Dsl, cc.r> lVar) {
        ListValueKt.Dsl dsl_create = ListValueKt.Dsl.Companion._create(ListValue.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final ListValue copy(ListValue listValue, pc.l<? super ListValueKt.Dsl, cc.r> lVar) {
        ListValueKt.Dsl dsl_create = ListValueKt.Dsl.Companion._create(listValue.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
