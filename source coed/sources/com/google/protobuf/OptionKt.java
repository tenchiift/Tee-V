package com.google.protobuf;

/* JADX INFO: loaded from: classes.dex */
public final class OptionKt {
    public static final OptionKt INSTANCE = new OptionKt();

    public static final class Dsl {
        public static final Companion Companion = new Companion(null);
        private final Option.Builder _builder;

        public static final class Companion {
            private Companion() {
            }

            public /* synthetic */ Companion(kotlin.jvm.internal.g gVar) {
                this();
            }

            public final /* synthetic */ Dsl _create(Option.Builder builder) {
                return new Dsl(builder, null);
            }
        }

        private Dsl(Option.Builder builder) {
            this._builder = builder;
        }

        public /* synthetic */ Dsl(Option.Builder builder, kotlin.jvm.internal.g gVar) {
            this(builder);
        }

        public final /* synthetic */ Option _build() {
            return this._builder.build();
        }

        public final void clearName() {
            this._builder.clearName();
        }

        public final void clearValue() {
            this._builder.clearValue();
        }

        public final String getName() {
            return this._builder.getName();
        }

        public final Any getValue() {
            return this._builder.getValue();
        }

        public final boolean hasValue() {
            return this._builder.hasValue();
        }

        public final void setName(String str) {
            this._builder.setName(str);
        }

        public final void setValue(Any any) {
            this._builder.setValue(any);
        }
    }

    private OptionKt() {
    }
}
