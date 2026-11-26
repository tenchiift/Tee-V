package com.google.protobuf;

/* JADX INFO: loaded from: classes.dex */
public final class EmptyKtKt {
    /* JADX INFO: renamed from: -initializeempty, reason: not valid java name */
    public static final Empty m166initializeempty(pc.l<? super EmptyKt.Dsl, cc.r> lVar) {
        EmptyKt.Dsl dsl_create = EmptyKt.Dsl.Companion._create(Empty.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final Empty copy(Empty empty, pc.l<? super EmptyKt.Dsl, cc.r> lVar) {
        EmptyKt.Dsl dsl_create = EmptyKt.Dsl.Companion._create(empty.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
