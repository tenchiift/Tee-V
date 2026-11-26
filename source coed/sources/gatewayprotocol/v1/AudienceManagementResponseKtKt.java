package gatewayprotocol.v1;

import cc.r;
import pc.l;

/* JADX INFO: loaded from: classes3.dex */
public final class AudienceManagementResponseKtKt {
    /* JADX INFO: renamed from: -initializeaudienceManagementResponse, reason: not valid java name */
    public static final AudienceManagementResponseOuterClass.AudienceManagementResponse m263initializeaudienceManagementResponse(l<? super AudienceManagementResponseKt.Dsl, r> lVar) {
        AudienceManagementResponseKt.Dsl dsl_create = AudienceManagementResponseKt.Dsl.Companion._create(AudienceManagementResponseOuterClass.AudienceManagementResponse.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final AudienceManagementResponseOuterClass.AudienceManagementResponse copy(AudienceManagementResponseOuterClass.AudienceManagementResponse audienceManagementResponse, l<? super AudienceManagementResponseKt.Dsl, r> lVar) {
        AudienceManagementResponseKt.Dsl dsl_create = AudienceManagementResponseKt.Dsl.Companion._create(audienceManagementResponse.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final ErrorOuterClass.Error getErrorOrNull(AudienceManagementResponseOuterClass.AudienceManagementResponseOrBuilder audienceManagementResponseOrBuilder) {
        if (audienceManagementResponseOrBuilder.hasError()) {
            return audienceManagementResponseOrBuilder.getError();
        }
        return null;
    }
}
