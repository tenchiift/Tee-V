package l5;

import d7.j0;
import java.io.EOFException;
import java.io.IOException;
import java.io.InterruptedIOException;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class e implements i {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final c7.g f27328b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final long f27329c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public long f27330d;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f27332f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f27333g;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public byte[] f27331e = new byte[65536];

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final byte[] f27327a = new byte[4096];

    public e(c7.g gVar, long j, long j10) {
        this.f27328b = gVar;
        this.f27330d = j;
        this.f27329c = j10;
    }

    @Override // l5.i
    public final boolean b(byte[] bArr, int i10, int i11, boolean z10) throws IOException {
        if (!o(i11, z10)) {
            return false;
        }
        System.arraycopy(this.f27331e, this.f27332f - i11, bArr, i10, i11);
        return true;
    }

    @Override // l5.i
    public final void d() {
        this.f27332f = 0;
    }

    @Override // l5.i
    public final boolean e(byte[] bArr, int i10, int i11, boolean z10) throws IOException {
        int iMin;
        int i12 = this.f27333g;
        if (i12 == 0) {
            iMin = 0;
        } else {
            iMin = Math.min(i12, i11);
            System.arraycopy(this.f27331e, 0, bArr, i10, iMin);
            r(iMin);
        }
        int iQ = iMin;
        while (iQ < i11 && iQ != -1) {
            iQ = q(bArr, i10, i11, iQ, z10);
        }
        if (iQ != -1) {
            this.f27330d += (long) iQ;
        }
        return iQ != -1;
    }

    @Override // l5.i
    public final void f(int i10, byte[] bArr, int i11) throws IOException {
        b(bArr, i10, i11, false);
    }

    public final void g(int i10) {
        int i11 = this.f27332f + i10;
        byte[] bArr = this.f27331e;
        if (i11 > bArr.length) {
            this.f27331e = Arrays.copyOf(this.f27331e, j0.k(bArr.length * 2, 65536 + i11, i11 + 524288));
        }
    }

    @Override // l5.i
    public final long getLength() {
        return this.f27329c;
    }

    @Override // l5.i
    public final long getPosition() {
        return this.f27330d;
    }

    @Override // l5.i
    public final long i() {
        return this.f27330d + ((long) this.f27332f);
    }

    @Override // l5.i
    public final void k(int i10) throws IOException {
        o(i10, false);
    }

    @Override // l5.i
    public final int l(int i10, byte[] bArr, int i11) throws IOException {
        e eVar;
        int iMin;
        g(i11);
        int i12 = this.f27333g;
        int i13 = this.f27332f;
        int i14 = i12 - i13;
        if (i14 == 0) {
            eVar = this;
            iMin = eVar.q(this.f27331e, i13, i11, 0, true);
            if (iMin == -1) {
                return -1;
            }
            eVar.f27333g += iMin;
        } else {
            eVar = this;
            iMin = Math.min(i11, i14);
        }
        System.arraycopy(eVar.f27331e, eVar.f27332f, bArr, i10, iMin);
        eVar.f27332f += iMin;
        return iMin;
    }

    @Override // l5.i
    public final void n(int i10) throws IOException {
        int iMin = Math.min(this.f27333g, i10);
        r(iMin);
        int iQ = iMin;
        while (iQ < i10 && iQ != -1) {
            byte[] bArr = this.f27327a;
            iQ = q(bArr, -iQ, Math.min(i10, bArr.length + iQ), iQ, false);
        }
        if (iQ != -1) {
            this.f27330d += (long) iQ;
        }
    }

    @Override // l5.i
    public final boolean o(int i10, boolean z10) throws IOException {
        g(i10);
        int iQ = this.f27333g - this.f27332f;
        while (iQ < i10) {
            int i11 = i10;
            boolean z11 = z10;
            iQ = q(this.f27331e, this.f27332f, i11, iQ, z11);
            if (iQ == -1) {
                return false;
            }
            this.f27333g = this.f27332f + iQ;
            i10 = i11;
            z10 = z11;
        }
        this.f27332f += i10;
        return true;
    }

    @Override // l5.i
    public final int p() throws IOException {
        e eVar;
        int iMin = Math.min(this.f27333g, 1);
        r(iMin);
        if (iMin == 0) {
            byte[] bArr = this.f27327a;
            eVar = this;
            iMin = eVar.q(bArr, 0, Math.min(1, bArr.length), 0, true);
        } else {
            eVar = this;
        }
        if (iMin != -1) {
            eVar.f27330d += (long) iMin;
        }
        return iMin;
    }

    public final int q(byte[] bArr, int i10, int i11, int i12, boolean z10) throws IOException {
        if (Thread.interrupted()) {
            throw new InterruptedIOException();
        }
        int i13 = this.f27328b.read(bArr, i10 + i12, i11 - i12);
        if (i13 != -1) {
            return i12 + i13;
        }
        if (i12 == 0 && z10) {
            return -1;
        }
        throw new EOFException();
    }

    public final void r(int i10) {
        int i11 = this.f27333g - i10;
        this.f27333g = i11;
        this.f27332f = 0;
        byte[] bArr = this.f27331e;
        byte[] bArr2 = i11 < bArr.length - 524288 ? new byte[65536 + i11] : bArr;
        System.arraycopy(bArr, i10, bArr2, 0, i11);
        this.f27331e = bArr2;
    }

    @Override // c7.g
    public final int read(byte[] bArr, int i10, int i11) throws IOException {
        e eVar;
        int i12 = this.f27333g;
        int iQ = 0;
        if (i12 != 0) {
            int iMin = Math.min(i12, i11);
            System.arraycopy(this.f27331e, 0, bArr, i10, iMin);
            r(iMin);
            iQ = iMin;
        }
        if (iQ == 0) {
            eVar = this;
            iQ = eVar.q(bArr, i10, i11, 0, true);
        } else {
            eVar = this;
        }
        if (iQ != -1) {
            eVar.f27330d += (long) iQ;
        }
        return iQ;
    }

    @Override // l5.i
    public final void readFully(byte[] bArr, int i10, int i11) throws IOException {
        e(bArr, i10, i11, false);
    }
}
