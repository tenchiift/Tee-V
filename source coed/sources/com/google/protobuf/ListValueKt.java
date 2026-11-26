package com.google.protobuf;

import com.google.protobuf.kotlin.DslList;
import com.google.protobuf.kotlin.DslProxy;

/* JADX INFO: loaded from: classes.dex */
public final class ListValueKt {
    public static final ListValueKt INSTANCE = new ListValueKt();

    public static final class Dsl {
        public static final Companion Companion = new Companion(null);
        private final ListValue.Builder _builder;

        public static final class Companion {
            private Companion() {
            }

            public /* synthetic */ Companion(kotlin.jvm.internal.g gVar) {
                this();
            }

            public final /* synthetic */ Dsl _create(ListValue.Builder builder) {
                return new Dsl(builder, null);
            }
        }

        public static final class ValuesProxy extends DslProxy {
            private ValuesProxy() {
            }
        }

        private Dsl(ListValue.Builder builder) {
            this._builder = builder;
        }

        public /* synthetic */ Dsl(ListValue.Builder builder, kotlin.jvm.internal.g gVar) {
            this(builder);
        }

        public final /* synthetic */ ListValue _build() {
            return this._builder.build();
        }

        /* JADX INFO: renamed from: addAllValues, reason: merged with bridge method [inline-methods] */
        public final /* synthetic */ void plusAssignAllValues(DslList dslList, Iterable iterable) {
            this._builder.addAllValues(iterable);
        }

        /* JADX INFO: renamed from: addValues, reason: merged with bridge method [inline-methods] */
        public final /* synthetic */ void plusAssignValues(DslList dslList, Value value) {
            this._builder.addValues(value);
        }

        public final /* synthetic */ void clearValues(DslList dslList) {
            this._builder.clearValues();
        }

        public final /* synthetic */ DslList getValues() {
            return new DslList(this._builder.getValuesList());
        }

        public final /* synthetic */ void setValues(DslList dslList, int i10, Value value) {
            this._builder.setValues(i10, value);
        }
    }

    private ListValueKt() {
    }
}
