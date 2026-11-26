package com.google.protobuf;

/* JADX INFO: loaded from: classes.dex */
public final class OptionKtKt {
    /* JADX INFO: renamed from: -initializeoption, reason: not valid java name */
    public static final Option m177initializeoption(pc.l<? super OptionKt.Dsl, cc.r> lVar) {
        OptionKt.Dsl dsl_create = OptionKt.Dsl.Companion._create(Option.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final Option copy(Option option, pc.l<? super OptionKt.Dsl, cc.r> lVar) {
        OptionKt.Dsl dsl_create = OptionKt.Dsl.Companion._create(option.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final Any getValueOrNull(OptionOrBuilder optionOrBuilder) {
        if (optionOrBuilder.hasValue()) {
            return optionOrBuilder.getValue();
        }
        return null;
    }
}
