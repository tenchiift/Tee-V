package of;

import a0.g;
import androidx.appcompat.widget.p;
import androidx.appcompat.widget.q;
import java.io.DataInputStream;
import java.io.EOFException;
import java.io.IOException;
import java.io.InputStream;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
@Deprecated
public final class a extends InputStream {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final /* synthetic */ int f29869l = 0;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final DataInputStream f29870a;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f29872c;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f29879k;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f29873d = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f29874e = 4;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f29875f = 0;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f29876g = 0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public byte[] f29877h = new byte[65536];

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f29878i = 0;
    public int j = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final EnumC0294a f29871b = EnumC0294a.f29880a;

    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
    /* JADX INFO: renamed from: of.a$a, reason: collision with other inner class name */
    public static final class EnumC0294a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final EnumC0294a f29880a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final /* synthetic */ EnumC0294a[] f29881b;

        /* JADX INFO: Fake field, exist only in values array */
        EnumC0294a EF0;

        static {
            EnumC0294a enumC0294a = new EnumC0294a("INFLATE", 0);
            EnumC0294a enumC0294a2 = new EnumC0294a("DEFLATE", 1);
            f29880a = enumC0294a2;
            f29881b = new EnumC0294a[]{enumC0294a, enumC0294a2};
        }

        public EnumC0294a() {
            throw null;
        }

        public static EnumC0294a valueOf(String str) {
            return (EnumC0294a) Enum.valueOf(EnumC0294a.class, str);
        }

