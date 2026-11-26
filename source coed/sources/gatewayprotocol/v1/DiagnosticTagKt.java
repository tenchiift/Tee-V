package gatewayprotocol.v1;

import com.google.protobuf.kotlin.DslList;
import com.google.protobuf.kotlin.DslProxy;
import kotlin.jvm.internal.g;

/* JADX INFO: loaded from: classes3.dex */
public final class DiagnosticTagKt {
    public static final DiagnosticTagKt INSTANCE = new DiagnosticTagKt();

    public static final class Dsl {
        public static final Companion Companion = new Companion(null);
        private final DiagnosticEventRequestOuterClass.DiagnosticTag.Builder _builder;

        public static final class Companion {
            private Companion() {
            }

            public /* synthetic */ Companion(g gVar) {
                this();
            }

            public final /* synthetic */ Dsl _create(DiagnosticEventRequestOuterClass.DiagnosticTag.Builder builder) {
                return new Dsl(builder, null);
            }
        }

        public static final class TagTypeProxy extends DslProxy {
            private TagTypeProxy() {
            }
        }

        private Dsl(DiagnosticEventRequestOuterClass.DiagnosticTag.Builder builder) {
            this._builder = builder;
        }

        public /* synthetic */ Dsl(DiagnosticEventRequestOuterClass.DiagnosticTag.Builder builder, g gVar) {
            this(builder);
        }

        public static /* synthetic */ void getTagType$annotations() {
        }

        public final /* synthetic */ DiagnosticEventRequestOuterClass.DiagnosticTag _build() {
            return this._builder.build();
        }

        /* JADX INFO: renamed from: addAllTagType, reason: merged with bridge method [inline-methods] */
        public final /* synthetic */ void plusAssignAllTagType(DslList dslList, Iterable iterable) {
            this._builder.addAllTagType(iterable);
        }

        /* JADX INFO: renamed from: addTagType, reason: merged with bridge method [inline-methods] */
        public final /* synthetic */ void plusAssignTagType(DslList dslList, DiagnosticEventRequestOuterClass.DiagnosticTagType diagnosticTagType) {
            this._builder.addTagType(diagnosticTagType);
        }

        public final void clearCustomTagType() {
            this._builder.clearCustomTagType();
        }

        public final void clearIntValue() {
            this._builder.clearIntValue();
        }

        public final void clearStringValue() {
            this._builder.clearStringValue();
        }

        public final /* synthetic */ void clearTagType(DslList dslList) {
            this._builder.clearTagType();
        }

        public final void clearType() {
            this._builder.clearType();
        }

        public final void clearValue() {
            this._builder.clearValue();
        }

        public final String getCustomTagType() {
            return this._builder.getCustomTagType();
        }

        public final int getIntValue() {
            return this._builder.getIntValue();
        }

        public final String getStringValue() {
            return this._builder.getStringValue();
        }

        public final /* synthetic */ DslList getTagType() {
            return new DslList(this._builder.getTagTypeList());
        }

        public final DiagnosticEventRequestOuterClass.DiagnosticTagType getType() {
            return this._builder.getType();
        }

        public final int getTypeValue() {
            return this._builder.getTypeValue();
        }

        public final DiagnosticEventRequestOuterClass.DiagnosticTag.ValueCase getValueCase() {
            return this._builder.getValueCase();
        }

        public final boolean hasCustomTagType() {
            return this._builder.hasCustomTagType();
        }

        public final boolean hasIntValue() {
            return this._builder.hasIntValue();
        }

        public final boolean hasStringValue() {
            return this._builder.hasStringValue();
        }

        public final void setCustomTagType(String str) {
            this._builder.setCustomTagType(str);
        }

        public final void setIntValue(int i10) {
            this._builder.setIntValue(i10);
        }

        public final void setStringValue(String str) {
            this._builder.setStringValue(str);
        }

        public final /* synthetic */ void setTagType(DslList dslList, int i10, DiagnosticEventRequestOuterClass.DiagnosticTagType diagnosticTagType) {
            this._builder.setTagType(i10, diagnosticTagType);
        }

        public final void setType(DiagnosticEventRequestOuterClass.DiagnosticTagType diagnosticTagType) {
            this._builder.setType(diagnosticTagType);
        }

        public final void setTypeValue(int i10) {
            this._builder.setTypeValue(i10);
        }
    }

    private DiagnosticTagKt() {
    }
}
