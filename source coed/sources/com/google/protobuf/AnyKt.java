package com.google.protobuf;

/* JADX INFO: loaded from: classes.dex */
public final class AnyKt {
    public static final AnyKt INSTANCE = new AnyKt();

    public static final class Dsl {
        public static final Companion Companion = new Companion(null);
        private final Any.Builder _builder;

        public static final class Companion {
            private Companion() {
            }

            public /* synthetic */ Companion(kotlin.jvm.internal.g gVar) {
                this();
            }

            public final /* synthetic */ Dsl _create(Any.Builder builder) {
                return new Dsl(builder, null);
            }
        }

        private Dsl(Any.Builder builder) {
            this._builder = builder;
        }

        public /* synthetic */ Dsl(Any.Builder builder, kotlin.jvm.internal.g gVar) {
            this(builder);
        }

        public final /* synthetic */ Any _build() {
            return this._builder.build();
        }

        public final void clearTypeUrl() {
            this._builder.clearTypeUrl();
        }

        public final void clearValue() {
            this._builder.clearValue();
        }

        public final String getTypeUrl() {
            return this._builder.getTypeUrl();
        }

        public final ByteString getValue() {
            return this._builder.getValue();
        }

        public final void setTypeUrl(String str) {
            this._builder.setTypeUrl(str);
        }

        public final void setValue(ByteString byteString) {
            this._builder.setValue(byteString);
        }
    }

    private AnyKt() {
    }
}
