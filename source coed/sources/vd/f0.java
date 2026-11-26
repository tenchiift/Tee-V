package vd;

import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.Arrays;

/* JADX INFO: loaded from: classes3.dex */
public final class f0 extends h {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final transient byte[][] f35412e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final transient int[] f35413f;

    public f0(byte[][] bArr, int[] iArr) {
        super(h.f35414d.f35415a);
        this.f35412e = bArr;
        this.f35413f = iArr;
    }

    @Override // vd.h
    public final h C() {
        return H().C();
    }

    @Override // vd.h
    public final void F(int i10, e eVar) {
        int iF = h3.k.f(this, 0);
        int i11 = 0;
        while (i11 < i10) {
            int[] iArr = this.f35413f;
            int i12 = iF == 0 ? 0 : iArr[iF - 1];
            int i13 = iArr[iF] - i12;
            byte[][] bArr = this.f35412e;
            int i14 = iArr[bArr.length + iF];
            int iMin = Math.min(i10, i13 + i12) - i11;
            int i15 = (i11 - i12) + i14;
            d0 d0Var = new d0(bArr[iF], i15, i15 + iMin, true, false);
            d0 d0Var2 = eVar.f35399a;
            if (d0Var2 == null) {
                d0Var.f35398g = d0Var;
                d0Var.f35397f = d0Var;
                eVar.f35399a = d0Var;
            } else {
                d0Var2.f35398g.b(d0Var);
            }
            i11 += iMin;
            iF++;
        }
        eVar.f35400b += (long) i10;
    }

    public final byte[] G() {
        byte[] bArr = new byte[p()];
        byte[][] bArr2 = this.f35412e;
        int length = bArr2.length;
        int i10 = 0;
        int i11 = 0;
        int i12 = 0;
        while (i10 < length) {
            int[] iArr = this.f35413f;
            int i13 = iArr[length + i10];
            int i14 = iArr[i10];
            int i15 = i14 - i11;
            a8.d.c(bArr2[i10], i12, i13, bArr, i13 + i15);
            i12 += i15;
            i10++;
            i11 = i14;
        }
        return bArr;
    }

    public final h H() {
        return new h(G());
    }

