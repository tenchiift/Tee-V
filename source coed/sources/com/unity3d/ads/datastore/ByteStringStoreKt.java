package com.unity3d.ads.datastore;

import com.google.protobuf.ByteString;
import kotlin.jvm.internal.g;

/* JADX INFO: loaded from: classes3.dex */
public final class ByteStringStoreKt {
    public static final ByteStringStoreKt INSTANCE = new ByteStringStoreKt();

    public static final class Dsl {
        public static final Companion Companion = new Companion(null);
        private final ByteStringStoreOuterClass.ByteStringStore.Builder _builder;

        public static final class Companion {
            private Companion() {
            }

            public /* synthetic */ Companion(g gVar) {
                this();
            }

            public final /* synthetic */ Dsl _create(ByteStringStoreOuterClass.ByteStringStore.Builder builder) {
                return new Dsl(builder, null);
            }
        }

        private Dsl(ByteStringStoreOuterClass.ByteStringStore.Builder builder) {
            this._builder = builder;
        }

        public /* synthetic */ Dsl(ByteStringStoreOuterClass.ByteStringStore.Builder builder, g gVar) {
            this(builder);
        }

        public final /* synthetic */ ByteStringStoreOuterClass.ByteStringStore _build() {
            return this._builder.build();
        }

        public final void clearData() {
            this._builder.clearData();
        }

        public final ByteString getData() {
            return this._builder.getData();
        }

        public final void setData(ByteString byteString) {
            this._builder.setData(byteString);
        }
    }

    private ByteStringStoreKt() {
    }
}
