package gatewayprotocol.v1;

import cc.r;
import pc.l;

/* JADX INFO: loaded from: classes3.dex */
public final class NetworkCapabilityTransportsKtKt {
    /* JADX INFO: renamed from: -initializenetworkCapabilityTransports, reason: not valid java name */
    public static final NetworkCapabilityTransportsOuterClass.NetworkCapabilityTransports m296initializenetworkCapabilityTransports(l<? super NetworkCapabilityTransportsKt.Dsl, r> lVar) {
        NetworkCapabilityTransportsKt.Dsl dsl_create = NetworkCapabilityTransportsKt.Dsl.Companion._create(NetworkCapabilityTransportsOuterClass.NetworkCapabilityTransports.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final NetworkCapabilityTransportsOuterClass.NetworkCapabilityTransports copy(NetworkCapabilityTransportsOuterClass.NetworkCapabilityTransports networkCapabilityTransports, l<? super NetworkCapabilityTransportsKt.Dsl, r> lVar) {
        NetworkCapabilityTransportsKt.Dsl dsl_create = NetworkCapabilityTransportsKt.Dsl.Companion._create(networkCapabilityTransports.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