    @Override // vd.h
    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj instanceof h) {
            h hVar = (h) obj;
            if (hVar.p() == p() && x(0, hVar, p())) {
                return true;
            }
        }
        return false;
    }

    @Override // vd.h
    public final int hashCode() {
        int i10 = this.f35416b;
        if (i10 != 0) {
            return i10;
        }
        byte[][] bArr = this.f35412e;
        int length = bArr.length;
        int i11 = 0;
        int i12 = 0;
        int i13 = 1;
        while (i11 < length) {
            int[] iArr = this.f35413f;
            int i14 = iArr[length + i11];
            int i15 = iArr[i11];
            byte[] bArr2 = bArr[i11];
            int i16 = (i15 - i12) + i14;
            while (i14 < i16) {
                i13 = (i13 * 31) + bArr2[i14];
                i14++;
            }
            i11++;
            i12 = i15;
        }
        this.f35416b = i13;
        return i13;
    }

    @Override // vd.h
    public final String k() {
        return H().k();
    }

    @Override // vd.h
    public final h m(String str) throws NoSuchAlgorithmException {
        MessageDigest messageDigest = MessageDigest.getInstance(str);
        byte[][] bArr = this.f35412e;
        int length = bArr.length;
        int i10 = 0;
        int i11 = 0;
        while (i10 < length) {
            int[] iArr = this.f35413f;
            int i12 = iArr[length + i10];
            int i13 = iArr[i10];
            messageDigest.update(bArr[i10], i12, i13 - i11);
            i10++;
            i11 = i13;
        }
        return new h(messageDigest.digest());
    }

    @Override // vd.h
    public final int p() {
        return this.f35413f[this.f35412e.length - 1];
    }

    @Override // vd.h
    public final String q() {
        return H().q();
    }

    @Override // vd.h
    public final int r(byte[] bArr, int i10) {
        return H().r(bArr, i10);
    }

    @Override // vd.h
    public final String toString() {
        return H().toString();
    }

    @Override // vd.h
    public final byte[] u() {
        return G();
    }

    @Override // vd.h
    public final byte v(int i10) {
        byte[][] bArr = this.f35412e;
        int length = bArr.length - 1;
        int[] iArr = this.f35413f;
        b.b(iArr[length], i10, 1L);
        int iF = h3.k.f(this, i10);
        return bArr[iF][(i10 - (iF == 0 ? 0 : iArr[iF - 1])) + iArr[bArr.length + iF]];
    }

    @Override // vd.h
    public final int w(byte[] bArr, int i10) {
        return H().w(bArr, i10);
    }

    @Override // vd.h
    public final boolean x(int i10, h hVar, int i11) {
        if (i10 >= 0 && i10 <= p() - i11) {
            int i12 = i11 + i10;
            int iF = h3.k.f(this, i10);
            int i13 = 0;
            while (i10 < i12) {
                int[] iArr = this.f35413f;
                int i14 = iF == 0 ? 0 : iArr[iF - 1];
                int i15 = iArr[iF] - i14;
                byte[][] bArr = this.f35412e;
                int i16 = iArr[bArr.length + iF];
                int iMin = Math.min(i12, i15 + i14) - i10;
                if (hVar.y(i13, bArr[iF], (i10 - i14) + i16, iMin)) {
                    i13 += iMin;
                    i10 += iMin;
                    iF++;
                }
            }
            return true;
        }
        return false;
    }

    @Override // vd.h
    public final boolean y(int i10, byte[] bArr, int i11, int i12) {
        if (i10 < 0 || i10 > p() - i12 || i11 < 0 || i11 > bArr.length - i12) {
            return false;
        }
        int i13 = i12 + i10;
        int iF = h3.k.f(this, i10);
        while (i10 < i13) {
            int[] iArr = this.f35413f;
            int i14 = iF == 0 ? 0 : iArr[iF - 1];
            int i15 = iArr[iF] - i14;
            byte[][] bArr2 = this.f35412e;
            int i16 = iArr[bArr2.length + iF];
            int iMin = Math.min(i13, i15 + i14) - i10;
            if (!b.a(bArr2[iF], (i10 - i14) + i16, bArr, i11, iMin)) {
                return false;
            }
            i11 += iMin;
            i10 += iMin;
            iF++;
        }
        return true;
    }

    @Override // vd.h
    public final h z(int i10, int i11) {
        if (i11 == b.f35380b) {
            i11 = p();
        }
        if (i10 < 0) {
            throw new IllegalArgumentException(androidx.appcompat.widget.q.d(i10, "beginIndex=", " < 0").toString());
        }
        if (i11 > p()) {
            StringBuilder sbB = androidx.appcompat.widget.p.b(i11, "endIndex=", " > length(");
            sbB.append(p());
            sbB.append(')');
            throw new IllegalArgumentException(sbB.toString().toString());
        }
        int i12 = i11 - i10;
        if (i12 < 0) {
            throw new IllegalArgumentException(androidx.appcompat.widget.p.a(i11, "endIndex=", i10, " < beginIndex=").toString());
        }
        if (i10 == 0 && i11 == p()) {
            return this;
        }
        if (i10 == i11) {
            return h.f35414d;
        }
        int iF = h3.k.f(this, i10);
        int iF2 = h3.k.f(this, i11 - 1);
        int i13 = iF2 + 1;
        byte[][] bArr = this.f35412e;
        a8.d.h(i13, bArr.length);
        byte[][] bArr2 = (byte[][]) Arrays.copyOfRange(bArr, iF, i13);
        int[] iArr = new int[bArr2.length * 2];
        int[] iArr2 = this.f35413f;
        if (iF <= iF2) {
            int i14 = iF;
            int i15 = 0;
            while (true) {
                iArr[i15] = Math.min(iArr2[i14] - i10, i12);
                int i16 = i15 + 1;
                iArr[i15 + bArr2.length] = iArr2[bArr.length + i14];
                if (i14 == iF2) {
                    break;
                }
                i14++;
                i15 = i16;
            }
        }
        int i17 = iF != 0 ? iArr2[iF - 1] : 0;
        int length = bArr2.length;
        iArr[length] = (i10 - i17) + iArr[length];
        return new f0(bArr2, iArr);
    }
}
