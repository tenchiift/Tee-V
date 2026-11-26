package gatewayprotocol.v1;

import com.google.protobuf.kotlin.DslList;
import com.google.protobuf.kotlin.DslProxy;
import kotlin.jvm.internal.g;

/* JADX INFO: loaded from: classes3.dex */
public final class DiagnosticEventRequestKt {
    public static final DiagnosticEventRequestKt INSTANCE = new DiagnosticEventRequestKt();

    public static final class Dsl {
        public static final Companion Companion = new Companion(null);
        private final DiagnosticEventRequestOuterClass.DiagnosticEventRequest.Builder _builder;

        public static final class BatchProxy extends DslProxy {
            private BatchProxy() {
            }
        }

        public static final class Companion {
            private Companion() {
            }

            public /* synthetic */ Companion(g gVar) {
                this();
            }

            public final /* synthetic */ Dsl _create(DiagnosticEventRequestOuterClass.DiagnosticEventRequest.Builder builder) {
                return new Dsl(builder, null);
            }
        }

        private Dsl(DiagnosticEventRequestOuterClass.DiagnosticEventRequest.Builder builder) {
            this._builder = builder;
        }

        public /* synthetic */ Dsl(DiagnosticEventRequestOuterClass.DiagnosticEventRequest.Builder builder, g gVar) {
            this(builder);
        }

        public final /* synthetic */ DiagnosticEventRequestOuterClass.DiagnosticEventRequest _build() {
            return this._builder.build();
        }

        /* JADX INFO: renamed from: addAllBatch, reason: merged with bridge method [inline-methods] */
        public final /* synthetic */ void plusAssignAllBatch(DslList dslList, Iterable iterable) {
            this._builder.addAllBatch(iterable);
        }

        /* JADX INFO: renamed from: addBatch, reason: merged with bridge method [inline-methods] */
        public final /* synthetic */ void plusAssignBatch(DslList dslList, DiagnosticEventRequestOuterClass.DiagnosticEvent diagnosticEvent) {
            this._builder.addBatch(diagnosticEvent);
        }

        public final /* synthetic */ void clearBatch(DslList dslList) {
            this._builder.clearBatch();
        }

        public final /* synthetic */ DslList getBatch() {
            return new DslList(this._builder.getBatchList());
        }

        public final /* synthetic */ void setBatch(DslList dslList, int i10, DiagnosticEventRequestOuterClass.DiagnosticEvent diagnosticEvent) {
            this._builder.setBatch(i10, diagnosticEvent);
        }
    }

    private DiagnosticEventRequestKt() {
    }
}
