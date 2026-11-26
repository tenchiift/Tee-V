package gatewayprotocol.v1;

import cc.r;
import pc.l;

/* JADX INFO: loaded from: classes3.dex */
public final class LimitedSessionTokenKtKt {
    /* JADX INFO: renamed from: -initializelimitedSessionToken, reason: not valid java name */
    public static final UniversalRequestOuterClass.LimitedSessionToken m292initializelimitedSessionToken(l<? super LimitedSessionTokenKt.Dsl, r> lVar) {
        LimitedSessionTokenKt.Dsl dsl_create = LimitedSessionTokenKt.Dsl.Companion._create(UniversalRequestOuterClass.LimitedSessionToken.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final UniversalRequestOuterClass.LimitedSessionToken copy(UniversalRequestOuterClass.LimitedSessionToken limitedSessionToken, l<? super LimitedSessionTokenKt.Dsl, r> lVar) {
        LimitedSessionTokenKt.Dsl dsl_create = LimitedSessionTokenKt.Dsl.Companion._create(limitedSessionToken.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
