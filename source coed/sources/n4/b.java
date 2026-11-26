package n4;

import b5.r;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class b implements i4.e {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final int f28618f = r.g("ID3");

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f28619b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final b5.m f28620c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public c f28621d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f28622e;

    public b() {
        this(0L);
    }

    public b(long j) {
        this.f28619b = j;
        this.f28620c = new b5.m(200);
    }

    @Override // i4.e
    public final void b() {
        this.f28622e = false;
        c cVar = this.f28621d;
        cVar.f28627e = 0;
        cVar.f28628f = 0;
        cVar.f28629g = 256;
    }

    @Override // i4.e
    public final boolean e(i4.b bVar) throws InterruptedException, IOException {
        b5.m mVar = new b5.m(10);
        byte[] bArr = mVar.f4523a;
        b5.l lVar = new b5.l(bArr, bArr.length);
        int i10 = 0;
        while (true) {
            bVar.b(mVar.f4523a, 0, 10, false);
            mVar.w(0);
            if (mVar.p() != f28618f) {
                break;
            }
            byte[] bArr2 = mVar.f4523a;
            int i11 = (bArr2[9] & 127) | ((bArr2[6] & 127) << 21) | ((bArr2[7] & 127) << 14) | ((bArr2[8] & 127) << 7);
            i10 += i11 + 10;
            bVar.a(i11, false);
        }
        bVar.f24217e = 0;
        bVar.a(i10, false);
        int i12 = i10;
        loop1: while (true) {
            int i13 = 0;
            int i14 = 0;
            while (true) {
                bVar.b(mVar.f4523a, 0, 2, false);
                mVar.w(0);
                if ((mVar.s() & 65526) != 65520) {
                    break;
                }
                i13++;
                if (i13 >= 4 && i14 > 188) {
                    return true;
                }
                bVar.b(mVar.f4523a, 0, 4, false);
                lVar.i(14);
                int iF = lVar.f(13);
                if (iF <= 6) {
                    break loop1;
                }
                bVar.a(iF - 6, false);
                i14 += iF;
            }
            bVar.f24217e = 0;
            i12++;
            if (i12 - i10 >= 8192) {
                break;
            }
            bVar.a(i12, false);
        }
        return false;
    }

    @Override // i4.e
    public final void f(i4.f fVar) {
        this.f28621d = new c(fVar.k(0), fVar.k(1));
        fVar.e();
        fVar.d(i4.l.f24286a);
    }

    @Override // i4.e
    public final int g(i4.b bVar, i4.j jVar) throws InterruptedException, IOException {
        b5.m mVar = this.f28620c;
        int iC = bVar.c(mVar.f4523a, 0, 200);
        if (iC == -1) {
            return -1;
        }
        mVar.w(0);
        mVar.v(iC);
        if (!this.f28622e) {
            this.f28621d.f28633l = this.f28619b;
            this.f28622e = true;
        }
        this.f28621d.a(mVar);
        return 0;
    }
}
