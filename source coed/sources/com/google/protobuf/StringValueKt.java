package com.google.protobuf;

/* JADX INFO: loaded from: classes.dex */
public final class StringValueKt {
    public static final StringValueKt INSTANCE = new StringValueKt();

    public static final class Dsl {
        public static final Companion Companion = new Companion(null);
        private final StringValue.Builder _builder;

        public static final class Companion {
            private Companion() {
            }

            public /* synthetic */ Companion(kotlin.jvm.internal.g gVar) {
                this();
            }

            public final /* synthetic */ Dsl _create(StringValue.Builder builder) {
                return new Dsl(builder, null);
            }
        }

        private Dsl(StringValue.Builder builder) {
            this._builder = builder;
        }

        public /* synthetic */ Dsl(StringValue.Builder builder, kotlin.jvm.internal.g gVar) {
            this(builder);
        }

        public final /* synthetic */ StringValue _build() {
            return this._builder.build();
        }

        public final void clearValue() {
            this._builder.clearValue();
        }

        public final String getValue() {
            return this._builder.getValue();
        }

        public final void setValue(String str) {
            this._builder.setValue(str);
        }
    }

    private StringValueKt() {
    }
}
