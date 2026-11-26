package vd;

import com.applovin.shadow.okio.Utf8;
import com.applovin.shadow.okio.internal.Buffer;
import com.huawei.hms.framework.common.NetworkUtil;
import com.huawei.openalliance.ad.ppskit.constant.ct;
import java.io.Closeable;
import java.io.EOFException;
import java.io.IOException;
import java.io.InputStream;
import java.nio.ByteBuffer;
import java.nio.channels.ByteChannel;
import java.nio.charset.Charset;
import java.util.Arrays;
import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes3.dex */
public final class e implements g, f, Cloneable, ByteChannel {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public d0 f35399a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public long f35400b;

    public static final class a implements Closeable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public e f35401a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public boolean f35402b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public d0 f35403c;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public byte[] f35405e;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public long f35404d = -1;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public int f35406f = -1;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public int f35407g = -1;

        public final void a(long j) {
            e eVar = this.f35401a;
            if (eVar == null) {
                throw new IllegalStateException("not attached to a buffer");
            }
            if (!this.f35402b) {
                throw new IllegalStateException("resizeBuffer() only permitted for read/write buffers");
            }
            long j10 = eVar.f35400b;
            if (j <= j10) {
                if (j < 0) {
                    throw new IllegalArgumentException(androidx.appcompat.view.menu.r.g(j, "newSize < 0: ").toString());
                }
                long j11 = j10 - j;
                while (j11 > 0) {
                    d0 d0Var = eVar.f35399a.f35398g;
                    int i10 = d0Var.f35394c;
                    long j12 = i10 - d0Var.f35393b;
                    if (j12 > j11) {
                        d0Var.f35394c = i10 - ((int) j11);
                        break;
                    } else {
                        eVar.f35399a = d0Var.a();
                        e0.a(d0Var);
                        j11 -= j12;
                    }
                }
                this.f35403c = null;
                this.f35404d = j;
                this.f35405e = null;
                this.f35406f = -1;
                this.f35407g = -1;
            } else if (j > j10) {
                long j13 = j - j10;
                boolean z10 = true;
                for (long j14 = 0; j13 > j14; j14 = 0) {
                    d0 d0VarP = eVar.p(1);
                    int iMin = (int) Math.min(j13, 8192 - d0VarP.f35394c);
                    int i11 = d0VarP.f35394c + iMin;
                    d0VarP.f35394c = i11;
                    j13 -= (long) iMin;
                    if (z10) {
                        this.f35403c = d0VarP;
                        this.f35404d = j10;
                        this.f35405e = d0VarP.f35392a;
                        this.f35406f = i11 - iMin;
                        this.f35407g = i11;
                        z10 = false;
                    }
                }
            }
            eVar.f35400b = j;
        }

        public final int b(long j) {
            e eVar = this.f35401a;
            if (eVar == null) {
                throw new IllegalStateException("not attached to a buffer");
            }
            if (j >= -1) {
                long j10 = eVar.f35400b;
                if (j <= j10) {
                    if (j == -1 || j == j10) {
                        this.f35403c = null;
                        this.f35404d = j;
                        this.f35405e = null;
                        this.f35406f = -1;
                        this.f35407g = -1;
                        return -1;
                    }
                    d0 d0Var = eVar.f35399a;
                    d0 d0Var2 = this.f35403c;
                    long j11 = 0;
                    if (d0Var2 != null) {
                        long j12 = this.f35404d - ((long) (this.f35406f - d0Var2.f35393b));
                        if (j12 > j) {
                            d0Var2 = d0Var;
                            d0Var = d0Var2;
                            j10 = j12;
                        } else {
                            j11 = j12;
                        }
                    } else {
                        d0Var2 = d0Var;
                    }
                    if (j10 - j > j - j11) {
                        while (true) {
                            long j13 = ((long) (d0Var2.f35394c - d0Var2.f35393b)) + j11;
                            if (j < j13) {
                                break;
                            }
                            d0Var2 = d0Var2.f35397f;
                            j11 = j13;
                        }
                    } else {
                        while (j10 > j) {
                            d0Var = d0Var.f35398g;
                            j10 -= (long) (d0Var.f35394c - d0Var.f35393b);
                        }
                        j11 = j10;
                        d0Var2 = d0Var;
                    }
                    if (this.f35402b && d0Var2.f35395d) {
                        byte[] bArr = d0Var2.f35392a;
                        d0 d0Var3 = new d0(Arrays.copyOf(bArr, bArr.length), d0Var2.f35393b, d0Var2.f35394c, false, true);
                        if (eVar.f35399a == d0Var2) {
                            eVar.f35399a = d0Var3;
                        }
                        d0Var2.b(d0Var3);
                        d0Var3.f35398g.a();
                        d0Var2 = d0Var3;
                    }
                    this.f35403c = d0Var2;
                    this.f35404d = j;
                    this.f35405e = d0Var2.f35392a;
                    int i10 = d0Var2.f35393b + ((int) (j - j11));
                    this.f35406f = i10;
                    int i11 = d0Var2.f35394c;
                    this.f35407g = i11;
                    return i11 - i10;
                }
            }
            StringBuilder sbD = com.applovin.impl.mediation.ads.d.d("offset=", j, " > size=");
            sbD.append(eVar.f35400b);
            throw new ArrayIndexOutOfBoundsException(sbD.toString());
        }

