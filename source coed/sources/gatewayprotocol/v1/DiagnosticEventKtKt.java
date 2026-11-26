package gatewayprotocol.v1;

import cc.r;
import pc.l;

/* JADX INFO: loaded from: classes3.dex */
public final class DiagnosticEventKtKt {
    /* JADX INFO: renamed from: -initializediagnosticEvent, reason: not valid java name */
    public static final DiagnosticEventRequestOuterClass.DiagnosticEvent m274initializediagnosticEvent(l<? super DiagnosticEventKt.Dsl, r> lVar) {
        DiagnosticEventKt.Dsl dsl_create = DiagnosticEventKt.Dsl.Companion._create(DiagnosticEventRequestOuterClass.DiagnosticEvent.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final DiagnosticEventRequestOuterClass.DiagnosticEvent copy(DiagnosticEventRequestOuterClass.DiagnosticEvent diagnosticEvent, l<? super DiagnosticEventKt.Dsl, r> lVar) {
        DiagnosticEventKt.Dsl dsl_create = DiagnosticEventKt.Dsl.Companion._create(diagnosticEvent.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final TimestampsOuterClass.Timestamps getTimestampsOrNull(DiagnosticEventRequestOuterClass.DiagnosticEventOrBuilder diagnosticEventOrBuilder) {
        if (diagnosticEventOrBuilder.hasTimestamps()) {
            return diagnosticEventOrBuilder.getTimestamps();
        }
        return null;
    }
}
