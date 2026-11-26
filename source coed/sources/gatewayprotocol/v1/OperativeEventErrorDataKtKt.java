package gatewayprotocol.v1;

import cc.r;
import pc.l;

/* JADX INFO: loaded from: classes3.dex */
public final class OperativeEventErrorDataKtKt {
    /* JADX INFO: renamed from: -initializeoperativeEventErrorData, reason: not valid java name */
    public static final OperativeEventRequestOuterClass.OperativeEventErrorData m297initializeoperativeEventErrorData(l<? super OperativeEventErrorDataKt.Dsl, r> lVar) {
        OperativeEventErrorDataKt.Dsl dsl_create = OperativeEventErrorDataKt.Dsl.Companion._create(OperativeEventRequestOuterClass.OperativeEventErrorData.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final OperativeEventRequestOuterClass.OperativeEventErrorData copy(OperativeEventRequestOuterClass.OperativeEventErrorData operativeEventErrorData, l<? super OperativeEventErrorDataKt.Dsl, r> lVar) {
        OperativeEventErrorDataKt.Dsl dsl_create = OperativeEventErrorDataKt.Dsl.Companion._create(operativeEventErrorData.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
