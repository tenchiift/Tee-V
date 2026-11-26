package com.google.protobuf;

import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class g implements Writer {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final CodedOutputStream f12512a;

    public static /* synthetic */ class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final /* synthetic */ int[] f12513a;

        static {
            int[] iArr = new int[WireFormat.FieldType.values().length];
            f12513a = iArr;
            try {
                iArr[WireFormat.FieldType.BOOL.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f12513a[WireFormat.FieldType.FIXED32.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f12513a[WireFormat.FieldType.INT32.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                f12513a[WireFormat.FieldType.SFIXED32.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                f12513a[WireFormat.FieldType.SINT32.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                f12513a[WireFormat.FieldType.UINT32.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                f12513a[WireFormat.FieldType.FIXED64.ordinal()] = 7;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                f12513a[WireFormat.FieldType.INT64.ordinal()] = 8;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                f12513a[WireFormat.FieldType.SFIXED64.ordinal()] = 9;
            } catch (NoSuchFieldError unused9) {
            }
            try {
                f12513a[WireFormat.FieldType.SINT64.ordinal()] = 10;
            } catch (NoSuchFieldError unused10) {
            }
            try {
                f12513a[WireFormat.FieldType.UINT64.ordinal()] = 11;
            } catch (NoSuchFieldError unused11) {
            }
            try {
                f12513a[WireFormat.FieldType.STRING.ordinal()] = 12;
            } catch (NoSuchFieldError unused12) {
            }
        }
    }

    public g(CodedOutputStream codedOutputStream) {
        CodedOutputStream codedOutputStream2 = (CodedOutputStream) Internal.checkNotNull(codedOutputStream, "output");
        this.f12512a = codedOutputStream2;
        codedOutputStream2.wrapper = this;
    }

    public final void a(int i10, ByteString byteString) throws IOException {
        this.f12512a.writeBytes(i10, byteString);
    }

    public final void b(int i10, int i11) throws IOException {
        this.f12512a.writeFixed32(i10, i11);
    }

    public final void c(int i10, long j) throws IOException {
        this.f12512a.writeFixed64(i10, j);
    }

    public final void d(int i10, Object obj, r0 r0Var) throws IOException {
        this.f12512a.writeGroup(i10, (MessageLite) obj, r0Var);
    }

    public final void e(int i10, int i11) throws IOException {
        this.f12512a.writeInt32(i10, i11);
    }

    public final void f(int i10, long j) throws IOException {
        this.f12512a.writeInt64(i10, j);
    }

    public final void g(int i10, Object obj, r0 r0Var) throws IOException {
        this.f12512a.writeMessage(i10, (MessageLite) obj, r0Var);
    }

    public final void h(int i10, Object obj) throws IOException {
        boolean z10 = obj instanceof ByteString;
        CodedOutputStream codedOutputStream = this.f12512a;
        if (z10) {
            codedOutputStream.writeRawMessageSetExtension(i10, (ByteString) obj);
        } else {
            codedOutputStream.writeMessageSetExtension(i10, (MessageLite) obj);
        }
    }
}