        @Override // java.io.Closeable, java.lang.AutoCloseable
        public final void close() {
            if (this.f35401a == null) {
                throw new IllegalStateException("not attached to a buffer");
            }
            this.f35401a = null;
            this.f35403c = null;
            this.f35404d = -1L;
            this.f35405e = null;
            this.f35406f = -1;
            this.f35407g = -1;
        }
    }

    public static final class b extends InputStream {
        public b() {
        }

        @Override // java.io.InputStream
        public final int available() {
            return (int) Math.min(e.this.f35400b, NetworkUtil.UNAVAILABLE);
        }

        @Override // java.io.InputStream, java.io.Closeable, java.lang.AutoCloseable
        public final void close() {
        }

        @Override // java.io.InputStream
        public final int read() {
            e eVar = e.this;
            if (eVar.f35400b > 0) {
                return eVar.readByte() & 255;
            }
            return -1;
        }

        @Override // java.io.InputStream
        public final int read(byte[] bArr, int i10, int i11) {
            return e.this.read(bArr, i10, i11);
        }

        public final String toString() {
            return e.this + ".inputStream()";
        }
    }

    public final void A(String str, int i10, int i11, Charset charset) {
        if (i10 < 0) {
            throw new IllegalArgumentException(androidx.appcompat.view.menu.r.f(i10, "beginIndex < 0: ").toString());
        }
        if (i11 < i10) {
            throw new IllegalArgumentException(androidx.appcompat.widget.p.a(i11, "endIndex < beginIndex: ", i10, " < ").toString());
        }
        if (i11 > str.length()) {
            StringBuilder sbB = androidx.appcompat.widget.p.b(i11, "endIndex > string.length: ", " > ");
            sbB.append(str.length());
            throw new IllegalArgumentException(sbB.toString().toString());
        }
        if (kotlin.jvm.internal.l.a(charset, xc.a.f36811b)) {
            D(i10, i11, str);
        } else {
            byte[] bytes = str.substring(i10, i11).getBytes(charset);
            write(bytes, 0, bytes.length);
        }
    }

    @Override // vd.g
    public final long C(b0 b0Var) throws IOException {
        long j = this.f35400b;
        if (j > 0) {
            b0Var.write(this, j);
        }
        return j;
    }

    public final void D(int i10, int i11, String str) {
        char cCharAt;
        if (i10 < 0) {
            throw new IllegalArgumentException(androidx.appcompat.view.menu.r.f(i10, "beginIndex < 0: ").toString());
        }
        if (i11 < i10) {
            throw new IllegalArgumentException(androidx.appcompat.widget.p.a(i11, "endIndex < beginIndex: ", i10, " < ").toString());
        }
        if (i11 > str.length()) {
            StringBuilder sbB = androidx.appcompat.widget.p.b(i11, "endIndex > string.length: ", " > ");
            sbB.append(str.length());
            throw new IllegalArgumentException(sbB.toString().toString());
        }
        while (i10 < i11) {
            char cCharAt2 = str.charAt(i10);
            if (cCharAt2 < 128) {
                d0 d0VarP = p(1);
                byte[] bArr = d0VarP.f35392a;
                int i12 = d0VarP.f35394c - i10;
                int iMin = Math.min(i11, 8192 - i12);
                int i13 = i10 + 1;
                bArr[i10 + i12] = (byte) cCharAt2;
                while (true) {
                    i10 = i13;
                    if (i10 >= iMin || (cCharAt = str.charAt(i10)) >= 128) {
                        break;
                    }
                    i13 = i10 + 1;
                    bArr[i10 + i12] = (byte) cCharAt;
                }
                int i14 = d0VarP.f35394c;
                int i15 = (i12 + i10) - i14;
                d0VarP.f35394c = i14 + i15;
                this.f35400b += (long) i15;
            } else {
                if (cCharAt2 < 2048) {
                    d0 d0VarP2 = p(2);
                    byte[] bArr2 = d0VarP2.f35392a;
                    int i16 = d0VarP2.f35394c;
                    bArr2[i16] = (byte) ((cCharAt2 >> 6) | 192);
                    bArr2[i16 + 1] = (byte) ((cCharAt2 & '?') | 128);
                    d0VarP2.f35394c = i16 + 2;
                    this.f35400b += 2;
                } else if (cCharAt2 < 55296 || cCharAt2 > 57343) {
                    d0 d0VarP3 = p(3);
                    byte[] bArr3 = d0VarP3.f35392a;
                    int i17 = d0VarP3.f35394c;
                    bArr3[i17] = (byte) ((cCharAt2 >> '\f') | 224);
                    bArr3[i17 + 1] = (byte) ((63 & (cCharAt2 >> 6)) | 128);
                    bArr3[i17 + 2] = (byte) ((cCharAt2 & '?') | 128);
                    d0VarP3.f35394c = i17 + 3;
                    this.f35400b += 3;
                } else {
                    int i18 = i10 + 1;
                    char cCharAt3 = i18 < i11 ? str.charAt(i18) : (char) 0;
                    if (cCharAt2 > 56319 || 56320 > cCharAt3 || cCharAt3 >= 57344) {
                        r(63);
                        i10 = i18;
                    } else {
                        int i19 = (((cCharAt2 & 1023) << 10) | (cCharAt3 & 1023)) + 65536;
                        d0 d0VarP4 = p(4);
                        byte[] bArr4 = d0VarP4.f35392a;
                        int i20 = d0VarP4.f35394c;
                        bArr4[i20] = (byte) ((i19 >> 18) | ct.f14579i);
                        bArr4[i20 + 1] = (byte) (((i19 >> 12) & 63) | 128);
                        bArr4[i20 + 2] = (byte) (((i19 >> 6) & 63) | 128);
                        bArr4[i20 + 3] = (byte) ((i19 & 63) | 128);
                        d0VarP4.f35394c = i20 + 4;
                        this.f35400b += 4;
                        i10 += 2;
                    }
                }
                i10++;
            }
        }
    }

    public final void F(String str) {
        D(0, str.length(), str);
    }

    public final void G(int i10) {
        if (i10 < 128) {
            r(i10);
            return;
        }
        if (i10 < 2048) {
            d0 d0VarP = p(2);
            byte[] bArr = d0VarP.f35392a;
            int i11 = d0VarP.f35394c;
            bArr[i11] = (byte) ((i10 >> 6) | 192);
            bArr[i11 + 1] = (byte) ((i10 & 63) | 128);
            d0VarP.f35394c = i11 + 2;
            this.f35400b += 2;
            return;
        }
        if (55296 <= i10 && i10 < 57344) {
            r(63);
            return;
        }
        if (i10 < 65536) {
            d0 d0VarP2 = p(3);
            byte[] bArr2 = d0VarP2.f35392a;
            int i12 = d0VarP2.f35394c;
            bArr2[i12] = (byte) ((i10 >> 12) | 224);
            bArr2[i12 + 1] = (byte) (((i10 >> 6) & 63) | 128);
            bArr2[i12 + 2] = (byte) ((i10 & 63) | 128);
            d0VarP2.f35394c = i12 + 3;
            this.f35400b += 3;
            return;
        }
        if (i10 > 1114111) {
            throw new IllegalArgumentException("Unexpected code point: 0x".concat(vd.b.d(i10)));
        }
        d0 d0VarP3 = p(4);
        byte[] bArr3 = d0VarP3.f35392a;
        int i13 = d0VarP3.f35394c;
        bArr3[i13] = (byte) ((i10 >> 18) | ct.f14579i);
        bArr3[i13 + 1] = (byte) (((i10 >> 12) & 63) | 128);
        bArr3[i13 + 2] = (byte) (((i10 >> 6) & 63) | 128);
        bArr3[i13 + 3] = (byte) ((i10 & 63) | 128);
        d0VarP3.f35394c = i13 + 4;
        this.f35400b += 4;
    }

    @Override // vd.g
    public final boolean M(long j, h hVar) {
        int iP = hVar.p();
        if (j >= 0 && iP >= 0 && this.f35400b - j >= iP && hVar.p() >= iP) {
            for (int i10 = 0; i10 < iP; i10++) {
                if (i(((long) i10) + j) == hVar.v(i10)) {
                }
            }
            return true;
        }
        return false;
    }

    @Override // vd.f
    public final long O(i0 i0Var) throws IOException {
        long j = 0;
        while (true) {
            long j10 = i0Var.read(this, 8192L);
            if (j10 == -1) {
                return j;
            }
            j += j10;
        }
    }

    public final void a() throws EOFException {
        skip(this.f35400b);
    }

    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public final e clone() {
        e eVar = new e();
        if (this.f35400b == 0) {
            return eVar;
        }
        d0 d0Var = this.f35399a;
        d0 d0VarC = d0Var.c();
        eVar.f35399a = d0VarC;
        d0VarC.f35398g = d0VarC;
        d0VarC.f35397f = d0VarC;
        for (d0 d0Var2 = d0Var.f35397f; d0Var2 != d0Var; d0Var2 = d0Var2.f35397f) {
            d0VarC.f35398g.b(d0Var2.c());
        }
        eVar.f35400b = this.f35400b;
        return eVar;
    }

    @Override // vd.f
    public final /* bridge */ /* synthetic */ f c(h hVar) {
        q(hVar);
        return this;
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable, java.nio.channels.Channel, vd.g0
    public final void close() {
    }

    public final long d() {
        long j = this.f35400b;
        if (j == 0) {
            return 0L;
        }
        d0 d0Var = this.f35399a.f35398g;
        int i10 = d0Var.f35394c;
        return (i10 >= 8192 || !d0Var.f35396e) ? j : j - ((long) (i10 - d0Var.f35393b));
    }

    @Override // vd.f
    public final f emit() {
        return this;
    }

    @Override // vd.f
    public final f emitCompleteSegments() {
        return this;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof e)) {
            return false;
        }
        long j = this.f35400b;
        e eVar = (e) obj;
        if (j != eVar.f35400b) {
            return false;
        }
        if (j == 0) {
            return true;
        }
        d0 d0Var = this.f35399a;
        d0 d0Var2 = eVar.f35399a;
        int i10 = d0Var.f35393b;
        int i11 = d0Var2.f35393b;
        long j10 = 0;
        while (j10 < this.f35400b) {
            long jMin = Math.min(d0Var.f35394c - i10, d0Var2.f35394c - i11);
            long j11 = 0;
            while (j11 < jMin) {
                int i12 = i10 + 1;
                int i13 = i11 + 1;
                if (d0Var.f35392a[i10] != d0Var2.f35392a[i11]) {
                    return false;
                }
                j11++;
                i10 = i12;
                i11 = i13;
            }
            if (i10 == d0Var.f35394c) {
                d0Var = d0Var.f35397f;
                i10 = d0Var.f35393b;
            }
            if (i11 == d0Var2.f35394c) {
                d0Var2 = d0Var2.f35397f;
                i11 = d0Var2.f35393b;
            }
            j10 += jMin;
        }
        return true;
    }

    @Override // vd.g
    public final boolean exhausted() {
        return this.f35400b == 0;
    }

    @Override // vd.f, vd.g0, java.io.Flushable
    public final void flush() {
    }

    @Override // vd.g
    public final e getBuffer() {
        return this;
    }

    public final void h(long j, e eVar, long j10) {
        long j11 = j;
        vd.b.b(this.f35400b, j11, j10);
        if (j10 == 0) {
            return;
        }
        eVar.f35400b += j10;
        d0 d0Var = this.f35399a;
        while (true) {
            long j12 = d0Var.f35394c - d0Var.f35393b;
            if (j11 < j12) {
                break;
            }
            j11 -= j12;
            d0Var = d0Var.f35397f;
        }
        d0 d0Var2 = d0Var;
        long j13 = j10;
        while (j13 > 0) {
            d0 d0VarC = d0Var2.c();
            int i10 = d0VarC.f35393b + ((int) j11);
            d0VarC.f35393b = i10;
            d0VarC.f35394c = Math.min(i10 + ((int) j13), d0VarC.f35394c);
            d0 d0Var3 = eVar.f35399a;
            if (d0Var3 == null) {
                d0VarC.f35398g = d0VarC;
                d0VarC.f35397f = d0VarC;
                eVar.f35399a = d0VarC;
            } else {
                d0Var3.f35398g.b(d0VarC);
            }
            j13 -= (long) (d0VarC.f35394c - d0VarC.f35393b);
            d0Var2 = d0Var2.f35397f;
            j11 = 0;
        }
    }

    public final int hashCode() {
        d0 d0Var = this.f35399a;
        if (d0Var == null) {
            return 0;
        }
        int i10 = 1;
        do {
            int i11 = d0Var.f35394c;
            for (int i12 = d0Var.f35393b; i12 < i11; i12++) {
                i10 = (i10 * 31) + d0Var.f35392a[i12];
            }
            d0Var = d0Var.f35397f;
        } while (d0Var != this.f35399a);
        return i10;
    }

    public final byte i(long j) {
        vd.b.b(this.f35400b, j, 1L);
        d0 d0Var = this.f35399a;
        d0Var.getClass();
        long j10 = this.f35400b;
        if (j10 - j < j) {
            while (j10 > j) {
                d0Var = d0Var.f35398g;
                j10 -= (long) (d0Var.f35394c - d0Var.f35393b);
            }
            return d0Var.f35392a[(int) ((((long) d0Var.f35393b) + j) - j10)];
        }
        long j11 = 0;
        while (true) {
            int i10 = d0Var.f35394c;
            int i11 = d0Var.f35393b;
            long j12 = ((long) (i10 - i11)) + j11;
            if (j12 > j) {
                return d0Var.f35392a[(int) ((((long) i11) + j) - j11)];
            }
            d0Var = d0Var.f35397f;
            j11 = j12;
        }
    }

    @Override // vd.g
    public final long indexOf(byte b10, long j, long j10) {
        d0 d0Var;
        long j11 = j;
        long j12 = j10;
        long j13 = 0;
        if (0 > j11 || j11 > j12) {
            throw new IllegalArgumentException(("size=" + this.f35400b + " fromIndex=" + j11 + " toIndex=" + j12).toString());
        }
        long j14 = this.f35400b;
        if (j12 > j14) {
            j12 = j14;
        }
        long j15 = -1;
        if (j11 == j12 || (d0Var = this.f35399a) == null) {
            return -1L;
        }
        if (j14 - j11 < j11) {
            while (j14 > j11) {
                d0Var = d0Var.f35398g;
                j14 -= (long) (d0Var.f35394c - d0Var.f35393b);
            }
            while (j14 < j12) {
                byte[] bArr = d0Var.f35392a;
                long j16 = j15;
                int iMin = (int) Math.min(d0Var.f35394c, (((long) d0Var.f35393b) + j12) - j14);
                for (int i10 = (int) ((((long) d0Var.f35393b) + j11) - j14); i10 < iMin; i10++) {
                    if (bArr[i10] == b10) {
                        return ((long) (i10 - d0Var.f35393b)) + j14;
                    }
                }
                j14 += (long) (d0Var.f35394c - d0Var.f35393b);
                d0Var = d0Var.f35397f;
                j15 = j16;
                j11 = j14;
            }
            return j15;
        }
        while (true) {
            long j17 = ((long) (d0Var.f35394c - d0Var.f35393b)) + j13;
            if (j17 > j11) {
                break;
            }
            d0Var = d0Var.f35397f;
            j13 = j17;
        }
        while (j13 < j12) {
            byte[] bArr2 = d0Var.f35392a;
            int iMin2 = (int) Math.min(d0Var.f35394c, (((long) d0Var.f35393b) + j12) - j13);
            for (int i11 = (int) ((((long) d0Var.f35393b) + j11) - j13); i11 < iMin2; i11++) {
                if (bArr2[i11] == b10) {
                    return ((long) (i11 - d0Var.f35393b)) + j13;
                }
            }
            j13 += (long) (d0Var.f35394c - d0Var.f35393b);
            d0Var = d0Var.f35397f;
            j11 = j13;
        }
        return -1L;
    }

    @Override // vd.g
    public final InputStream inputStream() {
        return new b();
    }

    @Override // java.nio.channels.Channel
    public final boolean isOpen() {
        return true;
    }

    @Override // vd.g
    public final void j(e eVar, long j) throws EOFException {
        long j10 = this.f35400b;
        if (j10 >= j) {
            eVar.write(this, j);
        } else {
            eVar.write(this, j10);
            throw new EOFException();
        }
    }

    public final long k(h hVar) {
        int i10;
        int i11;
        d0 d0Var = this.f35399a;
        if (d0Var == null) {
            return -1L;
        }
        long j = this.f35400b;
        long j10 = 0;
        if (j < 0) {
            while (j > 0) {
                d0Var = d0Var.f35398g;
                j -= (long) (d0Var.f35394c - d0Var.f35393b);
            }
            if (hVar.p() == 2) {
                byte bV = hVar.v(0);
                byte bV2 = hVar.v(1);
                while (j < this.f35400b) {
                    byte[] bArr = d0Var.f35392a;
                    i10 = (int) ((((long) d0Var.f35393b) + j10) - j);
                    int i12 = d0Var.f35394c;
                    while (true) {
                        if (i10 >= i12) {
                            j10 = ((long) (d0Var.f35394c - d0Var.f35393b)) + j;
                            d0Var = d0Var.f35397f;
                            j = j10;
                        } else {
                            byte b10 = bArr[i10];
                            if (b10 == bV || b10 == bV2) {
                                i11 = d0Var.f35393b;
                            } else {
                                i10++;
                            }
                        }
                    }
                }
                return -1L;
            }
            byte[] bArrU = hVar.u();
            while (j < this.f35400b) {
                byte[] bArr2 = d0Var.f35392a;
                i10 = (int) ((((long) d0Var.f35393b) + j10) - j);
                int i13 = d0Var.f35394c;
                while (true) {
                    if (i10 < i13) {
                        byte b11 = bArr2[i10];
                        int length = bArrU.length;
                        int i14 = 0;
                        while (true) {
                            if (i14 >= length) {
                                i10++;
                            } else if (b11 == bArrU[i14]) {
                                i11 = d0Var.f35393b;
                            } else {
                                i14++;
                            }
                        }
                    } else {
                        j10 = ((long) (d0Var.f35394c - d0Var.f35393b)) + j;
                        d0Var = d0Var.f35397f;
                        j = j10;
                    }
                }
            }
            return -1L;
        }
        j = 0;
        while (true) {
            long j11 = ((long) (d0Var.f35394c - d0Var.f35393b)) + j;
            if (j11 > 0) {
                break;
            }
            d0Var = d0Var.f35397f;
            j = j11;
        }
        if (hVar.p() == 2) {
            byte bV3 = hVar.v(0);
            byte bV4 = hVar.v(1);
            while (j < this.f35400b) {
                byte[] bArr3 = d0Var.f35392a;
                i10 = (int) ((((long) d0Var.f35393b) + j10) - j);
                int i15 = d0Var.f35394c;
                while (true) {
                    if (i10 >= i15) {
                        j10 = ((long) (d0Var.f35394c - d0Var.f35393b)) + j;
                        d0Var = d0Var.f35397f;
                        j = j10;
                    } else {
                        byte b12 = bArr3[i10];
                        if (b12 == bV3 || b12 == bV4) {
                            i11 = d0Var.f35393b;
                        } else {
                            i10++;
                        }
                    }
                }
            }
            return -1L;
        }
        byte[] bArrU2 = hVar.u();
        while (j < this.f35400b) {
            byte[] bArr4 = d0Var.f35392a;
            i10 = (int) ((((long) d0Var.f35393b) + j10) - j);
            int i16 = d0Var.f35394c;
            while (true) {
                if (i10 < i16) {
                    byte b13 = bArr4[i10];
                    int length2 = bArrU2.length;
                    int i17 = 0;
                    while (true) {
                        if (i17 >= length2) {
                            i10++;
                        } else if (b13 == bArrU2[i17]) {
                            i11 = d0Var.f35393b;
                        } else {
                            i17++;
                        }
                    }
                } else {
                    j10 = ((long) (d0Var.f35394c - d0Var.f35393b)) + j;
                    d0Var = d0Var.f35397f;
                    j = j10;
                }
            }
        }
        return -1L;
        return ((long) (i10 - i11)) + j;
    }

    public final a l(a aVar) {
        byte[] bArr = wd.a.f36281a;
        if (aVar == vd.b.f35379a) {
            aVar = new a();
        }
        if (aVar.f35401a != null) {
            throw new IllegalStateException("already attached to a buffer");
        }
        aVar.f35401a = this;
        aVar.f35402b = true;
        return aVar;
    }

    public final h m(int i10) {
        if (i10 == 0) {
            return h.f35414d;
        }
        vd.b.b(this.f35400b, 0L, i10);
        d0 d0Var = this.f35399a;
        int i11 = 0;
        int i12 = 0;
        int i13 = 0;
        while (i12 < i10) {
            int i14 = d0Var.f35394c;
            int i15 = d0Var.f35393b;
            if (i14 == i15) {
                throw new AssertionError("s.limit == s.pos");
            }
            i12 += i14 - i15;
            i13++;
            d0Var = d0Var.f35397f;
        }
        byte[][] bArr = new byte[i13][];
        int[] iArr = new int[i13 * 2];
        d0 d0Var2 = this.f35399a;
        int i16 = 0;
        while (i11 < i10) {
            bArr[i16] = d0Var2.f35392a;
            i11 += d0Var2.f35394c - d0Var2.f35393b;
            iArr[i16] = Math.min(i11, i10);
            iArr[i16 + i13] = d0Var2.f35393b;
            d0Var2.f35395d = true;
            i16++;
            d0Var2 = d0Var2.f35397f;
        }
        return new f0(bArr, iArr);
    }

    @Override // vd.f
    public final /* bridge */ /* synthetic */ f o(int i10, byte[] bArr, int i11) {
        write(bArr, i10, i11);
        return this;
    }

    public final d0 p(int i10) {
        if (i10 < 1 || i10 > 8192) {
            throw new IllegalArgumentException("unexpected capacity");
        }
        d0 d0Var = this.f35399a;
        if (d0Var == null) {
            d0 d0VarB = e0.b();
            this.f35399a = d0VarB;
            d0VarB.f35398g = d0VarB;
            d0VarB.f35397f = d0VarB;
            return d0VarB;
        }
        d0 d0Var2 = d0Var.f35398g;
        if (d0Var2.f35394c + i10 <= 8192 && d0Var2.f35396e) {
            return d0Var2;
        }
        d0 d0VarB2 = e0.b();
        d0Var2.b(d0VarB2);
        return d0VarB2;
    }

    @Override // vd.g
    public final c0 peek() {
        return new c0(new a0(this));
    }

    public final void q(h hVar) {
        hVar.F(hVar.p(), this);
    }

    public final void r(int i10) {
        d0 d0VarP = p(1);
        byte[] bArr = d0VarP.f35392a;
        int i11 = d0VarP.f35394c;
        d0VarP.f35394c = i11 + 1;
        bArr[i11] = (byte) i10;
        this.f35400b++;
    }

    @Override // java.nio.channels.ReadableByteChannel
    public final int read(ByteBuffer byteBuffer) throws IOException {
        d0 d0Var = this.f35399a;
        if (d0Var == null) {
            return -1;
        }
        int iMin = Math.min(byteBuffer.remaining(), d0Var.f35394c - d0Var.f35393b);
        byteBuffer.put(d0Var.f35392a, d0Var.f35393b, iMin);
        int i10 = d0Var.f35393b + iMin;
        d0Var.f35393b = i10;
        this.f35400b -= (long) iMin;
        if (i10 == d0Var.f35394c) {
            this.f35399a = d0Var.a();
            e0.a(d0Var);
        }
        return iMin;
    }

    public final int read(byte[] bArr, int i10, int i11) {
        vd.b.b(bArr.length, i10, i11);
        d0 d0Var = this.f35399a;
        if (d0Var == null) {
            return -1;
        }
        int iMin = Math.min(i11, d0Var.f35394c - d0Var.f35393b);
        byte[] bArr2 = d0Var.f35392a;
        int i12 = d0Var.f35393b;
        a8.d.c(bArr2, i10, i12, bArr, i12 + iMin);
        int i13 = d0Var.f35393b + iMin;
        d0Var.f35393b = i13;
        this.f35400b -= (long) iMin;
        if (i13 == d0Var.f35394c) {
            this.f35399a = d0Var.a();
            e0.a(d0Var);
        }
        return iMin;
    }

    @Override // vd.i0
    public final long read(e eVar, long j) {
        if (j < 0) {
            throw new IllegalArgumentException(androidx.appcompat.view.menu.r.g(j, "byteCount < 0: ").toString());
        }
        long j10 = this.f35400b;
        if (j10 == 0) {
            return -1L;
        }
        if (j > j10) {
            j = j10;
        }
        eVar.write(this, j);
        return j;
    }

    @Override // vd.g
    public final byte readByte() throws EOFException {
        long j = this.f35400b;
        if (j == 0) {
            throw new EOFException();
        }
        d0 d0Var = this.f35399a;
        int i10 = d0Var.f35393b;
        int i11 = d0Var.f35394c;
        int i12 = i10 + 1;
        byte b10 = d0Var.f35392a[i10];
        this.f35400b = j - 1;
        if (i12 != i11) {
            d0Var.f35393b = i12;
            return b10;
        }
        this.f35399a = d0Var.a();
        e0.a(d0Var);
        return b10;
    }

    @Override // vd.g
    public final byte[] readByteArray() {
        return readByteArray(this.f35400b);
    }

    public final byte[] readByteArray(long j) throws EOFException {
        if (j < 0 || j > 2147483647L) {
            throw new IllegalArgumentException(androidx.appcompat.view.menu.r.g(j, "byteCount: ").toString());
        }
        if (this.f35400b < j) {
            throw new EOFException();
        }
        byte[] bArr = new byte[(int) j];
        readFully(bArr);
        return bArr;
    }

    @Override // vd.g
    public final h readByteString() {
        return readByteString(this.f35400b);
    }

    @Override // vd.g
    public final h readByteString(long j) throws EOFException {
        if (j < 0 || j > 2147483647L) {
            throw new IllegalArgumentException(androidx.appcompat.view.menu.r.g(j, "byteCount: ").toString());
        }
        if (this.f35400b < j) {
            throw new EOFException();
        }
        if (j < 4096) {
            return new h(readByteArray(j));
        }
        h hVarM = m((int) j);
        skip(j);
        return hVarM;
    }

    @Override // vd.g
    public final long readDecimalLong() throws EOFException {
        byte b10;
        long j = 0;
        if (this.f35400b == 0) {
            throw new EOFException();
        }
        int i10 = 0;
        long j10 = 0;
        long j11 = -7;
        boolean z10 = false;
        boolean z11 = false;
        loop0: while (true) {
            d0 d0Var = this.f35399a;
            byte[] bArr = d0Var.f35392a;
            int i11 = d0Var.f35393b;
            int i12 = d0Var.f35394c;
            while (true) {
                if (i11 >= i12) {
                    j = j;
                    break;
                }
                b10 = bArr[i11];
                if (b10 < 48 || b10 > 57) {
                    j = j;
                    if (b10 != 45 || i10 != 0) {
                        z11 = true;
                        break;
                    }
                    j11--;
                    z10 = true;
                } else {
                    int i13 = 48 - b10;
                    if (j10 < Buffer.OVERFLOW_ZONE || (j10 == Buffer.OVERFLOW_ZONE && i13 < j11)) {
                        break loop0;
                    }
                    j10 = (j10 * 10) + ((long) i13);
                }
                i11++;
                i10++;
                j = j;
            }
            if (i11 == i12) {
                this.f35399a = d0Var.a();
                e0.a(d0Var);
            } else {
                d0Var.f35393b = i11;
            }
            if (z11 || this.f35399a == null) {
                long j12 = this.f35400b - ((long) i10);
                this.f35400b = j12;
                if (i10 >= (z10 ? 2 : 1)) {
                    return z10 ? j10 : -j10;
                }
                if (j12 == j) {
                    throw new EOFException();
                }
                StringBuilder sbF = androidx.appcompat.app.t.f(z10 ? "Expected a digit" : "Expected a digit or '-'", " but was 0x");
                sbF.append(vd.b.c(i(j)));
                throw new NumberFormatException(sbF.toString());
            }
            j = j;
        }
        e eVar = new e();
        eVar.s(j10);
        eVar.r(b10);
        if (!z10) {
            eVar.readByte();
        }
        throw new NumberFormatException("Number too large: ".concat(eVar.readUtf8()));
    }

    @Override // vd.g
    public final void readFully(byte[] bArr) throws EOFException {
        int i10 = 0;
        while (i10 < bArr.length) {
            int i11 = read(bArr, i10, bArr.length - i10);
            if (i11 == -1) {
                throw new EOFException();
            }
            i10 += i11;
        }
    }

    @Override // vd.g
    public final long readHexadecimalUnsignedLong() throws EOFException {
        int i10;
        if (this.f35400b == 0) {
            throw new EOFException();
        }
        int i11 = 0;
        long j = 0;
        boolean z10 = false;
        do {
            d0 d0Var = this.f35399a;
            byte[] bArr = d0Var.f35392a;
            int i12 = d0Var.f35393b;
            int i13 = d0Var.f35394c;
            while (i12 < i13) {
                byte b10 = bArr[i12];
                if (b10 >= 48 && b10 <= 57) {
                    i10 = b10 - 48;
                } else if (b10 >= 97 && b10 <= 102) {
                    i10 = b10 - 87;
                } else {
                    if (b10 < 65 || b10 > 70) {
                        if (i11 == 0) {
                            throw new NumberFormatException("Expected leading [0-9a-fA-F] character but was 0x".concat(vd.b.c(b10)));
                        }
                        z10 = true;
                        break;
                    }
                    i10 = b10 - 55;
                }
                if (((-1152921504606846976L) & j) != 0) {
                    e eVar = new e();
                    eVar.u(j);
                    eVar.r(b10);
                    throw new NumberFormatException("Number too large: ".concat(eVar.readUtf8()));
                }
                j = (j << 4) | ((long) i10);
                i12++;
                i11++;
            }
            if (i12 == i13) {
                this.f35399a = d0Var.a();
                e0.a(d0Var);
            } else {
                d0Var.f35393b = i12;
            }
            if (z10) {
                break;
            }
        } while (this.f35399a != null);
        this.f35400b -= (long) i11;
        return j;
    }

    @Override // vd.g
    public final int readInt() throws EOFException {
        long j = this.f35400b;
        if (j < 4) {
            throw new EOFException();
        }
        d0 d0Var = this.f35399a;
        int i10 = d0Var.f35393b;
        int i11 = d0Var.f35394c;
        if (i11 - i10 < 4) {
            return ((readByte() & 255) << 24) | ((readByte() & 255) << 16) | ((readByte() & 255) << 8) | (readByte() & 255);
        }
        byte[] bArr = d0Var.f35392a;
        int i12 = i10 + 3;
        int i13 = ((bArr[i10 + 1] & 255) << 16) | ((bArr[i10] & 255) << 24) | ((bArr[i10 + 2] & 255) << 8);
        int i14 = i10 + 4;
        int i15 = (bArr[i12] & 255) | i13;
        this.f35400b = j - 4;
        if (i14 != i11) {
            d0Var.f35393b = i14;
            return i15;
        }
        this.f35399a = d0Var.a();
        e0.a(d0Var);
        return i15;
    }

    @Override // vd.g
    public final int readIntLe() throws EOFException {
        int i10 = readInt();
        a aVar = vd.b.f35379a;
        return ((i10 & SnappyFramed.STREAM_IDENTIFIER_FLAG) << 24) | (((-16777216) & i10) >>> 24) | ((16711680 & i10) >>> 8) | ((65280 & i10) << 8);
    }

    @Override // vd.g
    public final long readLong() throws EOFException {
        long j = this.f35400b;
        if (j < 8) {
            throw new EOFException();
        }
        d0 d0Var = this.f35399a;
        int i10 = d0Var.f35393b;
        int i11 = d0Var.f35394c;
        if (i11 - i10 < 8) {
            return ((((long) readInt()) & 4294967295L) << 32) | (4294967295L & ((long) readInt()));
        }
        byte[] bArr = d0Var.f35392a;
        int i12 = i10 + 7;
        long j10 = ((((long) bArr[i10 + 1]) & 255) << 48) | ((((long) bArr[i10]) & 255) << 56) | ((((long) bArr[i10 + 2]) & 255) << 40) | ((((long) bArr[i10 + 3]) & 255) << 32) | ((((long) bArr[i10 + 4]) & 255) << 24) | ((((long) bArr[i10 + 5]) & 255) << 16) | ((((long) bArr[i10 + 6]) & 255) << 8);
        int i13 = i10 + 8;
        long j11 = j10 | (((long) bArr[i12]) & 255);
        this.f35400b = j - 8;
        if (i13 != i11) {
            d0Var.f35393b = i13;
            return j11;
        }
        this.f35399a = d0Var.a();
        e0.a(d0Var);
        return j11;
    }

    @Override // vd.g
    public final short readShort() throws EOFException {
        long j = this.f35400b;
        if (j < 2) {
            throw new EOFException();
        }
        d0 d0Var = this.f35399a;
        int i10 = d0Var.f35393b;
        int i11 = d0Var.f35394c;
        if (i11 - i10 < 2) {
            return (short) (((readByte() & 255) << 8) | (readByte() & 255));
        }
        byte[] bArr = d0Var.f35392a;
        int i12 = i10 + 1;
        int i13 = (bArr[i10] & 255) << 8;
        int i14 = i10 + 2;
        int i15 = (bArr[i12] & 255) | i13;
        this.f35400b = j - 2;
        if (i14 == i11) {
            this.f35399a = d0Var.a();
            e0.a(d0Var);
        } else {
            d0Var.f35393b = i14;
        }
        return (short) i15;
    }

    @Override // vd.g
    public final short readShortLe() throws EOFException {
        short s10 = readShort();
        a aVar = vd.b.f35379a;
        return (short) (((s10 & 255) << 8) | ((65280 & s10) >>> 8));
    }

    public final String readString(long j, Charset charset) throws EOFException {
        if (j < 0 || j > 2147483647L) {
            throw new IllegalArgumentException(androidx.appcompat.view.menu.r.g(j, "byteCount: ").toString());
        }
        if (this.f35400b < j) {
            throw new EOFException();
        }
        if (j == 0) {
            return "";
        }
        d0 d0Var = this.f35399a;
        int i10 = d0Var.f35393b;
        if (((long) i10) + j > d0Var.f35394c) {
            return new String(readByteArray(j), charset);
        }
        int i11 = (int) j;
        String str = new String(d0Var.f35392a, i10, i11, charset);
        int i12 = d0Var.f35393b + i11;
        d0Var.f35393b = i12;
        this.f35400b -= j;
        if (i12 == d0Var.f35394c) {
            this.f35399a = d0Var.a();
            e0.a(d0Var);
        }
        return str;
    }

    @Override // vd.g
    public final String readString(Charset charset) {
        return readString(this.f35400b, charset);
    }

    public final String readUtf8() {
        return readString(this.f35400b, xc.a.f36811b);
    }

    public final int readUtf8CodePoint() throws EOFException {
        int i10;
        int i11;
        int i12;
        if (this.f35400b == 0) {
            throw new EOFException();
        }
        byte bI = i(0L);
        if ((bI & 128) == 0) {
            i10 = bI & 127;
            i11 = 1;
            i12 = 0;
        } else if ((bI & 224) == 192) {
            i10 = bI & 31;
            i11 = 2;
            i12 = 128;
        } else if ((bI & 240) == 224) {
            i10 = bI & 15;
            i11 = 3;
            i12 = 2048;
        } else {
            if ((bI & 248) != 240) {
                skip(1L);
                return Utf8.REPLACEMENT_CODE_POINT;
            }
            i10 = bI & 7;
            i11 = 4;
            i12 = 65536;
        }
        long j = i11;
        if (this.f35400b < j) {
            StringBuilder sbB = androidx.appcompat.widget.p.b(i11, "size < ", ": ");
            sbB.append(this.f35400b);
            sbB.append(" (to read code point prefixed 0x");
            sbB.append(vd.b.c(bI));
            sbB.append(')');
            throw new EOFException(sbB.toString());
        }
        for (int i13 = 1; i13 < i11; i13++) {
            long j10 = i13;
            byte bI2 = i(j10);
            if ((bI2 & 192) != 128) {
                skip(j10);
                return Utf8.REPLACEMENT_CODE_POINT;
            }
            i10 = (i10 << 6) | (bI2 & Utf8.REPLACEMENT_BYTE);
        }
        skip(j);
        if (i10 > 1114111) {
            return Utf8.REPLACEMENT_CODE_POINT;
        }
        return ((55296 > i10 || i10 >= 57344) && i10 >= i12) ? i10 : Utf8.REPLACEMENT_CODE_POINT;
    }

    @Override // vd.g
    public final String readUtf8LineStrict() throws EOFException {
        return readUtf8LineStrict(Long.MAX_VALUE);
    }

    @Override // vd.g
    public final String readUtf8LineStrict(long j) throws EOFException {
        if (j < 0) {
            throw new IllegalArgumentException(androidx.appcompat.view.menu.r.g(j, "limit < 0: ").toString());
        }
        long j10 = j != Long.MAX_VALUE ? j + 1 : Long.MAX_VALUE;
        long jIndexOf = indexOf((byte) 10, 0L, j10);
        if (jIndexOf != -1) {
            return wd.a.b(this, jIndexOf);
        }
        if (j10 < this.f35400b && i(j10 - 1) == 13 && i(j10) == 10) {
            return wd.a.b(this, j10);
        }
        e eVar = new e();
        h(0L, eVar, Math.min(32, this.f35400b));
        throw new EOFException("\\n not found: limit=" + Math.min(this.f35400b, j) + " content=" + eVar.readByteString(eVar.f35400b).q() + (char) 8230);
    }

    @Override // vd.g
    public final boolean request(long j) {
        return this.f35400b >= j;
    }

    @Override // vd.g
    public final void require(long j) throws EOFException {
        if (this.f35400b < j) {
            throw new EOFException();
        }
    }

    public final void s(long j) {
        if (j == 0) {
            r(48);
            return;
        }
        boolean z10 = false;
        int i10 = 1;
        if (j < 0) {
            j = -j;
            if (j < 0) {
                D(0, 20, "-9223372036854775808");
                return;
            }
            z10 = true;
        }
        if (j < 100000000) {
            if (j < 10000) {
                if (j >= 100) {
                    i10 = j < 1000 ? 3 : 4;
                } else if (j >= 10) {
                    i10 = 2;
                }
            } else if (j < 1000000) {
                i10 = j < 100000 ? 5 : 6;
            } else {
                i10 = j < 10000000 ? 7 : 8;
            }
        } else if (j < 1000000000000L) {
            if (j < 10000000000L) {
                i10 = j < 1000000000 ? 9 : 10;
            } else {
                i10 = j < 100000000000L ? 11 : 12;
            }
        } else if (j < 1000000000000000L) {
            if (j < 10000000000000L) {
                i10 = 13;
            } else {
                i10 = j < 100000000000000L ? 14 : 15;
            }
        } else if (j < 100000000000000000L) {
            i10 = j < 10000000000000000L ? 16 : 17;
        } else {
            i10 = j < 1000000000000000000L ? 18 : 19;
        }
        if (z10) {
            i10++;
        }
        d0 d0VarP = p(i10);
        byte[] bArr = d0VarP.f35392a;
        int i11 = d0VarP.f35394c + i10;
        while (j != 0) {
            long j10 = 10;
            i11--;
            bArr[i11] = wd.a.f36281a[(int) (j % j10)];
            j /= j10;
        }
        if (z10) {
            bArr[i11 - 1] = 45;
        }
        d0VarP.f35394c += i10;
        this.f35400b += (long) i10;
    }

    @Override // vd.g
    public final void skip(long j) throws EOFException {
        while (j > 0) {
            d0 d0Var = this.f35399a;
            if (d0Var == null) {
                throw new EOFException();
            }
            int iMin = (int) Math.min(j, d0Var.f35394c - d0Var.f35393b);
            long j10 = iMin;
            this.f35400b -= j10;
            j -= j10;
            int i10 = d0Var.f35393b + iMin;
            d0Var.f35393b = i10;
            if (i10 == d0Var.f35394c) {
                this.f35399a = d0Var.a();
                e0.a(d0Var);
            }
        }
    }

    @Override // vd.i0
    public final j0 timeout() {
        return j0.NONE;
    }

    public final String toString() {
        long j = this.f35400b;
        if (j <= 2147483647L) {
            return m((int) j).toString();
        }
        throw new IllegalStateException(("size > Int.MAX_VALUE: " + this.f35400b).toString());
    }

    public final void u(long j) {
        if (j == 0) {
            r(48);
            return;
        }
        long j10 = (j >>> 1) | j;
        long j11 = j10 | (j10 >>> 2);
        long j12 = j11 | (j11 >>> 4);
        long j13 = j12 | (j12 >>> 8);
        long j14 = j13 | (j13 >>> 16);
        long j15 = j14 | (j14 >>> 32);
        long j16 = j15 - ((j15 >>> 1) & 6148914691236517205L);
        long j17 = ((j16 >>> 2) & 3689348814741910323L) + (j16 & 3689348814741910323L);
        long j18 = ((j17 >>> 4) + j17) & 1085102592571150095L;
        long j19 = j18 + (j18 >>> 8);
        long j20 = j19 + (j19 >>> 16);
        int i10 = (int) ((((j20 & 63) + ((j20 >>> 32) & 63)) + ((long) 3)) / ((long) 4));
        d0 d0VarP = p(i10);
        byte[] bArr = d0VarP.f35392a;
        int i11 = d0VarP.f35394c;
        for (int i12 = (i11 + i10) - 1; i12 >= i11; i12--) {
            bArr[i12] = wd.a.f36281a[(int) (15 & j)];
            j >>>= 4;
        }
        d0VarP.f35394c += i10;
        this.f35400b += (long) i10;
    }

    public final void v(int i10) {
        d0 d0VarP = p(4);
        byte[] bArr = d0VarP.f35392a;
        int i11 = d0VarP.f35394c;
        bArr[i11] = (byte) ((i10 >>> 24) & SnappyFramed.STREAM_IDENTIFIER_FLAG);
        bArr[i11 + 1] = (byte) ((i10 >>> 16) & SnappyFramed.STREAM_IDENTIFIER_FLAG);
        bArr[i11 + 2] = (byte) ((i10 >>> 8) & SnappyFramed.STREAM_IDENTIFIER_FLAG);
        bArr[i11 + 3] = (byte) (i10 & SnappyFramed.STREAM_IDENTIFIER_FLAG);
        d0VarP.f35394c = i11 + 4;
        this.f35400b += 4;
    }

    public final void w(long j) {
        d0 d0VarP = p(8);
        byte[] bArr = d0VarP.f35392a;
        int i10 = d0VarP.f35394c;
        bArr[i10] = (byte) ((j >>> 56) & 255);
        bArr[i10 + 1] = (byte) ((j >>> 48) & 255);
        bArr[i10 + 2] = (byte) ((j >>> 40) & 255);
        bArr[i10 + 3] = (byte) ((j >>> 32) & 255);
        bArr[i10 + 4] = (byte) ((j >>> 24) & 255);
        bArr[i10 + 5] = (byte) ((j >>> 16) & 255);
        bArr[i10 + 6] = (byte) ((j >>> 8) & 255);
        bArr[i10 + 7] = (byte) (j & 255);
        d0VarP.f35394c = i10 + 8;
        this.f35400b += 8;
    }

    @Override // java.nio.channels.WritableByteChannel
    public final int write(ByteBuffer byteBuffer) throws IOException {
        int iRemaining = byteBuffer.remaining();
        int i10 = iRemaining;
        while (i10 > 0) {
            d0 d0VarP = p(1);
            int iMin = Math.min(i10, 8192 - d0VarP.f35394c);
            byteBuffer.get(d0VarP.f35392a, d0VarP.f35394c, iMin);
            i10 -= iMin;
            d0VarP.f35394c += iMin;
        }
        this.f35400b += (long) iRemaining;
        return iRemaining;
    }

    @Override // vd.f
    public final f write(byte[] bArr) {
        write(bArr, 0, bArr.length);
        return this;
    }

    @Override // vd.g0
    public final void write(e eVar, long j) {
        d0 d0VarB;
        if (eVar == this) {
            throw new IllegalArgumentException("source == this");
        }
        vd.b.b(eVar.f35400b, 0L, j);
        while (j > 0) {
            d0 d0Var = eVar.f35399a;
            int i10 = d0Var.f35394c - d0Var.f35393b;
            if (j < i10) {
                d0 d0Var2 = this.f35399a;
                d0 d0Var3 = d0Var2 != null ? d0Var2.f35398g : null;
                if (d0Var3 != null && d0Var3.f35396e) {
                    if ((((long) d0Var3.f35394c) + j) - ((long) (d0Var3.f35395d ? 0 : d0Var3.f35393b)) <= 8192) {
                        d0Var.d(d0Var3, (int) j);
                        eVar.f35400b -= j;
                        this.f35400b += j;
                        return;
                    }
                }
                int i11 = (int) j;
                if (i11 <= 0 || i11 > i10) {
                    throw new IllegalArgumentException("byteCount out of range");
                }
                if (i11 >= 1024) {
                    d0VarB = d0Var.c();
                } else {
                    d0VarB = e0.b();
                    byte[] bArr = d0Var.f35392a;
                    byte[] bArr2 = d0VarB.f35392a;
                    int i12 = d0Var.f35393b;
                    a8.d.e(bArr, i12, bArr2, i12 + i11);
                }
                d0VarB.f35394c = d0VarB.f35393b + i11;
                d0Var.f35393b += i11;
                d0Var.f35398g.b(d0VarB);
                eVar.f35399a = d0VarB;
            }
            d0 d0Var4 = eVar.f35399a;
            long j10 = d0Var4.f35394c - d0Var4.f35393b;
            eVar.f35399a = d0Var4.a();
            d0 d0Var5 = this.f35399a;
            if (d0Var5 == null) {
                this.f35399a = d0Var4;
                d0Var4.f35398g = d0Var4;
                d0Var4.f35397f = d0Var4;
            } else {
                d0Var5.f35398g.b(d0Var4);
                d0 d0Var6 = d0Var4.f35398g;
                if (d0Var6 == d0Var4) {
                    throw new IllegalStateException("cannot compact");
                }
                if (d0Var6.f35396e) {
                    int i13 = d0Var4.f35394c - d0Var4.f35393b;
                    if (i13 <= (8192 - d0Var6.f35394c) + (d0Var6.f35395d ? 0 : d0Var6.f35393b)) {
                        d0Var4.d(d0Var6, i13);
                        d0Var4.a();
                        e0.a(d0Var4);
                    }
                }
            }
            eVar.f35400b -= j10;
            this.f35400b += j10;
            j -= j10;
        }
    }

    public final void write(byte[] bArr, int i10, int i11) {
        long j = i11;
        vd.b.b(bArr.length, i10, j);
        int i12 = i11 + i10;
        while (i10 < i12) {
            d0 d0VarP = p(1);
            int iMin = Math.min(i12 - i10, 8192 - d0VarP.f35394c);
            int i13 = i10 + iMin;
            a8.d.c(bArr, d0VarP.f35394c, i10, d0VarP.f35392a, i13);
            d0VarP.f35394c += iMin;
            i10 = i13;
        }
        this.f35400b += j;
    }

    @Override // vd.f
    public final /* bridge */ /* synthetic */ f writeByte(int i10) {
        r(i10);
        return this;
    }

    @Override // vd.f
    public final /* bridge */ /* synthetic */ f writeDecimalLong(long j) {
        s(j);
        return this;
    }

    @Override // vd.f
    public final /* bridge */ /* synthetic */ f writeHexadecimalUnsignedLong(long j) {
        u(j);
        return this;
    }

    @Override // vd.f
    public final /* bridge */ /* synthetic */ f writeInt(int i10) {
        v(i10);
        return this;
    }

    @Override // vd.f
    public final /* bridge */ /* synthetic */ f writeShort(int i10) {
        x(i10);
        return this;
    }

    @Override // vd.f
    public final /* bridge */ /* synthetic */ f writeUtf8(String str) {
        F(str);
        return this;
    }

    public final void x(int i10) {
        d0 d0VarP = p(2);
        byte[] bArr = d0VarP.f35392a;
        int i11 = d0VarP.f35394c;
        bArr[i11] = (byte) ((i10 >>> 8) & SnappyFramed.STREAM_IDENTIFIER_FLAG);
        bArr[i11 + 1] = (byte) (i10 & SnappyFramed.STREAM_IDENTIFIER_FLAG);
        d0VarP.f35394c = i11 + 2;
        this.f35400b += 2;
    }

    @Override // vd.g
    public final int z(x xVar) throws EOFException {
        int iC = wd.a.c(this, xVar, false);
        if (iC == -1) {
            return -1;
        }
        skip(xVar.f35455a[iC].p());
        return iC;
    }
}
