package i4;

import b5.r;
import c4.c0;
import com.google.android.exoplayer.MediaFormat;
import java.io.EOFException;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.util.Arrays;
import java.util.concurrent.LinkedBlockingDeque;

/* JADX INFO: loaded from: classes.dex */
public class c implements m {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final k f24219a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final c0 f24220b = new c0(0);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f24221c = true;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public long f24222d = Long.MIN_VALUE;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public long f24223e = Long.MIN_VALUE;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public volatile long f24224f = Long.MIN_VALUE;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public volatile MediaFormat f24225g;

    public c(a5.h hVar) {
        this.f24219a = new k(hVar);
    }

    public final boolean a() {
        k kVar = this.f24219a;
        c0 c0Var = this.f24220b;
        boolean zB = kVar.b(c0Var);
        if (this.f24221c) {
            while (zB && (c0Var.f4752d & 1) == 0) {
                kVar.a(kVar.f24268c.a());
                zB = kVar.b(c0Var);
            }
        }
        if (!zB) {
            return false;
        }
        long j = this.f24223e;
        return j == Long.MIN_VALUE || c0Var.f4753e < j;
    }

    public final void b() {
        k kVar = this.f24219a;
        k.a aVar = kVar.f24268c;
        aVar.f24282h = 0;
        aVar.f24283i = 0;
        aVar.j = 0;
        aVar.f24281g = 0;
        a5.h hVar = kVar.f24266a;
        LinkedBlockingDeque<a5.a> linkedBlockingDeque = kVar.f24269d;
        a5.a[] aVarArr = (a5.a[]) linkedBlockingDeque.toArray(new a5.a[linkedBlockingDeque.size()]);
        synchronized (hVar) {
            try {
                int i10 = hVar.f355c;
                int length = aVarArr.length + i10;
                a5.a[] aVarArr2 = (a5.a[]) hVar.f356d;
                if (length >= aVarArr2.length) {
                    hVar.f356d = (a5.a[]) Arrays.copyOf(aVarArr2, Math.max(aVarArr2.length * 2, i10 + aVarArr.length));
                }
                for (a5.a aVar2 : aVarArr) {
                    byte[] bArr = aVar2.f327a;
                    a1.h.d(bArr == null || bArr.length == hVar.f353a);
                    a5.a[] aVarArr3 = (a5.a[]) hVar.f356d;
                    int i11 = hVar.f355c;
                    hVar.f355c = i11 + 1;
                    aVarArr3[i11] = aVar2;
                }
                hVar.f354b -= aVarArr.length;
                hVar.notifyAll();
            } catch (Throwable th2) {
                throw th2;
            }
        }
        linkedBlockingDeque.clear();
        kVar.f24272g = 0L;
        kVar.f24273h = 0L;
        kVar.f24274i = null;
        kVar.j = kVar.f24267b;
        this.f24221c = true;
        this.f24222d = Long.MIN_VALUE;
        this.f24223e = Long.MIN_VALUE;
        this.f24224f = Long.MIN_VALUE;
    }

