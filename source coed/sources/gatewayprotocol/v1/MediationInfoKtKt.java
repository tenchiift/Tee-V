package gatewayprotocol.v1;

import cc.r;
import pc.l;

/* JADX INFO: loaded from: classes3.dex */
public final class MediationInfoKtKt {
    /* JADX INFO: renamed from: -initializemediationInfo, reason: not valid java name */
    public static final MediationInfoOuterClass.MediationInfo m293initializemediationInfo(l<? super MediationInfoKt.Dsl, r> lVar) {
        MediationInfoKt.Dsl dsl_create = MediationInfoKt.Dsl.Companion._create(MediationInfoOuterClass.MediationInfo.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final MediationInfoOuterClass.MediationInfo copy(MediationInfoOuterClass.MediationInfo mediationInfo, l<? super MediationInfoKt.Dsl, r> lVar) {
        MediationInfoKt.Dsl dsl_create = MediationInfoKt.Dsl.Companion._create(mediationInfo.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
