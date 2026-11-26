package com.google.protobuf;

import com.google.protobuf.kotlin.DslList;
import com.google.protobuf.kotlin.DslProxy;

/* JADX INFO: loaded from: classes.dex */
public final class TypeKt {
    public static final TypeKt INSTANCE = new TypeKt();

    public static final class Dsl {
        public static final Companion Companion = new Companion(null);
        private final Type.Builder _builder;

        public static final class Companion {
            private Companion() {
            }

            public /* synthetic */ Companion(kotlin.jvm.internal.g gVar) {
                this();
            }

            public final /* synthetic */ Dsl _create(Type.Builder builder) {
                return new Dsl(builder, null);
            }
        }

        public static final class FieldsProxy extends DslProxy {
            private FieldsProxy() {
            }
        }

        public static final class OneofsProxy extends DslProxy {
            private OneofsProxy() {
            }
        }

        public static final class OptionsProxy extends DslProxy {
            private OptionsProxy() {
            }
        }

        private Dsl(Type.Builder builder) {
            this._builder = builder;
        }

        public /* synthetic */ Dsl(Type.Builder builder, kotlin.jvm.internal.g gVar) {
            this(builder);
        }

        public final /* synthetic */ Type _build() {
            return this._builder.build();
        }

        /* JADX INFO: renamed from: addAllFields, reason: merged with bridge method [inline-methods] */
        public final /* synthetic */ void plusAssignAllFields(DslList dslList, Iterable iterable) {
            this._builder.addAllFields(iterable);
        }

        /* JADX INFO: renamed from: addAllOneofs, reason: merged with bridge method [inline-methods] */
        public final /* synthetic */ void plusAssignAllOneofs(DslList dslList, Iterable iterable) {
            this._builder.addAllOneofs(iterable);
        }

        /* JADX INFO: renamed from: addAllOptions, reason: merged with bridge method [inline-methods] */
        public final /* synthetic */ void plusAssignAllOptions(DslList dslList, Iterable iterable) {
            this._builder.addAllOptions(iterable);
        }

        /* JADX INFO: renamed from: addFields, reason: merged with bridge method [inline-methods] */
        public final /* synthetic */ void plusAssignFields(DslList dslList, Field field) {
            this._builder.addFields(field);
        }

        /* JADX INFO: renamed from: addOneofs, reason: merged with bridge method [inline-methods] */
        public final /* synthetic */ void plusAssignOneofs(DslList dslList, String str) {
            this._builder.addOneofs(str);
        }

        /* JADX INFO: renamed from: addOptions, reason: merged with bridge method [inline-methods] */
        public final /* synthetic */ void plusAssignOptions(DslList dslList, Option option) {
            this._builder.addOptions(option);
        }

        public final void clearEdition() {
            this._builder.clearEdition();
        }

        public final /* synthetic */ void clearFields(DslList dslList) {
            this._builder.clearFields();
        }

        public final void clearName() {
            this._builder.clearName();
        }

        public final /* synthetic */ void clearOneofs(DslList dslList) {
            this._builder.clearOneofs();
        }

        public final /* synthetic */ void clearOptions(DslList dslList) {
            this._builder.clearOptions();
        }

        public final void clearSourceContext() {
            this._builder.clearSourceContext();
        }

        public final void clearSyntax() {
            this._builder.clearSyntax();
        }

        public final String getEdition() {
            return this._builder.getEdition();
        }

        public final /* synthetic */ DslList getFields() {
            return new DslList(this._builder.getFieldsList());
        }

        public final String getName() {
            return this._builder.getName();
        }

        public final DslList<String, OneofsProxy> getOneofs() {
            return new DslList(this._builder.getOneofsList());
        }

        public final /* synthetic */ DslList getOptions() {
            return new DslList(this._builder.getOptionsList());
        }

        public final SourceContext getSourceContext() {
            return this._builder.getSourceContext();
        }

        public final Syntax getSyntax() {
            return this._builder.getSyntax();
        }

        public final int getSyntaxValue() {
            return this._builder.getSyntaxValue();
        }

        public final boolean hasSourceContext() {
            return this._builder.hasSourceContext();
        }

        public final void setEdition(String str) {
            this._builder.setEdition(str);
        }

        public final /* synthetic */ void setFields(DslList dslList, int i10, Field field) {
            this._builder.setFields(i10, field);
        }

        public final void setName(String str) {
            this._builder.setName(str);
        }

        public final /* synthetic */ void setOneofs(DslList dslList, int i10, String str) {
            this._builder.setOneofs(i10, str);
        }

        public final /* synthetic */ void setOptions(DslList dslList, int i10, Option option) {
            this._builder.setOptions(i10, option);
        }

        public final void setSourceContext(SourceContext sourceContext) {
            this._builder.setSourceContext(sourceContext);
        }

        public final void setSyntax(Syntax syntax) {
            this._builder.setSyntax(syntax);
        }

        public final void setSyntaxValue(int i10) {
            this._builder.setSyntaxValue(i10);
        }
    }

    private TypeKt() {
    }
}
