package m4;

import b5.m;
import b5.r;
import c4.b0;
import java.io.EOFException;
import java.io.IOException;
import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final int f28075a = r.g("OggS");

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f28076a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f28077b;
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f28078a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public long f28079b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f28080c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f28081d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f28082e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final int[] f28083f = new int[SnappyFramed.STREAM_IDENTIFIER_FLAG];
    }

    public static void a(b bVar, int i10, a aVar) {
        int i11;
        aVar.f28077b = 0;
        aVar.f28076a = 0;
        do {
            int i12 = aVar.f28077b;
            int i13 = i10 + i12;
            if (i13 >= bVar.f28080c) {
                return;
            }
            int[] iArr = bVar.f28083f;
            aVar.f28077b = i12 + 1;
            i11 = iArr[i13];
            aVar.f28076a += i11;
        } while (i11 == 255);
    }

    public static boolean b(i4.b bVar, b bVar2, m mVar, boolean z10) throws InterruptedException, IOException {
        mVar.t();
        bVar2.f28078a = 0;
        bVar2.f28079b = 0L;
        bVar2.f28080c = 0;
        bVar2.f28081d = 0;
        bVar2.f28082e = 0;
        int[] iArr = bVar2.f28083f;
        long j = bVar.f24214b;
        if ((j == -1 || j - (bVar.f24215c + ((long) bVar.f24217e)) >= 27) && bVar.b(mVar.f4523a, 0, 27, true)) {
            if (mVar.o() == f28075a) {
                if (mVar.n() == 0) {
                    bVar2.f28078a = mVar.n();
                    byte[] bArr = mVar.f4523a;
                    int i10 = mVar.f4524b;
                    int i11 = i10 + 1;
                    mVar.f4524b = i11;
                    long j10 = ((long) bArr[i10]) & 255;
                    int i12 = i10 + 2;
                    mVar.f4524b = i12;
                    long j11 = j10 | ((((long) bArr[i11]) & 255) << 8);
                    int i13 = i10 + 3;
                    mVar.f4524b = i13;
                    long j12 = ((((long) bArr[i12]) & 255) << 16) | j11;
                    int i14 = i10 + 4;
                    mVar.f4524b = i14;
                    long j13 = j12 | ((((long) bArr[i13]) & 255) << 24);
                    int i15 = i10 + 5;
                    mVar.f4524b = i15;
                    long j14 = j13 | ((((long) bArr[i14]) & 255) << 32);
                    int i16 = i10 + 6;
                    mVar.f4524b = i16;
                    long j15 = j14 | ((((long) bArr[i15]) & 255) << 40);
                    int i17 = i10 + 7;
                    mVar.f4524b = i17;
                    long j16 = j15 | ((((long) bArr[i16]) & 255) << 48);
                    mVar.f4524b = i10 + 8;
                    bVar2.f28079b = ((((long) bArr[i17]) & 255) << 56) | j16;
                    mVar.h();
                    mVar.h();
                    mVar.h();
                    bVar2.f28080c = mVar.n();
                    mVar.t();
                    int i18 = bVar2.f28080c;
                    bVar2.f28081d = i18 + 27;
                    bVar.b(mVar.f4523a, 0, i18, false);
                    for (int i19 = 0; i19 < bVar2.f28080c; i19++) {
                        int iN = mVar.n();
                        iArr[i19] = iN;
                        bVar2.f28082e += iN;
                    }
                    return true;
                }
                if (!z10) {
                    throw new b0("unsupported bit stream revision");
                }
            } else if (!z10) {
                throw new b0("expected OggS capture pattern at begin of page");
            }
        } else if (!z10) {
            throw new EOFException();
        }
        return false;
    }

    public static void c(i4.b bVar) throws InterruptedException, IOException {
        int i10;
        int i11 = 2048;
        byte[] bArr = new byte[2048];
        while (true) {
            long j = bVar.f24214b;
            if (j != -1) {
                long j10 = bVar.f24215c;
                if (((long) i11) + j10 > j && (i11 = (int) (j - j10)) < 4) {
                    throw new EOFException();
                }
            }
            int i12 = 0;
            bVar.b(bArr, 0, i11, false);
            while (true) {
                i10 = i11 - 3;
                if (i12 < i10) {
                    if (bArr[i12] == 79 && bArr[i12 + 1] == 103 && bArr[i12 + 2] == 103 && bArr[i12 + 3] == 83) {
                        bVar.f(i12);
                        return;
                    }
                    i12++;
                }
            }
            bVar.f(i10);
        }
    }
}
