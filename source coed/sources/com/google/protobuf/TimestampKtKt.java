package com.google.protobuf;

/* JADX INFO: loaded from: classes.dex */
public final class TimestampKtKt {
    /* JADX INFO: renamed from: -initializetimestamp, reason: not valid java name */
    public static final Timestamp m181initializetimestamp(pc.l<? super TimestampKt.Dsl, cc.r> lVar) {
        TimestampKt.Dsl dsl_create = TimestampKt.Dsl.Companion._create(Timestamp.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final Timestamp copy(Timestamp timestamp, pc.l<? super TimestampKt.Dsl, cc.r> lVar) {
        TimestampKt.Dsl dsl_create = TimestampKt.Dsl.Companion._create(timestamp.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
