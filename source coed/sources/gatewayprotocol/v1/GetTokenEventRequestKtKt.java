package gatewayprotocol.v1;

import cc.r;
import pc.l;

/* JADX INFO: loaded from: classes3.dex */
public final class GetTokenEventRequestKtKt {
    /* JADX INFO: renamed from: -initializegetTokenEventRequest, reason: not valid java name */
    public static final GetTokenEventRequestOuterClass.GetTokenEventRequest m283initializegetTokenEventRequest(l<? super GetTokenEventRequestKt.Dsl, r> lVar) {
        GetTokenEventRequestKt.Dsl dsl_create = GetTokenEventRequestKt.Dsl.Companion._create(GetTokenEventRequestOuterClass.GetTokenEventRequest.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final GetTokenEventRequestOuterClass.GetTokenEventRequest copy(GetTokenEventRequestOuterClass.GetTokenEventRequest getTokenEventRequest, l<? super GetTokenEventRequestKt.Dsl, r> lVar) {
        GetTokenEventRequestKt.Dsl dsl_create = GetTokenEventRequestKt.Dsl.Companion._create(getTokenEventRequest.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
