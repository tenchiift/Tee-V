package gatewayprotocol.v1;

import cc.r;
import pc.l;

/* JADX INFO: loaded from: classes3.dex */
public final class RequestTimeoutPolicyKtKt {
    /* JADX INFO: renamed from: -initializerequestTimeoutPolicy, reason: not valid java name */
    public static final NativeConfigurationOuterClass.RequestTimeoutPolicy m305initializerequestTimeoutPolicy(l<? super RequestTimeoutPolicyKt.Dsl, r> lVar) {
        RequestTimeoutPolicyKt.Dsl dsl_create = RequestTimeoutPolicyKt.Dsl.Companion._create(NativeConfigurationOuterClass.RequestTimeoutPolicy.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final NativeConfigurationOuterClass.RequestTimeoutPolicy copy(NativeConfigurationOuterClass.RequestTimeoutPolicy requestTimeoutPolicy, l<? super RequestTimeoutPolicyKt.Dsl, r> lVar) {
        RequestTimeoutPolicyKt.Dsl dsl_create = RequestTimeoutPolicyKt.Dsl.Companion._create(requestTimeoutPolicy.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
