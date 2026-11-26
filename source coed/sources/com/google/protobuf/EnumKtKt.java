package com.google.protobuf;

/* JADX INFO: loaded from: classes.dex */
public final class EnumKtKt {
    /* JADX INFO: renamed from: -initializeenum, reason: not valid java name */
    public static final Enum m167initializeenum(pc.l<? super EnumKt.Dsl, cc.r> lVar) {
        EnumKt.Dsl dsl_create = EnumKt.Dsl.Companion._create(Enum.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final Enum copy(Enum r10, pc.l<? super EnumKt.Dsl, cc.r> lVar) {
        EnumKt.Dsl dsl_create = EnumKt.Dsl.Companion._create(r10.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final SourceContext getSourceContextOrNull(EnumOrBuilder enumOrBuilder) {
        if (enumOrBuilder.hasSourceContext()) {
            return enumOrBuilder.getSourceContext();
        }
        return null;
    }
}