    public final boolean c(c0 c0Var) {
        int iS;
        if (!a()) {
            return false;
        }
        k kVar = this.f24219a;
        k.a aVar = kVar.f24268c;
        k.b bVar = kVar.f24270e;
        if (aVar.b(c0Var, bVar)) {
            if ((c0Var.f4752d & 2) != 0) {
                long j = bVar.f24284a;
                b5.m mVar = kVar.f24271f;
                kVar.d(j, mVar.f4523a, 1);
                long j10 = j + 1;
                byte b10 = mVar.f4523a[0];
                boolean z10 = (b10 & 128) != 0;
                int i10 = b10 & 127;
                c4.d dVar = c0Var.f4749a;
                if (dVar.f4755a == null) {
                    dVar.f4755a = new byte[16];
                }
                kVar.d(j10, dVar.f4755a, i10);
                long j11 = j10 + ((long) i10);
                if (z10) {
                    kVar.d(j11, mVar.f4523a, 2);
                    j11 += 2;
                    mVar.w(0);
                    iS = mVar.s();
                } else {
                    iS = 1;
                }
                int[] iArr = dVar.f4756b;
                if (iArr == null || iArr.length < iS) {
                    iArr = new int[iS];
                }
                int[] iArr2 = dVar.f4757c;
                if (iArr2 == null || iArr2.length < iS) {
                    iArr2 = new int[iS];
                }
                if (z10) {
                    int i11 = iS * 6;
                    if (mVar.f4525c < i11) {
                        mVar.u(i11, new byte[i11]);
                    }
                    kVar.d(j11, mVar.f4523a, i11);
                    j11 += (long) i11;
                    mVar.w(0);
                    for (int i12 = 0; i12 < iS; i12++) {
                        iArr[i12] = mVar.s();
                        iArr2[i12] = mVar.q();
                    }
                } else {
                    iArr[0] = 0;
                    iArr2[0] = c0Var.f4751c - ((int) (j11 - bVar.f24284a));
                }
                byte[] bArr = bVar.f24285b;
                byte[] bArr2 = dVar.f4755a;
                dVar.f4756b = iArr;
                dVar.f4757c = iArr2;
                dVar.f4755a = bArr2;
                if (r.f4539a >= 16) {
                    dVar.f4758d.set(iS, iArr, iArr2, bArr, bArr2, 1);
                }
                long j12 = bVar.f24284a;
                int i13 = (int) (j11 - j12);
                bVar.f24284a = j12 + ((long) i13);
                c0Var.f4751c -= i13;
            }
            int i14 = c0Var.f4751c;
            ByteBuffer byteBuffer = c0Var.f4750b;
            if (byteBuffer == null) {
                c0Var.f4750b = c0Var.b(i14);
            } else {
                int iCapacity = byteBuffer.capacity();
                int iPosition = c0Var.f4750b.position();
                int i15 = i14 + iPosition;
                if (iCapacity < i15) {
                    ByteBuffer byteBufferB = c0Var.b(i15);
                    if (iPosition > 0) {
                        c0Var.f4750b.position(0);
                        c0Var.f4750b.limit(iPosition);
                        byteBufferB.put(c0Var.f4750b);
                    }
                    c0Var.f4750b = byteBufferB;
                }
            }
            long j13 = bVar.f24284a;
            ByteBuffer byteBuffer2 = c0Var.f4750b;
            int i16 = c0Var.f4751c;
            while (i16 > 0) {
                kVar.a(j13);
                int i17 = (int) (j13 - kVar.f24272g);
                int iMin = Math.min(i16, kVar.f24267b - i17);
                a5.a aVarPeek = kVar.f24269d.peek();
                byteBuffer2.put(aVarPeek.f327a, aVarPeek.f328b + i17, iMin);
                j13 += (long) iMin;
                i16 -= iMin;
            }
            kVar.a(aVar.a());
        }
        this.f24221c = false;
        this.f24222d = c0Var.f4753e;
        return true;
    }

