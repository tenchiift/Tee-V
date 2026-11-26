package gatewayprotocol.v1;

import cc.r;
import pc.l;

/* JADX INFO: loaded from: classes3.dex */
public final class InstallReferrerKtKt {
    /* JADX INFO: renamed from: -initializeinstallReferrer, reason: not valid java name */
    public static final InitializationRequestOuterClass.InstallReferrer m291initializeinstallReferrer(l<? super InstallReferrerKt.Dsl, r> lVar) {
        InstallReferrerKt.Dsl dsl_create = InstallReferrerKt.Dsl.Companion._create(InitializationRequestOuterClass.InstallReferrer.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final InitializationRequestOuterClass.InstallReferrer copy(InitializationRequestOuterClass.InstallReferrer installReferrer, l<? super InstallReferrerKt.Dsl, r> lVar) {
        InstallReferrerKt.Dsl dsl_create = InstallReferrerKt.Dsl.Companion._create(installReferrer.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
