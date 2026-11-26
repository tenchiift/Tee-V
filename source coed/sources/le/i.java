package le;

import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.IOException;
import java.math.BigInteger;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public abstract class i extends h {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f27798c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final ae.b.EnumC0005b f27799d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final byte f27800e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final ae.b.a f27801f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final byte f27802g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final byte[] f27803h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public transient BigInteger f27804i;
    public transient String j;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f27805a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final byte f27806b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final byte f27807c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final byte[] f27808d;

        public a(byte b10, byte b11, int i10, byte[] bArr) {
            this.f27805a = i10;
            this.f27806b = b10;
            this.f27807c = b11;
            this.f27808d = bArr;
        }
    }

    public i(byte b10, byte b11, int i10, byte[] bArr) {
        this.f27798c = i10;
        this.f27800e = b10;
        this.f27799d = ae.b.EnumC0005b.a(b10);
        this.f27802g = b11;
        ae.b.a aVar = ae.b.a.SHA1;
        this.f27801f = (ae.b.a) ae.b.f546b.get(Byte.valueOf(b11));
        this.f27803h = bArr;
    }

    public static a c(DataInputStream dataInputStream, int i10) throws IOException {
        int unsignedShort = dataInputStream.readUnsignedShort();
        byte b10 = dataInputStream.readByte();
        byte b11 = dataInputStream.readByte();
        int i11 = i10 - 4;
        byte[] bArr = new byte[i11];
        if (dataInputStream.read(bArr) == i11) {
            return new a(b10, b11, unsignedShort, bArr);
        }
        throw new IOException();
    }

    @Override // le.h
    public final void a(DataOutputStream dataOutputStream) throws IOException {
        dataOutputStream.writeShort(this.f27798c);
        dataOutputStream.writeByte(this.f27800e);
        dataOutputStream.writeByte(this.f27802g);
        dataOutputStream.write(this.f27803h);
    }

    public final String toString() {
        return this.f27798c + ' ' + this.f27799d + ' ' + this.f27801f + ' ' + new BigInteger(1, this.f27803h).toString(16).toUpperCase(Locale.ROOT);
    }
}
