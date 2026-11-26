package com.google.protobuf;

import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public abstract class v0 {
    public abstract void a(int i10, int i11, Object obj);

    public abstract void b(Object obj, long j, int i10);

    public abstract void c(int i10, Object obj, Object obj2);

    public abstract void d(B b10, int i10, ByteString byteString);

    public abstract void e(Object obj, long j, int i10);

    public abstract UnknownFieldSetLite f(Object obj);

    public abstract UnknownFieldSetLite g(Object obj);

    public abstract int h(T t10);

    public abstract int i(T t10);

    public abstract void j(Object obj);

    public abstract UnknownFieldSetLite k(Object obj, Object obj2);

    public final boolean l(B b10, p0 p0Var, int i10) throws IOException {
        f fVar = (f) p0Var;
        int i11 = fVar.f12504b;
        int tagFieldNumber = WireFormat.getTagFieldNumber(i11);
        int tagWireType = WireFormat.getTagWireType(i11);
        if (tagWireType == 0) {
            fVar.x(0);
            e(b10, fVar.f12503a.readInt64(), tagFieldNumber);
            return true;
        }
        if (tagWireType == 1) {
            fVar.x(1);
            b(b10, fVar.f12503a.readFixed64(), tagFieldNumber);
            return true;
        }
        if (tagWireType == 2) {
            d(b10, tagFieldNumber, fVar.e());
            return true;
        }
        if (tagWireType != 3) {
            if (tagWireType == 4) {
                return false;
            }
            if (tagWireType != 5) {
                throw InvalidProtocolBufferException.invalidWireType();
            }
            fVar.x(5);
            a(tagFieldNumber, fVar.f12503a.readFixed32(), b10);
            return true;
        }
        UnknownFieldSetLite unknownFieldSetLiteM = m();
        int iMakeTag = WireFormat.makeTag(tagFieldNumber, 4);
        int i12 = i10 + 1;
        if (i12 >= 100) {
            throw InvalidProtocolBufferException.recursionLimitExceeded();
        }
        while (fVar.a() != Integer.MAX_VALUE && l(unknownFieldSetLiteM, fVar, i12)) {
        }
        if (iMakeTag != fVar.f12504b) {
            throw InvalidProtocolBufferException.invalidEndTag();
        }
        c(tagFieldNumber, b10, p(unknownFieldSetLiteM));
        return true;
    }

    public abstract UnknownFieldSetLite m();

    public abstract void n(Object obj, B b10);

    public abstract void o(Object obj, T t10);

    public abstract UnknownFieldSetLite p(Object obj);

    public abstract void q(T t10, Writer writer) throws IOException;

    public abstract void r(T t10, Writer writer) throws IOException;
}
