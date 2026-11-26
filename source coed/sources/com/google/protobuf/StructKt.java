package com.google.protobuf;

import com.google.protobuf.kotlin.DslMap;
import com.google.protobuf.kotlin.DslProxy;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class StructKt {
    public static final StructKt INSTANCE = new StructKt();

    public static final class Dsl {
        public static final Companion Companion = new Companion(null);
        private final Struct.Builder _builder;

        public static final class Companion {
            private Companion() {
            }

            public /* synthetic */ Companion(kotlin.jvm.internal.g gVar) {
                this();
            }

            public final /* synthetic */ Dsl _create(Struct.Builder builder) {
                return new Dsl(builder, null);
            }
        }

        public static final class FieldsProxy extends DslProxy {
            private FieldsProxy() {
            }
        }

        private Dsl(Struct.Builder builder) {
            this._builder = builder;
        }

        public /* synthetic */ Dsl(Struct.Builder builder, kotlin.jvm.internal.g gVar) {
            this(builder);
        }

        public final /* synthetic */ Struct _build() {
            return this._builder.build();
        }

        public final /* synthetic */ void clearFields(DslMap dslMap) {
            this._builder.clearFields();
        }

        public final /* synthetic */ DslMap getFieldsMap() {
            return new DslMap(this._builder.getFieldsMap());
        }

        public final /* synthetic */ void putAllFields(DslMap dslMap, Map map) {
            this._builder.putAllFields(map);
        }

        /* JADX INFO: renamed from: putFields, reason: merged with bridge method [inline-methods] */
        public final void setFields(DslMap<String, Value, FieldsProxy> dslMap, String str, Value value) {
            this._builder.putFields(str, value);
        }

        public final /* synthetic */ void removeFields(DslMap dslMap, String str) {
            this._builder.removeFields(str);
        }
    }

    private StructKt() {
    }
}
