package com.google.protobuf;

/* JADX INFO: loaded from: classes.dex */
public final class SourceContextKtKt {
    /* JADX INFO: renamed from: -initializesourceContext, reason: not valid java name */
    public static final SourceContext m178initializesourceContext(pc.l<? super SourceContextKt.Dsl, cc.r> lVar) {
        SourceContextKt.Dsl dsl_create = SourceContextKt.Dsl.Companion._create(SourceContext.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final SourceContext copy(SourceContext sourceContext, pc.l<? super SourceContextKt.Dsl, cc.r> lVar) {
        SourceContextKt.Dsl dsl_create = SourceContextKt.Dsl.Companion._create(sourceContext.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
