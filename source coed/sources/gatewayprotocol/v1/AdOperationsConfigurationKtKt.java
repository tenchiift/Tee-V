package gatewayprotocol.v1;

import cc.r;
import pc.l;

/* JADX INFO: loaded from: classes3.dex */
public final class AdOperationsConfigurationKtKt {
    /* JADX INFO: renamed from: -initializeadOperationsConfiguration, reason: not valid java name */
    public static final NativeConfigurationOuterClass.AdOperationsConfiguration m254initializeadOperationsConfiguration(l<? super AdOperationsConfigurationKt.Dsl, r> lVar) {
        AdOperationsConfigurationKt.Dsl dsl_create = AdOperationsConfigurationKt.Dsl.Companion._create(NativeConfigurationOuterClass.AdOperationsConfiguration.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final NativeConfigurationOuterClass.AdOperationsConfiguration copy(NativeConfigurationOuterClass.AdOperationsConfiguration adOperationsConfiguration, l<? super AdOperationsConfigurationKt.Dsl, r> lVar) {
        AdOperationsConfigurationKt.Dsl dsl_create = AdOperationsConfigurationKt.Dsl.Companion._create(adOperationsConfiguration.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
