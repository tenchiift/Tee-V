package com.google.protobuf;

import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class w0 extends v0 {
    @Override // com.google.protobuf.v0
    public final void a(int i10, int i11, Object obj) {
        ((UnknownFieldSetLite) obj).storeField(WireFormat.makeTag(i10, 5), Integer.valueOf(i11));
    }

    @Override // com.google.protobuf.v0
    public final void b(Object obj, long j, int i10) {
        ((UnknownFieldSetLite) obj).storeField(WireFormat.makeTag(i10, 1), Long.valueOf(j));
    }

    @Override // com.google.protobuf.v0
    public final void c(int i10, Object obj, Object obj2) {
        ((UnknownFieldSetLite) obj).storeField(WireFormat.makeTag(i10, 3), (UnknownFieldSetLite) obj2);
    }

    @Override // com.google.protobuf.v0
    public final void d(Object obj, int i10, ByteString byteString) {
        ((UnknownFieldSetLite) obj).storeField(WireFormat.makeTag(i10, 2), byteString);
    }

    @Override // com.google.protobuf.v0
    public final void e(Object obj, long j, int i10) {
        ((UnknownFieldSetLite) obj).storeField(WireFormat.makeTag(i10, 0), Long.valueOf(j));
    }

    @Override // com.google.protobuf.v0
    public final UnknownFieldSetLite f(Object obj) {
        GeneratedMessageLite generatedMessageLite = (GeneratedMessageLite) obj;
        UnknownFieldSetLite unknownFieldSetLite = generatedMessageLite.unknownFields;
        if (unknownFieldSetLite != UnknownFieldSetLite.getDefaultInstance()) {
            return unknownFieldSetLite;
        }
        UnknownFieldSetLite unknownFieldSetLiteNewInstance = UnknownFieldSetLite.newInstance();
        generatedMessageLite.unknownFields = unknownFieldSetLiteNewInstance;
        return unknownFieldSetLiteNewInstance;
    }

    @Override // com.google.protobuf.v0
    public final UnknownFieldSetLite g(Object obj) {
        return ((GeneratedMessageLite) obj).unknownFields;
    }

    @Override // com.google.protobuf.v0
    public final int h(Object obj) {
        return ((UnknownFieldSetLite) obj).getSerializedSize();
    }

    @Override // com.google.protobuf.v0
    public final int i(Object obj) {
        return ((UnknownFieldSetLite) obj).getSerializedSizeAsMessageSet();
    }

    @Override // com.google.protobuf.v0
    public final void j(Object obj) {
        ((GeneratedMessageLite) obj).unknownFields.makeImmutable();
    }

    @Override // com.google.protobuf.v0
    public final UnknownFieldSetLite k(Object obj, Object obj2) {
        UnknownFieldSetLite unknownFieldSetLite = (UnknownFieldSetLite) obj;
        UnknownFieldSetLite unknownFieldSetLite2 = (UnknownFieldSetLite) obj2;
        if (UnknownFieldSetLite.getDefaultInstance().equals(unknownFieldSetLite2)) {
            return unknownFieldSetLite;
        }
        return UnknownFieldSetLite.getDefaultInstance().equals(unknownFieldSetLite) ? UnknownFieldSetLite.mutableCopyOf(unknownFieldSetLite, unknownFieldSetLite2) : unknownFieldSetLite.mergeFrom(unknownFieldSetLite2);
    }

    @Override // com.google.protobuf.v0
    public final UnknownFieldSetLite m() {
        return UnknownFieldSetLite.newInstance();
    }

    @Override // com.google.protobuf.v0
    public final void n(Object obj, Object obj2) {
        ((GeneratedMessageLite) obj).unknownFields = (UnknownFieldSetLite) obj2;
    }

    @Override // com.google.protobuf.v0
    public final void o(Object obj, Object obj2) {
        ((GeneratedMessageLite) obj).unknownFields = (UnknownFieldSetLite) obj2;
    }

    @Override // com.google.protobuf.v0
    public final UnknownFieldSetLite p(Object obj) {
        UnknownFieldSetLite unknownFieldSetLite = (UnknownFieldSetLite) obj;
        unknownFieldSetLite.makeImmutable();
        return unknownFieldSetLite;
    }

    @Override // com.google.protobuf.v0
    public final void q(Object obj, Writer writer) throws IOException {
        ((UnknownFieldSetLite) obj).writeAsMessageSetTo(writer);
    }

    @Override // com.google.protobuf.v0
    public final void r(Object obj, Writer writer) throws IOException {
        ((UnknownFieldSetLite) obj).writeTo(writer);
    }
}
