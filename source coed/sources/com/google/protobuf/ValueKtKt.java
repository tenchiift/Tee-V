package com.google.protobuf;

/* JADX INFO: loaded from: classes.dex */
public final class ValueKtKt {
    /* JADX INFO: renamed from: -initializevalue, reason: not valid java name */
    public static final Value m185initializevalue(pc.l<? super ValueKt.Dsl, cc.r> lVar) {
        ValueKt.Dsl dsl_create = ValueKt.Dsl.Companion._create(Value.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final Value copy(Value value, pc.l<? super ValueKt.Dsl, cc.r> lVar) {
        ValueKt.Dsl dsl_create = ValueKt.Dsl.Companion._create(value.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final ListValue getListValueOrNull(ValueOrBuilder valueOrBuilder) {
        if (valueOrBuilder.hasListValue()) {
            return valueOrBuilder.getListValue();
        }
        return null;
    }

    public static final Struct getStructValueOrNull(ValueOrBuilder valueOrBuilder) {
        if (valueOrBuilder.hasStructValue()) {
            return valueOrBuilder.getStructValue();
        }
        return null;
    }
}