    public final boolean e(long j) {
        long j10;
        k kVar = this.f24219a;
        k.a aVar = kVar.f24268c;
        synchronized (aVar) {
            try {
                if (aVar.f24281g != 0) {
                    long[] jArr = aVar.f24279e;
                    int i10 = aVar.f24283i;
                    if (j < jArr[i10]) {
                        j10 = -1;
                    } else {
                        int i11 = aVar.j;
                        if (i11 == 0) {
                            i11 = aVar.f24275a;
                        }
                        if (j <= jArr[i11 - 1]) {
                            int i12 = -1;
                            int i13 = 0;
                            while (i10 != aVar.j && aVar.f24279e[i10] <= j) {
                                if ((aVar.f24278d[i10] & 1) != 0) {
                                    i12 = i13;
                                }
                                i10 = (i10 + 1) % aVar.f24275a;
                                i13++;
                            }
                            if (i12 != -1) {
                                aVar.f24281g -= i12;
                                int i14 = (aVar.f24283i + i12) % aVar.f24275a;
                                aVar.f24283i = i14;
                                aVar.f24282h += i12;
                                j10 = aVar.f24276b[i14];
                            }
                        }
                        j10 = -1;
                    }
                } else {
                    j10 = -1;
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        if (j10 == -1) {
            return false;
        }
        kVar.a(j10);
        return true;
    }

    @Override // i4.m
    public void g(long j, int i10, int i11, int i12, byte[] bArr) {
        this.f24224f = Math.max(this.f24224f, j);
        k kVar = this.f24219a;
        long j10 = (kVar.f24273h - ((long) i11)) - ((long) i12);
        k.a aVar = kVar.f24268c;
        synchronized (aVar) {
            try {
                long[] jArr = aVar.f24279e;
                int i13 = aVar.j;
                jArr[i13] = j;
                long[] jArr2 = aVar.f24276b;
                jArr2[i13] = j10;
                aVar.f24277c[i13] = i11;
                aVar.f24278d[i13] = i10;
                aVar.f24280f[i13] = bArr;
                int i14 = aVar.f24281g + 1;
                aVar.f24281g = i14;
                int i15 = aVar.f24275a;
                if (i14 == i15) {
                    int i16 = i15 + 1000;
                    long[] jArr3 = new long[i16];
                    long[] jArr4 = new long[i16];
                    int[] iArr = new int[i16];
                    int[] iArr2 = new int[i16];
                    byte[][] bArr2 = new byte[i16][];
                    int i17 = aVar.f24283i;
                    int i18 = i15 - i17;
                    System.arraycopy(jArr2, i17, jArr3, 0, i18);
                    System.arraycopy(aVar.f24279e, aVar.f24283i, jArr4, 0, i18);
                    System.arraycopy(aVar.f24278d, aVar.f24283i, iArr, 0, i18);
                    System.arraycopy(aVar.f24277c, aVar.f24283i, iArr2, 0, i18);
                    System.arraycopy(aVar.f24280f, aVar.f24283i, bArr2, 0, i18);
                    int i19 = aVar.f24283i;
                    System.arraycopy(aVar.f24276b, 0, jArr3, i18, i19);
                    System.arraycopy(aVar.f24279e, 0, jArr4, i18, i19);
                    System.arraycopy(aVar.f24278d, 0, iArr, i18, i19);
                    System.arraycopy(aVar.f24277c, 0, iArr2, i18, i19);
                    System.arraycopy(aVar.f24280f, 0, bArr2, i18, i19);
                    aVar.f24276b = jArr3;
                    aVar.f24279e = jArr4;
                    aVar.f24278d = iArr;
                    aVar.f24277c = iArr2;
                    aVar.f24280f = bArr2;
                    aVar.f24283i = 0;
                    int i20 = aVar.f24275a;
                    aVar.j = i20;
                    aVar.f24281g = i20;
                    aVar.f24275a = i16;
                } else {
                    int i21 = i13 + 1;
                    aVar.j = i21;
                    if (i21 == i15) {
                        aVar.j = 0;
                    }
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // i4.m
    public final void h(MediaFormat mediaFormat) {
        this.f24225g = mediaFormat;
    }

    @Override // i4.m
    public final void i(int i10, b5.m mVar) {
        while (true) {
            k kVar = this.f24219a;
            if (i10 <= 0) {
                kVar.getClass();
                return;
            }
            int iC = kVar.c(i10);
            a5.a aVar = kVar.f24274i;
            mVar.c(aVar.f328b + kVar.j, aVar.f327a, iC);
            kVar.j += iC;
            kVar.f24273h += (long) iC;
            i10 -= iC;
        }
    }

    @Override // i4.m
    public final int j(b bVar, int i10, boolean z10) throws InterruptedException, IOException {
        k kVar = this.f24219a;
        int iC = kVar.c(i10);
        a5.a aVar = kVar.f24274i;
        int iC2 = bVar.c(aVar.f327a, aVar.f328b + kVar.j, iC);
        if (iC2 == -1) {
            if (z10) {
                return -1;
            }
            throw new EOFException();
        }
        kVar.j += iC2;
        kVar.f24273h += (long) iC2;
        return iC2;
    }
}
