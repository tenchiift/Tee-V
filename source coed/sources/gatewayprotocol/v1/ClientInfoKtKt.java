package gatewayprotocol.v1;

import cc.r;
import pc.l;

/* JADX INFO: loaded from: classes3.dex */
public final class ClientInfoKtKt {
    /* JADX INFO: renamed from: -initializeclientInfo, reason: not valid java name */
    public static final ClientInfoOuterClass.ClientInfo m270initializeclientInfo(l<? super ClientInfoKt.Dsl, r> lVar) {
        ClientInfoKt.Dsl dsl_create = ClientInfoKt.Dsl.Companion._create(ClientInfoOuterClass.ClientInfo.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final ClientInfoOuterClass.ClientInfo copy(ClientInfoOuterClass.ClientInfo clientInfo, l<? super ClientInfoKt.Dsl, r> lVar) {
        ClientInfoKt.Dsl dsl_create = ClientInfoKt.Dsl.Companion._create(clientInfo.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
