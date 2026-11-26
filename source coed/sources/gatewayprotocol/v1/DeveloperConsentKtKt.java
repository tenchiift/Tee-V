package gatewayprotocol.v1;

import cc.r;
import pc.l;

/* JADX INFO: loaded from: classes3.dex */
public final class DeveloperConsentKtKt {
    /* JADX INFO: renamed from: -initializedeveloperConsent, reason: not valid java name */
    public static final DeveloperConsentOuterClass.DeveloperConsent m272initializedeveloperConsent(l<? super DeveloperConsentKt.Dsl, r> lVar) {
        DeveloperConsentKt.Dsl dsl_create = DeveloperConsentKt.Dsl.Companion._create(DeveloperConsentOuterClass.DeveloperConsent.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final DeveloperConsentOuterClass.DeveloperConsent copy(DeveloperConsentOuterClass.DeveloperConsent developerConsent, l<? super DeveloperConsentKt.Dsl, r> lVar) {
        DeveloperConsentKt.Dsl dsl_create = DeveloperConsentKt.Dsl.Companion._create(developerConsent.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
