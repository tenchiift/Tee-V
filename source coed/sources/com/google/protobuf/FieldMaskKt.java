package com.google.protobuf;

import com.google.protobuf.kotlin.DslList;
import com.google.protobuf.kotlin.DslProxy;

/* JADX INFO: loaded from: classes.dex */
public final class FieldMaskKt {
    public static final FieldMaskKt INSTANCE = new FieldMaskKt();

    public static final class Dsl {
        public static final Companion Companion = new Companion(null);
        private final FieldMask.Builder _builder;

        public static final class Companion {
            private Companion() {
            }

            public /* synthetic */ Companion(kotlin.jvm.internal.g gVar) {
                this();
            }

            public final /* synthetic */ Dsl _create(FieldMask.Builder builder) {
                return new Dsl(builder, null);
            }
        }

        public static final class PathsProxy extends DslProxy {
            private PathsProxy() {
            }
        }

        private Dsl(FieldMask.Builder builder) {
            this._builder = builder;
        }

        public /* synthetic */ Dsl(FieldMask.Builder builder, kotlin.jvm.internal.g gVar) {
            this(builder);
        }

        public final /* synthetic */ FieldMask _build() {
            return this._builder.build();
        }

        /* JADX INFO: renamed from: addAllPaths, reason: merged with bridge method [inline-methods] */
        public final /* synthetic */ void plusAssignAllPaths(DslList dslList, Iterable iterable) {
            this._builder.addAllPaths(iterable);
        }

        /* JADX INFO: renamed from: addPaths, reason: merged with bridge method [inline-methods] */
        public final /* synthetic */ void plusAssignPaths(DslList dslList, String str) {
            this._builder.addPaths(str);
        }

        public final /* synthetic */ void clearPaths(DslList dslList) {
            this._builder.clearPaths();
        }

        public final DslList<String, PathsProxy> getPaths() {
            return new DslList(this._builder.getPathsList());
        }

        public final /* synthetic */ void setPaths(DslList dslList, int i10, String str) {
            this._builder.setPaths(i10, str);
        }
    }

    private FieldMaskKt() {
    }
}