        public static EnumC0294a[] values() {
            return (EnumC0294a[]) f29881b.clone();
        }
    }

    public a(DataInputStream dataInputStream) {
        this.f29870a = dataInputStream;
    }

    public final int a() throws IOException {
        int i10 = this.f29870a.read();
        h(1);
        byte[] bArr = this.f29877h;
        int i11 = this.j;
        this.j = i11 + 1;
        bArr[i11] = (byte) i10;
        this.f29875f--;
        this.f29873d++;
        return i10;
    }

    public final int b() throws IOException {
        this.f29875f -= 4;
        return m();
    }

    @Override // java.io.InputStream, java.io.Closeable, java.lang.AutoCloseable
    public final void close() throws IOException {
        this.f29870a.close();
    }

    public final int d() throws IOException {
        DataInputStream dataInputStream = this.f29870a;
        int i10 = dataInputStream.read();
        int i11 = dataInputStream.read();
        h(2);
        byte[] bArr = this.f29877h;
        int i12 = this.j;
        int i13 = i12 + 1;
        this.j = i13;
        bArr[i12] = (byte) i10;
        this.j = i12 + 2;
        bArr[i13] = (byte) i11;
        this.f29875f -= 2;
        this.f29873d += 2;
        return i11 | (i10 << 8);
    }

    public final void h(int i10) {
        int i11 = this.j + i10;
        byte[] bArr = this.f29877h;
        if (i11 > bArr.length) {
            byte[] bArr2 = new byte[(int) (((double) bArr.length) * 1.5d)];
            byte[] bArr3 = this.f29877h;
            System.arraycopy(bArr3, 0, bArr2, 0, bArr3.length);
            this.f29877h = bArr2;
        }
    }

    /* JADX WARN: Code duplicated, block: B:41:0x008d  */
    /* JADX WARN: Code duplicated, block: B:65:0x0102  */
    /* JADX WARN: Code duplicated, block: B:67:0x0111  */
    /* JADX WARN: Code duplicated, block: B:69:0x0120  */
    public final boolean i() throws IOException {
        long jB;
        int i10 = 0;
        this.f29878i = 0;
        this.j = 0;
        int i11 = this.f29875f;
        DataInputStream dataInputStream = this.f29870a;
        if (i11 == 0) {
            int i12 = dataInputStream.read();
            if (i12 == -1) {
                return false;
            }
            h(1);
            byte[] bArr = this.f29877h;
            int i13 = this.j;
            this.j = i13 + 1;
            bArr[i13] = (byte) i12;
            this.f29873d++;
            m();
            int iM = m();
            if (i12 != 12 && i12 != 28) {
                this.f29874e = this.f29873d + iM;
                return true;
            }
            this.f29874e = this.f29873d;
            this.f29875f = iM;
            return true;
        }
        if (i11 < 0) {
            throw new IllegalArgumentException(g.c(new StringBuilder("Heap parsing reached "), this.f29875f, " heap length"));
        }
        int iA = a();
        if (iA == 144) {
            p(this.f29879k);
        } else if (iA != 195) {
            int i14 = 4;
            if (iA == 254) {
                p(this.f29879k + 4);
            } else if (iA != 255) {
                switch (iA) {
                    case 1:
                        p(this.f29879k * 2);
                        break;
                    case 2:
                    case 3:
                    case 8:
                        p(this.f29879k + 8);
                        break;
                    case 4:
                    case 6:
                        p(this.f29879k + 4);
                        break;
                    case 5:
                    case 7:
                        p(this.f29879k);
                        break;
                    default:
                        switch (iA) {
                            case 32:
                                p((this.f29879k * 7) + 8);
                                int iD = d();
                                for (int i15 = 0; i15 < iD; i15++) {
                                    p(2);
                                    q();
                                }
                                int iD2 = d();
                                for (int i16 = 0; i16 < iD2; i16++) {
                                    p(this.f29879k);
                                    q();
                                }
                                p((this.f29879k + 1) * d());
                                break;
                            case 33:
                                p((this.f29879k * 2) + 4);
                                p(b());
                                break;
                            case 34:
                            case 35:
                                b();
                                if (this.f29879k == 8) {
                                    b();
                                }
                                b();
                                int iB = b();
                                if (iA == 35) {
                                    jB = a();
                                } else {
                                    jB = b();
                                    if (this.f29879k == 8) {
                                        jB = (jB << 32) | ((long) b());
                                    }
                                }
                                switch ((int) jB) {
                                    case 4:
                                    case 8:
                                        i14 = 1;
                                        break;
                                    case 5:
                                    case 9:
                                        i14 = 2;
                                        break;
                                    case 6:
                                    case 10:
                                        break;
                                    case 7:
                                    case 11:
                                        i14 = 8;
                                        break;
                                    default:
                                        i14 = 0;
                                        break;
                                }
                                boolean z10 = i14 == 0;
                                if (z10) {
                                    i14 = this.f29879k;
                                }
                                int i17 = i14 * iB;
                                if (z10) {
                                    i10 = i17;
                                } else if (this.f29871b == EnumC0294a.f29880a) {
                                    if (!this.f29872c) {
                                        int i18 = i17;
                                        while (true) {
                                            if (i18 <= 0) {
                                                break;
                                            }
                                            int iSkipBytes = dataInputStream.skipBytes(i18);
                                            if (iSkipBytes == -1) {
                                                throw new EOFException();
                                            }
                                            this.f29873d += iSkipBytes;
                                            i18 -= iSkipBytes;
                                        }
                                    }
                                } else if (this.f29872c) {
                                    this.f29876g = i17;
                                } else {
                                    i10 = i17;
                                }
                                this.f29875f -= i17;
                                break;
                            default:
                                switch (iA) {
                                    case 137:
                                    case 138:
                                    case 139:
                                    case 140:
                                    case 141:
                                        p(this.f29879k);
                                        break;
                                    case 142:
                                        p(this.f29879k + 8);
                                        break;
                                    default:
                                        StringBuilder sbB = p.b(iA, "Type ", " is not supported! ");
                                        sbB.append(this.f29873d);
                                        throw new IllegalArgumentException(sbB.toString());
                                }
                                break;
                        }
                        break;
                }
            } else {
                p(this.f29879k);
            }
        } else {
            p(this.f29879k + 9);
        }
        this.f29874e = this.f29873d + i10;
        return true;
    }

    public final int k(int i10, byte[] bArr, int i11) {
        int iMin = Math.min(i11, this.j - this.f29878i);
        System.arraycopy(this.f29877h, this.f29878i, bArr, i10, iMin);
        this.f29878i += iMin;
        return iMin;
    }

    public final void l() throws IOException {
        byte b10;
        DataInputStream dataInputStream = this.f29870a;
        this.f29872c = dataInputStream.readByte() == 67;
        if (this.f29871b == EnumC0294a.f29880a) {
            byte[] bArr = this.f29877h;
            int i10 = this.j;
            this.j = i10 + 1;
            bArr[i10] = 67;
        } else {
            byte[] bArr2 = this.f29877h;
            int i11 = this.j;
            this.j = i11 + 1;
            bArr2[i11] = 74;
        }
        do {
            b10 = dataInputStream.readByte();
            byte[] bArr3 = this.f29877h;
            int i12 = this.j;
            this.j = i12 + 1;
            bArr3[i12] = b10;
        } while (b10 != 0);
        this.f29879k = m();
        dataInputStream.readFully(this.f29877h, this.j, 8);
        int i13 = this.j + 8;
        this.j = i13;
        this.f29873d = i13;
        this.f29874e = i13;
    }

    public final int m() throws IOException {
        h(4);
        this.f29870a.readFully(this.f29877h, this.j, 4);
        byte[] bArr = this.f29877h;
        int i10 = this.j;
        int i11 = i10 + 1;
        this.j = i11;
        int i12 = bArr[i10] & 255;
        int i13 = i10 + 2;
        this.j = i13;
        int i14 = bArr[i11] & 255;
        int i15 = i10 + 3;
        this.j = i15;
        int i16 = bArr[i13] & 255;
        this.j = i10 + 4;
        int i17 = bArr[i15] & 255;
        this.f29873d += 4;
        return (i12 << 24) | (i14 << 16) | (i16 << 8) | i17;
    }

    public final void p(int i10) throws IOException {
        h(i10);
        this.f29870a.readFully(this.f29877h, this.j, i10);
        this.j += i10;
        this.f29873d += i10;
        this.f29875f -= i10;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:22:0x0037  */
    /* JADX WARN: Code duplicated, block: B:23:0x0039  */
    /* JADX WARN: Code duplicated, block: B:24:0x003c  */
    /* JADX WARN: Code duplicated, block: B:25:0x003e  */
    public final void q() throws IOException {
        int iA = a();
        int i10 = 2;
        if (iA == 2) {
            i10 = this.f29879k;
        } else if (iA == 70) {
            i10 = 4;
        } else if (iA == 76) {
            i10 = this.f29879k;
        } else if (iA != 83) {
            if (iA == 73) {
                i10 = 4;
            } else if (iA == 74) {
                i10 = 8;
            } else if (iA == 90) {
                i10 = 1;
            } else if (iA != 91) {
                switch (iA) {
                    case 4:
                    case 8:
                        i10 = 1;
                        break;
                    case 5:
                    case 9:
                        break;
                    case 6:
                    case 10:
                        i10 = 4;
                        break;
                    case 7:
                    case 11:
                        i10 = 8;
                        break;
                    default:
                        switch (iA) {
                            case 66:
                                i10 = 1;
                                break;
                            case 67:
                                break;
                            case 68:
                                i10 = 8;
                                break;
                            default:
                                throw new IllegalArgumentException(q.d(iA, "Signature type ", " is not supported"));
                        }
                        break;
                }
            } else {
                i10 = this.f29879k;
            }
        }
        p(i10);
    }

    @Override // java.io.InputStream
    public final int read() throws IOException {
        int i10 = this.f29873d;
        if (i10 == 0) {
            l();
            byte[] bArr = this.f29877h;
            int i11 = this.f29878i;
            this.f29878i = i11 + 1;
            return bArr[i11];
        }
        int i12 = this.j;
        int i13 = this.f29878i;
        if (i12 > i13) {
            byte[] bArr2 = this.f29877h;
            this.f29878i = i13 + 1;
            return bArr2[i13];
        }
        int i14 = this.f29876g;
        if (i14 > 0) {
            this.f29876g = i14 - 1;
            return -2;
        }
        if (this.f29874e > i10) {
            int i15 = this.f29870a.read();
            if (i15 != -1) {
                this.f29873d++;
            }
            return i15;
        }
        if (!i()) {
            return -1;
        }
        byte[] bArr3 = this.f29877h;
        int i16 = this.f29878i;
        this.f29878i = i16 + 1;
        return bArr3[i16];
    }

    @Override // java.io.InputStream
    public final int read(byte[] bArr, int i10, int i11) throws IOException {
        int i12 = this.f29873d;
        if (i12 == 0) {
            l();
            return k(i10, bArr, i11);
        }
        if (this.j > this.f29878i) {
            return k(i10, bArr, i11);
        }
        int i13 = this.f29876g;
        if (i13 > 0) {
            int iMin = Math.min(i11, i13);
            Arrays.fill(bArr, i10, i10 + iMin, (byte) -2);
            this.f29876g -= iMin;
            return iMin;
        }
        int i14 = this.f29874e;
        if (i14 <= i12) {
            if (i()) {
                return k(i10, bArr, i11);
            }
            return -1;
        }
        int i15 = this.f29870a.read(bArr, i10, Math.min(i11, i14 - i12));
        if (i15 != -1) {
            this.f29873d += i15;
        }
        return i15;
    }
}
