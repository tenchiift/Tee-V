package com.google.protobuf;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class StructuralMessageInfo implements b0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ProtoSyntax f12451a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f12452b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int[] f12453c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final FieldInfo[] f12454d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final MessageLite f12455e;

    public static final class Builder {
        private int[] checkInitialized;
        private Object defaultInstance;
        private final List<FieldInfo> fields;
        private boolean messageSetWireFormat;
        private ProtoSyntax syntax;
        private boolean wasBuilt;

        public Builder() {
            this.checkInitialized = null;
            this.fields = new ArrayList();
        }

        public Builder(int i10) {
            this.checkInitialized = null;
            this.fields = new ArrayList(i10);
        }

        public StructuralMessageInfo build() {
            if (this.wasBuilt) {
                throw new IllegalStateException("Builder can only build once");
            }
            if (this.syntax == null) {
                throw new IllegalStateException("Must specify a proto syntax");
            }
            this.wasBuilt = true;
            Collections.sort(this.fields);
            return new StructuralMessageInfo(this.syntax, this.messageSetWireFormat, this.checkInitialized, (FieldInfo[]) this.fields.toArray(new FieldInfo[0]), this.defaultInstance);
        }

        public void withCheckInitialized(int[] iArr) {
            this.checkInitialized = iArr;
        }

        public void withDefaultInstance(Object obj) {
            this.defaultInstance = obj;
        }

        public void withField(FieldInfo fieldInfo) {
            if (this.wasBuilt) {
                throw new IllegalStateException("Builder can only build once");
            }
            this.fields.add(fieldInfo);
        }

        public void withMessageSetWireFormat(boolean z10) {
            this.messageSetWireFormat = z10;
        }

        public void withSyntax(ProtoSyntax protoSyntax) {
            this.syntax = (ProtoSyntax) Internal.checkNotNull(protoSyntax, "syntax");
        }
    }

    public StructuralMessageInfo(ProtoSyntax protoSyntax, boolean z10, int[] iArr, FieldInfo[] fieldInfoArr, Object obj) {
        this.f12451a = protoSyntax;
        this.f12452b = z10;
        this.f12453c = iArr;
        this.f12454d = fieldInfoArr;
        this.f12455e = (MessageLite) Internal.checkNotNull(obj, "defaultInstance");
    }

    @Override // com.google.protobuf.b0
    public final boolean a() {
        return this.f12452b;
    }

    @Override // com.google.protobuf.b0
    public final MessageLite b() {
        return this.f12455e;
    }

    @Override // com.google.protobuf.b0
    public final ProtoSyntax getSyntax() {
        return this.f12451a;
    }
}
