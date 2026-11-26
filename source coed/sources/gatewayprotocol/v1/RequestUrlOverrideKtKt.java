package gatewayprotocol.v1;

import cc.r;
import pc.l;

/* JADX INFO: loaded from: classes3.dex */
public final class RequestUrlOverrideKtKt {
    /* JADX INFO: renamed from: -initializerequestUrlOverride, reason: not valid java name */
    public static final InitializationResponseOuterClass.RequestUrlOverride m306initializerequestUrlOverride(l<? super RequestUrlOverrideKt.Dsl, r> lVar) {
        RequestUrlOverrideKt.Dsl dsl_create = RequestUrlOverrideKt.Dsl.Companion._create(InitializationResponseOuterClass.RequestUrlOverride.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final InitializationResponseOuterClass.RequestUrlOverride copy(InitializationResponseOuterClass.RequestUrlOverride requestUrlOverride, l<? super RequestUrlOverrideKt.Dsl, r> lVar) {
        RequestUrlOverrideKt.Dsl dsl_create = RequestUrlOverrideKt.Dsl.Companion._create(requestUrlOverride.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
