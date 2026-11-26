package com.google.protobuf;

/* JADX INFO: loaded from: classes.dex */
public final class DurationKtKt {
    /* JADX INFO: renamed from: -initializeduration, reason: not valid java name */
    public static final Duration m165initializeduration(pc.l<? super DurationKt.Dsl, cc.r> lVar) {
        DurationKt.Dsl dsl_create = DurationKt.Dsl.Companion._create(Duration.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final Duration copy(Duration duration, pc.l<? super DurationKt.Dsl, cc.r> lVar) {
        DurationKt.Dsl dsl_create = DurationKt.Dsl.Companion._create(duration.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
