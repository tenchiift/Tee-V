package gatewayprotocol.v1;

import cc.r;
import pc.l;

/* JADX INFO: loaded from: classes3.dex */
public final class PrivacyUpdateRequestKtKt {
    /* JADX INFO: renamed from: -initializeprivacyUpdateRequest, reason: not valid java name */
    public static final PrivacyUpdateRequestOuterClass.PrivacyUpdateRequest m301initializeprivacyUpdateRequest(l<? super PrivacyUpdateRequestKt.Dsl, r> lVar) {
        PrivacyUpdateRequestKt.Dsl dsl_create = PrivacyUpdateRequestKt.Dsl.Companion._create(PrivacyUpdateRequestOuterClass.PrivacyUpdateRequest.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final PrivacyUpdateRequestOuterClass.PrivacyUpdateRequest copy(PrivacyUpdateRequestOuterClass.PrivacyUpdateRequest privacyUpdateRequest, l<? super PrivacyUpdateRequestKt.Dsl, r> lVar) {
        PrivacyUpdateRequestKt.Dsl dsl_create = PrivacyUpdateRequestKt.Dsl.Companion._create(privacyUpdateRequest.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
