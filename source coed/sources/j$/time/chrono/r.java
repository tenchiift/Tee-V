package j$.time.chrono;

import java.io.InvalidObjectException;
import java.io.ObjectInputStream;
import java.util.Arrays;

/* JADX INFO: loaded from: classes2.dex */
public final class r extends d {
    private static final long serialVersionUID = -5207853542612002020L;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final transient p f24647a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final transient int f24648b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final transient int f24649c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final transient int f24650d;

    public r(p pVar, int i10, int i11, int i12) {
        pVar.l(i10, i11, i12);
        this.f24647a = pVar;
        this.f24648b = i10;
        this.f24649c = i11;
        this.f24650d = i12;
    }

    public r(p pVar, long j) {
        int i10 = (int) j;
        pVar.j();
        if (i10 < pVar.f24640e || i10 >= pVar.f24641f) {
            throw new j$.time.a("Hijrah date out of range");
        }
        int iBinarySearch = Arrays.binarySearch(pVar.f24639d, i10);
        iBinarySearch = iBinarySearch < 0 ? (-iBinarySearch) - 2 : iBinarySearch;
        int i11 = pVar.f24642g;
        int[] iArr = {(iBinarySearch + i11) / 12, ((i11 + iBinarySearch) % 12) + 1, (i10 - pVar.f24639d[iBinarySearch]) + 1};
        this.f24647a = pVar;
        this.f24648b = iArr[0];
        this.f24649c = iArr[1];
        this.f24650d = iArr[2];
    }

    private void readObject(ObjectInputStream objectInputStream) throws InvalidObjectException {
        throw new InvalidObjectException("Deserialization via serialization delegate");
    }

    private Object writeReplace() {
        return new f0((byte) 6, this);
    }

    @Override // j$.time.chrono.d
    public final n D() {
        return s.AH;
    }

    @Override // j$.time.chrono.d
    /* JADX INFO: renamed from: E */
    public final b s(long j, j$.time.temporal.s sVar) {
        return (r) super.s(j, sVar);
    }

    @Override // j$.time.chrono.d
    public final b H(long j) {
        if (j == 0) {
            return this;
        }
        long j10 = ((long) this.f24648b) + ((long) ((int) j));
        int i10 = (int) j10;
        if (j10 == i10) {
            return M(i10, this.f24649c, this.f24650d);
        }
        throw new ArithmeticException();
    }

    @Override // j$.time.chrono.d
    /* JADX INFO: renamed from: I */
    public final b j(j$.time.temporal.o oVar) {
        return (r) super.j(oVar);
    }

    public final int J() {
        return this.f24647a.C(this.f24648b, this.f24649c - 1) + this.f24650d;
    }

    @Override // j$.time.chrono.d
    /* JADX INFO: renamed from: K, reason: merged with bridge method [inline-methods] */
    public final r F(long j) {
        return new r(this.f24647a, x() + j);
    }

    @Override // j$.time.chrono.d
    /* JADX INFO: renamed from: L, reason: merged with bridge method [inline-methods] */
    public final r G(long j) {
        if (j == 0) {
            return this;
        }
        long j10 = (((long) this.f24648b) * 12) + ((long) (this.f24649c - 1)) + j;
        p pVar = this.f24647a;
        long jA = j$.com.android.tools.r8.a.A(j10, 12L);
        int i10 = pVar.f24642g;
        if (jA >= i10 / 12 && jA <= (((pVar.f24639d.length - 1) + i10) / 12) - 1) {
            return M((int) jA, ((int) j$.com.android.tools.r8.a.z(j10, 12L)) + 1, this.f24650d);
        }
        throw new j$.time.a("Invalid Hijrah year: " + jA);
    }

    public final r M(int i10, int i11, int i12) {
        int iO = this.f24647a.o(i10, i11);
        if (i12 > iO) {
            i12 = iO;
        }
        return new r(this.f24647a, i10, i11, i12);
    }

    @Override // j$.time.chrono.d, j$.time.temporal.m
    /* JADX INFO: renamed from: N, reason: merged with bridge method [inline-methods] */
    public final r c(long j, j$.time.temporal.q qVar) {
        if (!(qVar instanceof j$.time.temporal.a)) {
            return (r) super.c(j, qVar);
        }
        j$.time.temporal.a aVar = (j$.time.temporal.a) qVar;
        this.f24647a.w(aVar).b(j, aVar);
        int i10 = (int) j;
        switch (q.f24646a[aVar.ordinal()]) {
            case 1:
                return M(this.f24648b, this.f24649c, i10);
            case 2:
                return F(Math.min(i10, this.f24647a.C(this.f24648b, 12)) - J());
            case 3:
                return F((j - w(j$.time.temporal.a.ALIGNED_WEEK_OF_MONTH)) * 7);
            case 4:
                return F(j - ((long) (((int) j$.com.android.tools.r8.a.z(x() + 3, 7)) + 1)));
            case 5:
                return F(j - w(j$.time.temporal.a.ALIGNED_DAY_OF_WEEK_IN_MONTH));
            case 6:
                return F(j - w(j$.time.temporal.a.ALIGNED_DAY_OF_WEEK_IN_YEAR));
            case 7:
                return new r(this.f24647a, j);
            case 8:
                return F((j - w(j$.time.temporal.a.ALIGNED_WEEK_OF_YEAR)) * 7);
            case 9:
                return M(this.f24648b, i10, this.f24650d);
            case 10:
                return G(j - (((((long) this.f24648b) * 12) + ((long) this.f24649c)) - 1));
            case 11:
                if (this.f24648b < 1) {
                    i10 = 1 - i10;
                }
                return M(i10, this.f24649c, this.f24650d);
            case 12:
                return M(i10, this.f24649c, this.f24650d);
            case 13:
                return M(1 - this.f24648b, this.f24649c, this.f24650d);
            default:
                throw new j$.time.temporal.t(j$.time.b.a("Unsupported field: ", qVar));
        }
    }

