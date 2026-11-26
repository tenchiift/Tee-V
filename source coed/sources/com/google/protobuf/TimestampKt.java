package com.google.protobuf;

/* JADX INFO: loaded from: classes.dex */
public final class TimestampKt {
    public static final TimestampKt INSTANCE = new TimestampKt();

    public static final class Dsl {
        public static final Companion Companion = new Companion(null);
        private final Timestamp.Builder _builder;

        public static final class Companion {
            private Companion() {
            }

            public /* synthetic */ Companion(kotlin.jvm.internal.g gVar) {
                this();
            }

            public final /* synthetic */ Dsl _create(Timestamp.Builder builder) {
                return new Dsl(builder, null);
            }
        }

        private Dsl(Timestamp.Builder builder) {
            this._builder = builder;
        }

        public /* synthetic */ Dsl(Timestamp.Builder builder, kotlin.jvm.internal.g gVar) {
            this(builder);
        }

        public final /* synthetic */ Timestamp _build() {
            return this._builder.build();
        }

        public final void clearNanos() {
            this._builder.clearNanos();
        }

        public final void clearSeconds() {
            this._builder.clearSeconds();
        }

        public final int getNanos() {
            return this._builder.getNanos();
        }

        public final long getSeconds() {
            return this._builder.getSeconds();
        }

        public final void setNanos(int i10) {
            this._builder.setNanos(i10);
        }

        public final void setSeconds(long j) {
            this._builder.setSeconds(j);
        }
    }

    private TimestampKt() {
    }
}
