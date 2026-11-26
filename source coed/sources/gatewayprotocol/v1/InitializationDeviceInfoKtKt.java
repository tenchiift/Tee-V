package gatewayprotocol.v1;

import cc.r;
import pc.l;

/* JADX INFO: loaded from: classes3.dex */
public final class InitializationDeviceInfoKtKt {
    /* JADX INFO: renamed from: -initializeinitializationDeviceInfo, reason: not valid java name */
    public static final InitializationRequestOuterClass.InitializationDeviceInfo m288initializeinitializationDeviceInfo(l<? super InitializationDeviceInfoKt.Dsl, r> lVar) {
        InitializationDeviceInfoKt.Dsl dsl_create = InitializationDeviceInfoKt.Dsl.Companion._create(InitializationRequestOuterClass.InitializationDeviceInfo.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final InitializationRequestOuterClass.InitializationDeviceInfo copy(InitializationRequestOuterClass.InitializationDeviceInfo initializationDeviceInfo, l<? super InitializationDeviceInfoKt.Dsl, r> lVar) {
        InitializationDeviceInfoKt.Dsl dsl_create = InitializationDeviceInfoKt.Dsl.Companion._create(initializationDeviceInfo.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
