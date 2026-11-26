package com.google.protobuf;

/* JADX INFO: loaded from: classes.dex */
public final class SourceContextKt {
    public static final SourceContextKt INSTANCE = new SourceContextKt();

    public static final class Dsl {
        public static final Companion Companion = new Companion(null);
        private final SourceContext.Builder _builder;

        public static final class Companion {
            private Companion() {
            }

            public /* synthetic */ Companion(kotlin.jvm.internal.g gVar) {
                this();
            }

            public final /* synthetic */ Dsl _create(SourceContext.Builder builder) {
                return new Dsl(builder, null);
            }
        }

        private Dsl(SourceContext.Builder builder) {
            this._builder = builder;
        }

        public /* synthetic */ Dsl(SourceContext.Builder builder, kotlin.jvm.internal.g gVar) {
            this(builder);
        }

        public final /* synthetic */ SourceContext _build() {
            return this._builder.build();
        }

        public final void clearFileName() {
            this._builder.clearFileName();
        }

        public final String getFileName() {
            return this._builder.getFileName();
        }

        public final void setFileName(String str) {
            this._builder.setFileName(str);
        }
    }

    private SourceContextKt() {
    }
}
