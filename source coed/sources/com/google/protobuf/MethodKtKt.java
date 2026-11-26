package com.google.protobuf;

/* JADX INFO: loaded from: classes.dex */
public final class MethodKtKt {
    /* JADX INFO: renamed from: -initializemethod, reason: not valid java name */
    public static final Method m175initializemethod(pc.l<? super MethodKt.Dsl, cc.r> lVar) {
        MethodKt.Dsl dsl_create = MethodKt.Dsl.Companion._create(Method.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final Method copy(Method method, pc.l<? super MethodKt.Dsl, cc.r> lVar) {
        MethodKt.Dsl dsl_create = MethodKt.Dsl.Companion._create(method.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
