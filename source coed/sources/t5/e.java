package t5;

import c5.c1;
import d7.x;
import java.io.EOFException;
import java.io.IOException;
import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f34212a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public long f34213b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f34214c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f34215d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f34216e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int[] f34217f = new int[SnappyFramed.STREAM_IDENTIFIER_FLAG];

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final x f34218g = new x(SnappyFramed.STREAM_IDENTIFIER_FLAG);

    public final boolean a(l5.i iVar, boolean z10) throws IOException {
        boolean zB;
        boolean zB2;
        this.f34212a = 0;
        this.f34213b = 0L;
        this.f34214c = 0;
        this.f34215d = 0;
        this.f34216e = 0;
        x xVar = this.f34218g;
        xVar.x(27);
        try {
            zB = iVar.b(xVar.f21581a, 0, 27, z10);
        } catch (EOFException e10) {
            if (!z10) {
                throw e10;
            }
            zB = false;
        }
        if (zB && xVar.r() == 1332176723) {
            if (xVar.q() == 0) {
                this.f34212a = xVar.q();
                byte[] bArr = xVar.f21581a;
                int i10 = xVar.f21582b;
                int i11 = i10 + 1;
                xVar.f21582b = i11;
                long j = ((long) bArr[i10]) & 255;
                int i12 = i10 + 2;
                xVar.f21582b = i12;
                long j10 = j | ((((long) bArr[i11]) & 255) << 8);
                int i13 = i10 + 3;
                xVar.f21582b = i13;
                long j11 = j10 | ((((long) bArr[i12]) & 255) << 16);
                int i14 = i10 + 4;
                xVar.f21582b = i14;
                long j12 = j11 | ((((long) bArr[i13]) & 255) << 24);
                int i15 = i10 + 5;
                xVar.f21582b = i15;
                long j13 = j12 | ((((long) bArr[i14]) & 255) << 32);
                int i16 = i10 + 6;
                xVar.f21582b = i16;
                long j14 = j13 | ((((long) bArr[i15]) & 255) << 40);
                int i17 = i10 + 7;
                xVar.f21582b = i17;
                long j15 = j14 | ((((long) bArr[i16]) & 255) << 48);
                xVar.f21582b = i10 + 8;
                this.f34213b = ((((long) bArr[i17]) & 255) << 56) | j15;
                xVar.h();
                xVar.h();
                xVar.h();
                int iQ = xVar.q();
                this.f34214c = iQ;
                this.f34215d = iQ + 27;
                xVar.x(iQ);
                try {
                    zB2 = iVar.b(xVar.f21581a, 0, this.f34214c, z10);
                } catch (EOFException e11) {
                    if (!z10) {
                        throw e11;
                    }
                    zB2 = false;
                }
                if (zB2) {
                    for (int i18 = 0; i18 < this.f34214c; i18++) {
                        int iQ2 = xVar.q();
                        this.f34217f[i18] = iQ2;
                        this.f34216e += iQ2;
                    }
                    return true;
                }
            } else if (!z10) {
                throw c1.c("unsupported bit stream revision");
            }
        }
        return false;
    }

    public final boolean b(l5.i iVar, long j) throws IOException {
        boolean zB;
        d7.a.b(iVar.getPosition() == iVar.i());
        x xVar = this.f34218g;
        xVar.x(4);
        while (true) {
            if (j != -1 && iVar.getPosition() + 4 >= j) {
                break;
            }
            try {
                zB = iVar.b(xVar.f21581a, 0, 4, true);
            } catch (EOFException unused) {
                zB = false;
            }
            if (!zB) {
                break;
            }
            xVar.A(0);
            if (xVar.r() == 1332176723) {
                iVar.d();
                return true;
            }
            iVar.n(1);
        }
        do {
            if (j != -1 && iVar.getPosition() >= j) {
                break;
            }
        } while (iVar.p() != -1);
        return false;
    }
}
