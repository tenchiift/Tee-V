package i4;

import java.io.EOFException;
import java.io.IOException;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final byte[] f24212g = new byte[4096];

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final a5.e f24213a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f24214b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public long f24215c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public byte[] f24216d = new byte[8192];

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f24217e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f24218f;

    public b(a5.e eVar, long j, long j10) {
        this.f24213a = eVar;
        this.f24215c = j;
        this.f24214b = j10;
    }

    public final boolean a(int i10, boolean z10) throws InterruptedException, IOException {
        int i11 = this.f24217e + i10;
        byte[] bArr = this.f24216d;
        if (i11 > bArr.length) {
            this.f24216d = Arrays.copyOf(bArr, Math.max(bArr.length * 2, i11));
        }
        int iMin = Math.min(this.f24218f - this.f24217e, i10);
        while (iMin < i10) {
            int i12 = i10;
            boolean z11 = z10;
            iMin = d(this.f24216d, this.f24217e, i12, iMin, z11);
            if (iMin == -1) {
                return false;
            }
            i10 = i12;
            z10 = z11;
        }
        int i13 = this.f24217e + i10;
        this.f24217e = i13;
        this.f24218f = Math.max(this.f24218f, i13);
        return true;
    }

    public final boolean b(byte[] bArr, int i10, int i11, boolean z10) throws InterruptedException, IOException {
        if (!a(i11, z10)) {
            return false;
        }
        System.arraycopy(this.f24216d, this.f24217e - i11, bArr, i10, i11);
        return true;
    }

    public final int c(byte[] bArr, int i10, int i11) throws InterruptedException, IOException {
        b bVar;
        int i12 = this.f24218f;
        int iD = 0;
        if (i12 != 0) {
            int iMin = Math.min(i12, i11);
            System.arraycopy(this.f24216d, 0, bArr, i10, iMin);
            int i13 = this.f24218f - iMin;
            this.f24218f = i13;
            this.f24217e = 0;
            byte[] bArr2 = this.f24216d;
            System.arraycopy(bArr2, iMin, bArr2, 0, i13);
            iD = iMin;
        }
        if (iD == 0) {
            bVar = this;
            iD = bVar.d(bArr, i10, i11, 0, true);
        } else {
            bVar = this;
        }
        if (iD != -1) {
            bVar.f24215c += (long) iD;
        }
        return iD;
    }

    public final int d(byte[] bArr, int i10, int i11, int i12, boolean z10) throws InterruptedException, IOException {
        if (Thread.interrupted()) {
            throw new InterruptedException();
        }
        int i13 = this.f24213a.read(bArr, i10 + i12, i11 - i12);
        if (i13 != -1) {
            return i12 + i13;
        }
        if (i12 == 0 && z10) {
            return -1;
        }
        throw new EOFException();
    }

    public final boolean e(byte[] bArr, int i10, int i11, boolean z10) throws InterruptedException, IOException {
        int iMin;
        int i12 = this.f24218f;
        if (i12 == 0) {
            iMin = 0;
        } else {
            iMin = Math.min(i12, i11);
            System.arraycopy(this.f24216d, 0, bArr, i10, iMin);
            int i13 = this.f24218f - iMin;
            this.f24218f = i13;
            this.f24217e = 0;
            byte[] bArr2 = this.f24216d;
            System.arraycopy(bArr2, iMin, bArr2, 0, i13);
        }
        int iD = iMin;
        while (iD < i11 && iD != -1) {
            iD = d(bArr, i10, i11, iD, z10);
        }
        if (iD != -1) {
            this.f24215c += (long) iD;
        }
        return iD != -1;
    }

    public final void f(int i10) throws InterruptedException, IOException {
        int iMin = Math.min(this.f24218f, i10);
        int i11 = this.f24218f - iMin;
        this.f24218f = i11;
        this.f24217e = 0;
        byte[] bArr = this.f24216d;
        System.arraycopy(bArr, iMin, bArr, 0, i11);
        int iD = iMin;
        while (iD < i10 && iD != -1) {
            iD = d(f24212g, -iD, Math.min(i10, iD + 4096), iD, false);
        }
        if (iD != -1) {
            this.f24215c += (long) iD;
        }
    }
}
