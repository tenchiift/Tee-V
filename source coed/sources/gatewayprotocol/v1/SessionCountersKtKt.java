package gatewayprotocol.v1;

import cc.r;
import pc.l;

/* JADX INFO: loaded from: classes3.dex */
public final class SessionCountersKtKt {
    /* JADX INFO: renamed from: -initializesessionCounters, reason: not valid java name */
    public static final SessionCountersOuterClass.SessionCounters m307initializesessionCounters(l<? super SessionCountersKt.Dsl, r> lVar) {
        SessionCountersKt.Dsl dsl_create = SessionCountersKt.Dsl.Companion._create(SessionCountersOuterClass.SessionCounters.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final SessionCountersOuterClass.SessionCounters copy(SessionCountersOuterClass.SessionCounters sessionCounters, l<? super SessionCountersKt.Dsl, r> lVar) {
        SessionCountersKt.Dsl dsl_create = SessionCountersKt.Dsl.Companion._create(sessionCounters.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
