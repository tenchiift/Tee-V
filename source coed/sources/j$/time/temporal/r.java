package j$.time.temporal;

import j$.util.Objects;

/* JADX INFO: loaded from: classes2.dex */
public abstract class r {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final j$.time.format.b f24781a = new j$.time.format.b(1);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final j$.time.format.b f24782b = new j$.time.format.b(2);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final j$.time.format.b f24783c = new j$.time.format.b(3);

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final j$.time.format.b f24784d = new j$.time.format.b(4);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final j$.time.format.b f24785e = new j$.time.format.b(5);

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final j$.time.format.b f24786f = new j$.time.format.b(6);

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final j$.time.format.b f24787g = new j$.time.format.b(7);

    public static int a(n nVar, q qVar) {
        u uVarK = nVar.k(qVar);
        if (uVarK.f24788a < -2147483648L || uVarK.f24791d > 2147483647L) {
            throw new t("Invalid field " + qVar + " for get() method, use getLong() instead");
        }
        long jW = nVar.w(qVar);
        if (uVarK.d(jW)) {
            return (int) jW;
        }
        throw new j$.time.a("Invalid value for " + qVar + " (valid values " + uVarK + "): " + jW);
    }

    public static m b(m mVar, long j, s sVar) {
        long j10;
        if (j == Long.MIN_VALUE) {
            mVar = mVar.d(Long.MAX_VALUE, sVar);
            j10 = 1;
        } else {
            j10 = -j;
        }
        return mVar.d(j10, sVar);
    }

    public static Object c(n nVar, j$.time.format.b bVar) {
        if (bVar == f24781a || bVar == f24782b || bVar == f24783c) {
            return null;
        }
        return bVar.a(nVar);
    }

    public static u d(n nVar, q qVar) {
        if (!(qVar instanceof a)) {
            Objects.requireNonNull(qVar, "field");
            return qVar.j(nVar);
        }
        if (nVar.e(qVar)) {
            return ((a) qVar).f24763b;
        }
        throw new t(j$.time.b.a("Unsupported field: ", qVar));
    }
}
