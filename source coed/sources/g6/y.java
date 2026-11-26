package g6;

import android.media.MediaCodec;
import d7.j0;
import java.nio.ByteBuffer;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class y {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final c7.m f23334a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f23335b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final d7.x f23336c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public a f23337d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public a f23338e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public a f23339f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public long f23340g;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final long f23341a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final long f23342b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public boolean f23343c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public c7.a f23344d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public a f23345e;

        public a(int i10, long j) {
            this.f23341a = j;
            this.f23342b = j + ((long) i10);
        }
    }

    public y(c7.m mVar) {
        this.f23334a = mVar;
        int i10 = mVar.f5431b;
        this.f23335b = i10;
        this.f23336c = new d7.x(32);
        a aVar = new a(i10, 0L);
        this.f23337d = aVar;
        this.f23338e = aVar;
        this.f23339f = aVar;
    }

    public static a d(a aVar, long j, ByteBuffer byteBuffer, int i10) {
        while (j >= aVar.f23342b) {
            aVar = aVar.f23345e;
        }
        while (i10 > 0) {
            int iMin = Math.min(i10, (int) (aVar.f23342b - j));
            c7.a aVar2 = aVar.f23344d;
            byteBuffer.put(aVar2.f5361a, ((int) (j - aVar.f23341a)) + aVar2.f5362b, iMin);
            i10 -= iMin;
            j += (long) iMin;
            if (j == aVar.f23342b) {
                aVar = aVar.f23345e;
            }
        }
        return aVar;
    }

    public static a e(a aVar, long j, byte[] bArr, int i10) {
        while (j >= aVar.f23342b) {
            aVar = aVar.f23345e;
        }
        int i11 = i10;
        while (i11 > 0) {
            int iMin = Math.min(i11, (int) (aVar.f23342b - j));
            c7.a aVar2 = aVar.f23344d;
            System.arraycopy(aVar2.f5361a, ((int) (j - aVar.f23341a)) + aVar2.f5362b, bArr, i10 - i11, iMin);
            i11 -= iMin;
            j += (long) iMin;
            if (j == aVar.f23342b) {
                aVar = aVar.f23345e;
            }
        }
        return aVar;
    }

    public static a f(a aVar, f5.g gVar, z.a aVar2, d7.x xVar) {
        if (gVar.g(1073741824)) {
            long j = aVar2.f23371b;
            int iV = 1;
            xVar.x(1);
            a aVarE = e(aVar, j, xVar.f21581a, 1);
            long j10 = j + 1;
            byte b10 = xVar.f21581a[0];
            boolean z10 = (b10 & 128) != 0;
            int i10 = b10 & 127;
            f5.c cVar = gVar.f22712b;
            byte[] bArr = cVar.f22700a;
            if (bArr == null) {
                cVar.f22700a = new byte[16];
            } else {
                Arrays.fill(bArr, (byte) 0);
            }
            aVar = e(aVarE, j10, cVar.f22700a, i10);
            long j11 = j10 + ((long) i10);
            if (z10) {
                xVar.x(2);
                aVar = e(aVar, j11, xVar.f21581a, 2);
                j11 += 2;
                iV = xVar.v();
            }
            int[] iArr = cVar.f22702c;
            if (iArr == null || iArr.length < iV) {
                iArr = new int[iV];
            }
            int[] iArr2 = cVar.f22703d;
            if (iArr2 == null || iArr2.length < iV) {
                iArr2 = new int[iV];
            }
            if (z10) {
                int i11 = iV * 6;
                xVar.x(i11);
                aVar = e(aVar, j11, xVar.f21581a, i11);
                j11 += (long) i11;
                xVar.A(0);
                for (int i12 = 0; i12 < iV; i12++) {
                    iArr[i12] = xVar.v();
                    iArr2[i12] = xVar.t();
                }
            } else {
                iArr[0] = 0;
                iArr2[0] = aVar2.f23370a - ((int) (j11 - aVar2.f23371b));
            }
            l5.w.a aVar3 = aVar2.f23372c;
            int i13 = j0.f21513a;
            byte[] bArr2 = aVar3.f27372b;
            byte[] bArr3 = cVar.f22700a;
            int i14 = aVar3.f27371a;
            int i15 = aVar3.f27373c;
            int i16 = aVar3.f27374d;
            cVar.f22704e = iV;
            cVar.f22702c = iArr;
            cVar.f22703d = iArr2;
            cVar.f22701b = bArr2;
            cVar.f22700a = bArr3;
            cVar.f22705f = i15;
            cVar.f22706g = i16;
            MediaCodec.CryptoInfo cryptoInfo = cVar.f22707h;
            cryptoInfo.numSubSamples = iV;
            cryptoInfo.numBytesOfClearData = iArr;
            cryptoInfo.numBytesOfEncryptedData = iArr2;
            cryptoInfo.key = bArr2;
            cryptoInfo.iv = bArr3;
            cryptoInfo.mode = i14;
            if (j0.f21513a >= 24) {
                f5.c.a aVar4 = cVar.f22708i;
                aVar4.getClass();
                f5.c.a.a(aVar4, i15, i16);
            }
            long j12 = aVar2.f23371b;
            int i17 = (int) (j11 - j12);
            aVar2.f23371b = j12 + ((long) i17);
            aVar2.f23370a -= i17;
        }
        if (!gVar.g(268435456)) {
            gVar.i(aVar2.f23370a);
            return d(aVar, aVar2.f23371b, gVar.f22713c, aVar2.f23370a);
        }
        xVar.x(4);
        a aVarE2 = e(aVar, aVar2.f23371b, xVar.f21581a, 4);
        int iT = xVar.t();
        aVar2.f23371b += 4;
        aVar2.f23370a -= 4;
        gVar.i(iT);
        a aVarD = d(aVarE2, aVar2.f23371b, gVar.f22713c, iT);
        aVar2.f23371b += (long) iT;
        int i18 = aVar2.f23370a - iT;
        aVar2.f23370a = i18;
        ByteBuffer byteBuffer = gVar.f22716f;
        if (byteBuffer == null || byteBuffer.capacity() < i18) {
            gVar.f22716f = ByteBuffer.allocate(i18);
        } else {
            gVar.f22716f.clear();
        }
        return d(aVarD, aVar2.f23371b, gVar.f22716f, aVar2.f23370a);
    }

    public final void a(a aVar) {
        if (aVar.f23343c) {
            a aVar2 = this.f23339f;
            int i10 = (((int) (aVar2.f23341a - aVar.f23341a)) / this.f23335b) + (aVar2.f23343c ? 1 : 0);
            c7.a[] aVarArr = new c7.a[i10];
            int i11 = 0;
            while (i11 < i10) {
                aVarArr[i11] = aVar.f23344d;
                aVar.f23344d = null;
                a aVar3 = aVar.f23345e;
                aVar.f23345e = null;
                i11++;
                aVar = aVar3;
            }
            this.f23334a.a(aVarArr);
        }
    }

    public final void b(long j) {
        a aVar;
        if (j == -1) {
            return;
        }
        while (true) {
            aVar = this.f23337d;
            if (j < aVar.f23342b) {
                break;
            }
            c7.m mVar = this.f23334a;
            c7.a aVar2 = aVar.f23344d;
            synchronized (mVar) {
                c7.a[] aVarArr = mVar.f5433d;
                aVarArr[0] = aVar2;
                mVar.a(aVarArr);
            }
            a aVar3 = this.f23337d;
            aVar3.f23344d = null;
            a aVar4 = aVar3.f23345e;
            aVar3.f23345e = null;
            this.f23337d = aVar4;
        }
        if (this.f23338e.f23341a < aVar.f23341a) {
            this.f23338e = aVar;
        }
    }

    public final int c(int i10) {
        c7.a aVar;
        a aVar2 = this.f23339f;
        if (!aVar2.f23343c) {
            c7.m mVar = this.f23334a;
            synchronized (mVar) {
                try {
                    mVar.f5435f++;
                    int i11 = mVar.f5436g;
                    if (i11 > 0) {
                        c7.a[] aVarArr = mVar.f5437h;
                        int i12 = i11 - 1;
                        mVar.f5436g = i12;
                        aVar = aVarArr[i12];
                        aVar.getClass();
                        mVar.f5437h[mVar.f5436g] = null;
                    } else {
                        aVar = new c7.a(new byte[mVar.f5431b], 0);
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
            a aVar3 = new a(this.f23335b, this.f23339f.f23342b);
            aVar2.f23344d = aVar;
            aVar2.f23345e = aVar3;
            aVar2.f23343c = true;
        }
        return Math.min(i10, (int) (this.f23339f.f23342b - this.f23340g));
    }
}
