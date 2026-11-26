package com.google.protobuf;

/* JADX INFO: loaded from: classes.dex */
public final class MixinKtKt {
    /* JADX INFO: renamed from: -initializemixin, reason: not valid java name */
    public static final Mixin m176initializemixin(pc.l<? super MixinKt.Dsl, cc.r> lVar) {
        MixinKt.Dsl dsl_create = MixinKt.Dsl.Companion._create(Mixin.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final Mixin copy(Mixin mixin, pc.l<? super MixinKt.Dsl, cc.r> lVar) {
        MixinKt.Dsl dsl_create = MixinKt.Dsl.Companion._create(mixin.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
