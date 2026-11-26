package gatewayprotocol.v1;

import cc.r;
import pc.l;

/* JADX INFO: loaded from: classes3.dex */
public final class TokenCountersKtKt {
    /* JADX INFO: renamed from: -initializetokenCounters, reason: not valid java name */
    public static final HeaderBiddingTokenOuterClass.TokenCounters m313initializetokenCounters(l<? super TokenCountersKt.Dsl, r> lVar) {
        TokenCountersKt.Dsl dsl_create = TokenCountersKt.Dsl.Companion._create(HeaderBiddingTokenOuterClass.TokenCounters.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final HeaderBiddingTokenOuterClass.TokenCounters copy(HeaderBiddingTokenOuterClass.TokenCounters tokenCounters, l<? super TokenCountersKt.Dsl, r> lVar) {
        TokenCountersKt.Dsl dsl_create = TokenCountersKt.Dsl.Companion._create(tokenCounters.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