    @Override // j$.time.chrono.b
    public final m a() {
        return this.f24647a;
    }

    @Override // j$.time.chrono.d, j$.time.chrono.b, j$.time.temporal.m
    public final b d(long j, j$.time.temporal.s sVar) {
        return (r) super.d(j, sVar);
    }

    @Override // j$.time.chrono.d, j$.time.temporal.m
    public final j$.time.temporal.m d(long j, j$.time.temporal.s sVar) {
        return (r) super.d(j, sVar);
    }

    @Override // j$.time.chrono.d
    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof r) {
            r rVar = (r) obj;
            if (this.f24648b == rVar.f24648b && this.f24649c == rVar.f24649c && this.f24650d == rVar.f24650d && this.f24647a.equals(rVar.f24647a)) {
                return true;
            }
        }
        return false;
    }

    @Override // j$.time.chrono.d, j$.time.chrono.b
    public final int hashCode() {
        int i10 = this.f24648b;
        int i11 = this.f24649c;
        int i12 = this.f24650d;
        this.f24647a.getClass();
        return (((i10 << 11) + (i11 << 6)) + i12) ^ ((i10 & (-2048)) ^ 2100100019);
    }

    @Override // j$.time.chrono.d, j$.time.temporal.m
    public final j$.time.temporal.m j(j$.time.f fVar) {
        return (r) super.j(fVar);
    }

    @Override // j$.time.chrono.d, j$.time.temporal.n
    public final j$.time.temporal.u k(j$.time.temporal.q qVar) {
        if (!(qVar instanceof j$.time.temporal.a)) {
            return qVar.j(this);
        }
        if (!j$.com.android.tools.r8.a.m(this, qVar)) {
            throw new j$.time.temporal.t(j$.time.b.a("Unsupported field: ", qVar));
        }
        j$.time.temporal.a aVar = (j$.time.temporal.a) qVar;
        int i10 = q.f24646a[aVar.ordinal()];
        if (i10 == 1) {
            return j$.time.temporal.u.e(1L, this.f24647a.o(this.f24648b, this.f24649c));
        }
        if (i10 != 2) {
            return i10 != 3 ? this.f24647a.w(aVar) : j$.time.temporal.u.e(1L, 5L);
        }
        return j$.time.temporal.u.e(1L, this.f24647a.C(this.f24648b, 12));
    }

    @Override // j$.time.chrono.d, j$.time.temporal.m
    public final j$.time.temporal.m s(long j, j$.time.temporal.b bVar) {
        return (r) super.s(j, bVar);
    }

    @Override // j$.time.temporal.n
    public final long w(j$.time.temporal.q qVar) {
        if (!(qVar instanceof j$.time.temporal.a)) {
            return qVar.l(this);
        }
        switch (q.f24646a[((j$.time.temporal.a) qVar).ordinal()]) {
            case 1:
                return this.f24650d;
            case 2:
                return J();
            case 3:
                return ((this.f24650d - 1) / 7) + 1;
            case 4:
                return ((int) j$.com.android.tools.r8.a.z(x() + 3, 7)) + 1;
            case 5:
                return ((this.f24650d - 1) % 7) + 1;
            case 6:
                return ((J() - 1) % 7) + 1;
            case 7:
                return x();
            case 8:
                return ((J() - 1) / 7) + 1;
            case 9:
                return this.f24649c;
            case 10:
                return ((((long) this.f24648b) * 12) + ((long) this.f24649c)) - 1;
            case 11:
                return this.f24648b;
            case 12:
                return this.f24648b;
            case 13:
                return this.f24648b <= 1 ? 0 : 1;
            default:
                throw new j$.time.temporal.t(j$.time.b.a("Unsupported field: ", qVar));
        }
    }

    @Override // j$.time.chrono.d, j$.time.chrono.b
    public final long x() {
        return this.f24647a.l(this.f24648b, this.f24649c, this.f24650d);
    }

    @Override // j$.time.chrono.d, j$.time.chrono.b
    public final e y(j$.time.j jVar) {
        return new g(this, jVar);
    }
}
