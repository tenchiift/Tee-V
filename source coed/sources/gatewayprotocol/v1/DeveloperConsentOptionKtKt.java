package gatewayprotocol.v1;

import cc.r;
import pc.l;

/* JADX INFO: loaded from: classes3.dex */
public final class DeveloperConsentOptionKtKt {
    /* JADX INFO: renamed from: -initializedeveloperConsentOption, reason: not valid java name */
    public static final DeveloperConsentOuterClass.DeveloperConsentOption m273initializedeveloperConsentOption(l<? super DeveloperConsentOptionKt.Dsl, r> lVar) {
        DeveloperConsentOptionKt.Dsl dsl_create = DeveloperConsentOptionKt.Dsl.Companion._create(DeveloperConsentOuterClass.DeveloperConsentOption.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final DeveloperConsentOuterClass.DeveloperConsentOption copy(DeveloperConsentOuterClass.DeveloperConsentOption developerConsentOption, l<? super DeveloperConsentOptionKt.Dsl, r> lVar) {
        DeveloperConsentOptionKt.Dsl dsl_create = DeveloperConsentOptionKt.Dsl.Companion._create(developerConsentOption.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
