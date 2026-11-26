package gatewayprotocol.v1;

import cc.r;
import pc.l;

/* JADX INFO: loaded from: classes3.dex */
public final class DiagnosticEventRequestKtKt {
    /* JADX INFO: renamed from: -initializediagnosticEventRequest, reason: not valid java name */
    public static final DiagnosticEventRequestOuterClass.DiagnosticEventRequest m275initializediagnosticEventRequest(l<? super DiagnosticEventRequestKt.Dsl, r> lVar) {
        DiagnosticEventRequestKt.Dsl dsl_create = DiagnosticEventRequestKt.Dsl.Companion._create(DiagnosticEventRequestOuterClass.DiagnosticEventRequest.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final DiagnosticEventRequestOuterClass.DiagnosticEventRequest copy(DiagnosticEventRequestOuterClass.DiagnosticEventRequest diagnosticEventRequest, l<? super DiagnosticEventRequestKt.Dsl, r> lVar) {
        DiagnosticEventRequestKt.Dsl dsl_create = DiagnosticEventRequestKt.Dsl.Companion._create(diagnosticEventRequest.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
