package gatewayprotocol.v1;

import cc.r;
import pc.l;

/* JADX INFO: loaded from: classes3.dex */
public final class PrivacyUpdateResponseKtKt {
    /* JADX INFO: renamed from: -initializeprivacyUpdateResponse, reason: not valid java name */
    public static final PrivacyUpdateResponseOuterClass.PrivacyUpdateResponse m302initializeprivacyUpdateResponse(l<? super PrivacyUpdateResponseKt.Dsl, r> lVar) {
        PrivacyUpdateResponseKt.Dsl dsl_create = PrivacyUpdateResponseKt.Dsl.Companion._create(PrivacyUpdateResponseOuterClass.PrivacyUpdateResponse.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final PrivacyUpdateResponseOuterClass.PrivacyUpdateResponse copy(PrivacyUpdateResponseOuterClass.PrivacyUpdateResponse privacyUpdateResponse, l<? super PrivacyUpdateResponseKt.Dsl, r> lVar) {
        PrivacyUpdateResponseKt.Dsl dsl_create = PrivacyUpdateResponseKt.Dsl.Companion._create(privacyUpdateResponse.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
