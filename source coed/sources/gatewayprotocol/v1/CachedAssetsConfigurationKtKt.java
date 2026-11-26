package gatewayprotocol.v1;

import cc.r;
import pc.l;

/* JADX INFO: loaded from: classes3.dex */
public final class CachedAssetsConfigurationKtKt {
    /* JADX INFO: renamed from: -initializecachedAssetsConfiguration, reason: not valid java name */
    public static final NativeConfigurationOuterClass.CachedAssetsConfiguration m265initializecachedAssetsConfiguration(l<? super CachedAssetsConfigurationKt.Dsl, r> lVar) {
        CachedAssetsConfigurationKt.Dsl dsl_create = CachedAssetsConfigurationKt.Dsl.Companion._create(NativeConfigurationOuterClass.CachedAssetsConfiguration.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final NativeConfigurationOuterClass.CachedAssetsConfiguration copy(NativeConfigurationOuterClass.CachedAssetsConfiguration cachedAssetsConfiguration, l<? super CachedAssetsConfigurationKt.Dsl, r> lVar) {
        CachedAssetsConfigurationKt.Dsl dsl_create = CachedAssetsConfigurationKt.Dsl.Companion._create(cachedAssetsConfiguration.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
