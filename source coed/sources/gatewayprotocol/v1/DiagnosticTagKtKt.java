package gatewayprotocol.v1;

import cc.r;
import pc.l;

/* JADX INFO: loaded from: classes3.dex */
public final class DiagnosticTagKtKt {
    /* JADX INFO: renamed from: -initializediagnosticTag, reason: not valid java name */
    public static final DiagnosticEventRequestOuterClass.DiagnosticTag m277initializediagnosticTag(l<? super DiagnosticTagKt.Dsl, r> lVar) {
        DiagnosticTagKt.Dsl dsl_create = DiagnosticTagKt.Dsl.Companion._create(DiagnosticEventRequestOuterClass.DiagnosticTag.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final DiagnosticEventRequestOuterClass.DiagnosticTag copy(DiagnosticEventRequestOuterClass.DiagnosticTag diagnosticTag, l<? super DiagnosticTagKt.Dsl, r> lVar) {
        DiagnosticTagKt.Dsl dsl_create = DiagnosticTagKt.Dsl.Companion._create(diagnosticTag.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
