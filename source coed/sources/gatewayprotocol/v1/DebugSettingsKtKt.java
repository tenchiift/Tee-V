package gatewayprotocol.v1;

import cc.r;
import pc.l;

/* JADX INFO: loaded from: classes3.dex */
public final class DebugSettingsKtKt {
    /* JADX INFO: renamed from: -initializedebugSettings, reason: not valid java name */
    public static final NativeConfigurationOuterClass.DebugSettings m271initializedebugSettings(l<? super DebugSettingsKt.Dsl, r> lVar) {
        DebugSettingsKt.Dsl dsl_create = DebugSettingsKt.Dsl.Companion._create(NativeConfigurationOuterClass.DebugSettings.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final NativeConfigurationOuterClass.DebugSettings copy(NativeConfigurationOuterClass.DebugSettings debugSettings, l<? super DebugSettingsKt.Dsl, r> lVar) {
        DebugSettingsKt.Dsl dsl_create = DebugSettingsKt.Dsl.Companion._create(debugSettings.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
