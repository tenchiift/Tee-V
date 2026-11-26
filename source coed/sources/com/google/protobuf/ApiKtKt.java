package com.google.protobuf;

/* JADX INFO: loaded from: classes.dex */
public final class ApiKtKt {
    /* JADX INFO: renamed from: -initializeapi, reason: not valid java name */
    public static final Api m161initializeapi(pc.l<? super ApiKt.Dsl, cc.r> lVar) {
        ApiKt.Dsl dsl_create = ApiKt.Dsl.Companion._create(Api.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final Api copy(Api api, pc.l<? super ApiKt.Dsl, cc.r> lVar) {
        ApiKt.Dsl dsl_create = ApiKt.Dsl.Companion._create(api.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final SourceContext getSourceContextOrNull(ApiOrBuilder apiOrBuilder) {
        if (apiOrBuilder.hasSourceContext()) {
            return apiOrBuilder.getSourceContext();
        }
        return null;
    }
}
