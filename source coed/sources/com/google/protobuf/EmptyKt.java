package com.google.protobuf;

/* JADX INFO: loaded from: classes.dex */
public final class EmptyKt {
    public static final EmptyKt INSTANCE = new EmptyKt();

    public static final class Dsl {
        public static final Companion Companion = new Companion(null);
        private final Empty.Builder _builder;

        public static final class Companion {
            private Companion() {
            }

            public /* synthetic */ Companion(kotlin.jvm.internal.g gVar) {
                this();
            }

            public final /* synthetic */ Dsl _create(Empty.Builder builder) {
                return new Dsl(builder, null);
            }
        }

        private Dsl(Empty.Builder builder) {
            this._builder = builder;
        }

        public /* synthetic */ Dsl(Empty.Builder builder, kotlin.jvm.internal.g gVar) {
            this(builder);
        }

        public final /* synthetic */ Empty _build() {
            return this._builder.build();
        }
    }

    private EmptyKt() {
    }
}
