package com.google.protobuf;

/* JADX INFO: loaded from: classes.dex */
public final class BytesValueKt {
    public static final BytesValueKt INSTANCE = new BytesValueKt();

    public static final class Dsl {
        public static final Companion Companion = new Companion(null);
        private final BytesValue.Builder _builder;

        public static final class Companion {
            private Companion() {
            }

            public /* synthetic */ Companion(kotlin.jvm.internal.g gVar) {
                this();
            }

            public final /* synthetic */ Dsl _create(BytesValue.Builder builder) {
                return new Dsl(builder, null);
            }
        }

        private Dsl(BytesValue.Builder builder) {
            this._builder = builder;
        }

        public /* synthetic */ Dsl(BytesValue.Builder builder, kotlin.jvm.internal.g gVar) {
            this(builder);
        }

        public final /* synthetic */ BytesValue _build() {
            return this._builder.build();
        }

        public final void clearValue() {
            this._builder.clearValue();
        }

        public final ByteString getValue() {
            return this._builder.getValue();
        }

        public final void setValue(ByteString byteString) {
            this._builder.setValue(byteString);
        }
    }

    private BytesValueKt() {
    }
}
