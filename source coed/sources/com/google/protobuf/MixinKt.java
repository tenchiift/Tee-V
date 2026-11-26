package com.google.protobuf;

/* JADX INFO: loaded from: classes.dex */
public final class MixinKt {
    public static final MixinKt INSTANCE = new MixinKt();

    public static final class Dsl {
        public static final Companion Companion = new Companion(null);
        private final Mixin.Builder _builder;

        public static final class Companion {
            private Companion() {
            }

            public /* synthetic */ Companion(kotlin.jvm.internal.g gVar) {
                this();
            }

            public final /* synthetic */ Dsl _create(Mixin.Builder builder) {
                return new Dsl(builder, null);
            }
        }

        private Dsl(Mixin.Builder builder) {
            this._builder = builder;
        }

        public /* synthetic */ Dsl(Mixin.Builder builder, kotlin.jvm.internal.g gVar) {
            this(builder);
        }

        public final /* synthetic */ Mixin _build() {
            return this._builder.build();
        }

        public final void clearName() {
            this._builder.clearName();
        }

        public final void clearRoot() {
            this._builder.clearRoot();
        }

        public final String getName() {
            return this._builder.getName();
        }

        public final String getRoot() {
            return this._builder.getRoot();
        }

        public final void setName(String str) {
            this._builder.setName(str);
        }

        public final void setRoot(String str) {
            this._builder.setRoot(str);
        }
    }

    private MixinKt() {
    }
}
