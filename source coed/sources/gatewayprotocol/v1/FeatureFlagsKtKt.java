package gatewayprotocol.v1;

import cc.r;
import pc.l;

/* JADX INFO: loaded from: classes3.dex */
public final class FeatureFlagsKtKt {
    /* JADX INFO: renamed from: -initializefeatureFlags, reason: not valid java name */
    public static final NativeConfigurationOuterClass.FeatureFlags m282initializefeatureFlags(l<? super FeatureFlagsKt.Dsl, r> lVar) {
        FeatureFlagsKt.Dsl dsl_create = FeatureFlagsKt.Dsl.Companion._create(NativeConfigurationOuterClass.FeatureFlags.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final NativeConfigurationOuterClass.FeatureFlags copy(NativeConfigurationOuterClass.FeatureFlags featureFlags, l<? super FeatureFlagsKt.Dsl, r> lVar) {
        FeatureFlagsKt.Dsl dsl_create = FeatureFlagsKt.Dsl.Companion._create(featureFlags.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
