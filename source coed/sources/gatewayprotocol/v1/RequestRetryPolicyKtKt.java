package gatewayprotocol.v1;

import cc.r;
import pc.l;

/* JADX INFO: loaded from: classes3.dex */
public final class RequestRetryPolicyKtKt {
    /* JADX INFO: renamed from: -initializerequestRetryPolicy, reason: not valid java name */
    public static final NativeConfigurationOuterClass.RequestRetryPolicy m304initializerequestRetryPolicy(l<? super RequestRetryPolicyKt.Dsl, r> lVar) {
        RequestRetryPolicyKt.Dsl dsl_create = RequestRetryPolicyKt.Dsl.Companion._create(NativeConfigurationOuterClass.RequestRetryPolicy.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final NativeConfigurationOuterClass.RequestRetryPolicy copy(NativeConfigurationOuterClass.RequestRetryPolicy requestRetryPolicy, l<? super RequestRetryPolicyKt.Dsl, r> lVar) {
        RequestRetryPolicyKt.Dsl dsl_create = RequestRetryPolicyKt.Dsl.Companion._create(requestRetryPolicy.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
