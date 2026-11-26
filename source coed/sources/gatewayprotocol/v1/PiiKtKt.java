package gatewayprotocol.v1;

import cc.r;
import pc.l;

/* JADX INFO: loaded from: classes3.dex */
public final class PiiKtKt {
    /* JADX INFO: renamed from: -initializepii, reason: not valid java name */
    public static final PiiOuterClass.Pii m299initializepii(l<? super PiiKt.Dsl, r> lVar) {
        PiiKt.Dsl dsl_create = PiiKt.Dsl.Companion._create(PiiOuterClass.Pii.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final PiiOuterClass.Pii copy(PiiOuterClass.Pii pii, l<? super PiiKt.Dsl, r> lVar) {
        PiiKt.Dsl dsl_create = PiiKt.Dsl.Companion._create(pii.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
