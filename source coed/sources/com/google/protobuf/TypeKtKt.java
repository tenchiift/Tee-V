package com.google.protobuf;

/* JADX INFO: loaded from: classes.dex */
public final class TypeKtKt {
    /* JADX INFO: renamed from: -initializetype, reason: not valid java name */
    public static final Type m182initializetype(pc.l<? super TypeKt.Dsl, cc.r> lVar) {
        TypeKt.Dsl dsl_create = TypeKt.Dsl.Companion._create(Type.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final Type copy(Type type, pc.l<? super TypeKt.Dsl, cc.r> lVar) {
        TypeKt.Dsl dsl_create = TypeKt.Dsl.Companion._create(type.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final SourceContext getSourceContextOrNull(TypeOrBuilder typeOrBuilder) {
        if (typeOrBuilder.hasSourceContext()) {
            return typeOrBuilder.getSourceContext();
        }
        return null;
    }
}
