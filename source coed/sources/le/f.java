package le;

import java.io.ByteArrayInputStream;
import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class f extends h {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final short f27790c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final byte f27791d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ae.b.EnumC0005b f27792e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final byte f27793f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final byte[] f27794g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public transient Integer f27795h;

    public f(short s10, byte b10, byte b11, byte[] bArr) {
        ae.b.EnumC0005b enumC0005bA = ae.b.EnumC0005b.a(b11);
        this.f27790c = s10;
        this.f27791d = b10;
        this.f27793f = b11;
        this.f27792e = enumC0005bA == null ? ae.b.EnumC0005b.a(b11) : enumC0005bA;
        this.f27794g = bArr;
    }

    @Override // le.h
    public final void a(DataOutputStream dataOutputStream) throws IOException {
        dataOutputStream.writeShort(this.f27790c);
        dataOutputStream.writeByte(this.f27791d);
        dataOutputStream.writeByte(this.f27793f);
        dataOutputStream.write(this.f27794g);
    }

    public final DataInputStream c() {
        return new DataInputStream(new ByteArrayInputStream(this.f27794g));
    }

    public final int d() {
        if (this.f27795h == null) {
            b();
            byte[] bArr = (byte[]) this.f27796a.clone();
            long j = 0;
            for (int i10 = 0; i10 < bArr.length; i10++) {
                j += (i10 & 1) > 0 ? 255 & ((long) bArr[i10]) : (255 & ((long) bArr[i10])) << 8;
            }
            this.f27795h = Integer.valueOf((int) ((j + ((j >> 16) & 65535)) & 65535));
        }
        return this.f27795h.intValue();
    }

    public final String toString() {
        return ((int) this.f27790c) + ' ' + ((int) this.f27791d) + ' ' + this.f27792e + ' ' + ne.b.a(this.f27794g);
    }
}
