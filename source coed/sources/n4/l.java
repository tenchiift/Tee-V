package n4;

import android.util.SparseArray;
import com.huawei.openalliance.ad.ppskit.constant.ct;
import java.io.IOException;
import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes.dex */
public final class l implements i4.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f28745e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f28746f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f28747g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public i4.f f28748h;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final m f28742b = new m(0);

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final b5.m f28744d = new b5.m(4096);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final SparseArray<a> f28743c = new SparseArray<>();

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final e f28749a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final m f28750b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final b5.l f28751c = new b5.l(new byte[64], 64);

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public boolean f28752d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public boolean f28753e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public boolean f28754f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public long f28755g;

        public a(e eVar, m mVar) {
            this.f28749a = eVar;
            this.f28750b = mVar;
        }
    }

    @Override // i4.e
    public final void b() {
        this.f28742b.f28758c = Long.MIN_VALUE;
        for (int i10 = 0; i10 < this.f28743c.size(); i10++) {
            a aVarValueAt = this.f28743c.valueAt(i10);
            aVarValueAt.f28754f = false;
            aVarValueAt.f28749a.d();
        }
    }

    @Override // i4.e
    public final boolean e(i4.b bVar) throws InterruptedException, IOException {
        byte[] bArr = new byte[14];
        bVar.b(bArr, 0, 14, false);
        if (442 == (((bArr[0] & 255) << 24) | ((bArr[1] & 255) << 16) | ((bArr[2] & 255) << 8) | (bArr[3] & 255)) && (bArr[4] & 196) == 68 && (bArr[6] & 4) == 4 && (bArr[8] & 4) == 4 && (bArr[9] & 1) == 1 && (bArr[12] & 3) == 3) {
            bVar.a(bArr[13] & 7, false);
            bVar.b(bArr, 0, 3, false);
            if (1 == (((bArr[0] & 255) << 16) | ((bArr[1] & 255) << 8) | (bArr[2] & 255))) {
                return true;
            }
        }
        return false;
    }

    @Override // i4.e
    public final void f(i4.f fVar) {
        this.f28748h = fVar;
        fVar.d(i4.l.f24286a);
    }

    @Override // i4.e
    public final int g(i4.b bVar, i4.j jVar) throws InterruptedException, IOException {
        int i10;
        e fVar;
        b5.m mVar = this.f28744d;
        if (!bVar.b(mVar.f4523a, 0, 4, true)) {
            return -1;
        }
        mVar.w(0);
        int iE = mVar.e();
        if (iE == 441) {
            return -1;
        }
        if (iE == 442) {
            bVar.b(mVar.f4523a, 0, 10, false);
            mVar.w(0);
            mVar.x(9);
            bVar.f((mVar.n() & 7) + 14);
            return 0;
        }
        if (iE == 443) {
            bVar.b(mVar.f4523a, 0, 2, false);
            mVar.w(0);
            bVar.f(mVar.s() + 6);
            return 0;
        }
        if (((iE & (-256)) >> 8) != 1) {
            bVar.f(1);
            return 0;
        }
        int i11 = iE & SnappyFramed.STREAM_IDENTIFIER_FLAG;
        SparseArray<a> sparseArray = this.f28743c;
        a aVar = sparseArray.get(i11);
        if (!this.f28745e) {
            if (aVar == null) {
                boolean z10 = this.f28746f;
                if (!z10 && i11 == 189) {
                    fVar = new n4.a(this.f28748h.k(i11), false);
                    this.f28746f = true;
                } else if (!z10 && (iE & 224) == 192) {
                    fVar = new j(this.f28748h.k(i11));
                    this.f28746f = true;
                } else if (this.f28747g || (iE & ct.f14579i) != 224) {
                    fVar = null;
                } else {
                    fVar = new f(this.f28748h.k(i11));
                    this.f28747g = true;
                }
                if (fVar != null) {
                    aVar = new a(fVar, this.f28742b);
                    sparseArray.put(i11, aVar);
                }
            }
            if ((this.f28746f && this.f28747g) || bVar.f24215c > 1048576) {
                this.f28745e = true;
                this.f28748h.e();
            }
        }
        bVar.b(mVar.f4523a, 0, 2, false);
        mVar.w(0);
        int iS = mVar.s() + 6;
        if (aVar == null) {
            bVar.f(iS);
            return 0;
        }
        if (mVar.b() < iS) {
            mVar.u(iS, new byte[iS]);
        }
        bVar.e(mVar.f4523a, 0, iS, false);
        mVar.w(6);
        mVar.v(iS);
        e eVar = aVar.f28749a;
        b5.l lVar = aVar.f28751c;
        mVar.c(0, lVar.f4519b, 3);
        lVar.i(0);
        lVar.l(8);
        aVar.f28752d = lVar.e();
        aVar.f28753e = lVar.e();
        lVar.l(6);
        mVar.c(0, lVar.f4519b, lVar.f(8));
        lVar.i(0);
        m mVar2 = aVar.f28750b;
        aVar.f28755g = 0L;
        if (aVar.f28752d) {
            lVar.l(4);
            long jF = ((long) lVar.f(3)) << 30;
            lVar.l(1);
            long jF2 = jF | ((long) (lVar.f(15) << 15));
            lVar.l(1);
            long jF3 = jF2 | ((long) lVar.f(15));
            lVar.l(1);
            if (aVar.f28754f || !aVar.f28753e) {
                i10 = 0;
            } else {
                lVar.l(4);
                long jF4 = ((long) lVar.f(3)) << 30;
                lVar.l(1);
                i10 = 0;
                long jF5 = ((long) (lVar.f(15) << 15)) | jF4;
                lVar.l(1);
                long jF6 = jF5 | ((long) lVar.f(15));
                lVar.l(1);
                mVar2.a(jF6);
                aVar.f28754f = true;
            }
            aVar.f28755g = mVar2.a(jF3);
        } else {
            i10 = 0;
        }
        eVar.c(aVar.f28755g, true);
        eVar.a(mVar);
        eVar.b();
        mVar.v(mVar.b());
        return i10;
    }
}
