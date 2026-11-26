package j$.time.chrono;

import java.io.InvalidObjectException;
import java.io.ObjectInputStream;
import java.io.Serializable;

/* JADX INFO: loaded from: classes2.dex */
public final class z implements n, Serializable {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final z f24661d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final z[] f24662e;
    private static final long serialVersionUID = 1466499369062886794L;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final transient int f24663a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final transient j$.time.f f24664b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final transient String f24665c;

    static {
        z zVar = new z(-1, j$.time.f.K(1868, 1, 1), "Meiji");
        f24661d = zVar;
        f24662e = new z[]{zVar, new z(0, j$.time.f.K(1912, 7, 30), "Taisho"), new z(1, j$.time.f.K(1926, 12, 25), "Showa"), new z(2, j$.time.f.K(1989, 1, 8), "Heisei"), new z(3, j$.time.f.K(2019, 5, 1), "Reiwa")};
    }

    public z(int i10, j$.time.f fVar, String str) {
        this.f24663a = i10;
        this.f24664b = fVar;
        this.f24665c = str;
    }

    /* JADX WARN: Code duplicated, block: B:10:0x0021  */
    /* JADX WARN: Code duplicated, block: B:9:0x001f  */
    public static z h(j$.time.f fVar) {
        boolean z10;
        j$.time.f fVar2 = y.f24657d;
        if (j$.time.b.b(fVar2)) {
            fVar.getClass();
            if (fVar.C(fVar2) < 0) {
                z10 = true;
            } else {
                z10 = false;
            }
        } else if (fVar.x() < fVar2.x()) {
            z10 = true;
        } else {
            z10 = false;
        }
        if (z10) {
            throw new j$.time.a("JapaneseDate before Meiji 6 are not supported");
        }
        for (int length = f24662e.length - 1; length >= 0; length--) {
            z zVar = f24662e[length];
            if (fVar.compareTo(zVar.f24664b) >= 0) {
                return zVar;
            }
        }
        return null;
    }

    public static z q(int i10) {
        int i11 = i10 + 1;
        if (i11 >= 0) {
            z[] zVarArr = f24662e;
            if (i11 < zVarArr.length) {
                return zVarArr[i11];
            }
        }
        throw new j$.time.a("Invalid era: " + i10);
    }

    private void readObject(ObjectInputStream objectInputStream) throws InvalidObjectException {
        throw new InvalidObjectException("Deserialization via serialization delegate");
    }

    private Object writeReplace() {
        return new f0((byte) 5, this);
    }

    @Override // j$.time.temporal.n
    public final /* synthetic */ boolean e(j$.time.temporal.q qVar) {
        return j$.com.android.tools.r8.a.n(this, qVar);
    }

    @Override // j$.time.chrono.n
    public final int getValue() {
        return this.f24663a;
    }

    @Override // j$.time.temporal.n
    public final /* synthetic */ int i(j$.time.temporal.q qVar) {
        return j$.com.android.tools.r8.a.k(this, qVar);
    }

    @Override // j$.time.temporal.n
    public final j$.time.temporal.u k(j$.time.temporal.q qVar) {
        j$.time.temporal.a aVar = j$.time.temporal.a.ERA;
        return qVar == aVar ? w.f24655c.j(aVar) : j$.time.temporal.r.d(this, qVar);
    }

    @Override // j$.time.temporal.n
    public final /* synthetic */ Object l(j$.time.format.b bVar) {
        return j$.com.android.tools.r8.a.r(this, bVar);
    }

    public final z n() {
        z[] zVarArr = f24662e;
        if (this == zVarArr[zVarArr.length - 1]) {
            return null;
        }
        return q(this.f24663a + 1);
    }

    @Override // j$.time.temporal.o
    public final j$.time.temporal.m o(j$.time.temporal.m mVar) {
        return mVar.c(getValue(), j$.time.temporal.a.ERA);
    }

    public final String toString() {
        return this.f24665c;
    }

    @Override // j$.time.temporal.n
    public final /* synthetic */ long w(j$.time.temporal.q qVar) {
        return j$.com.android.tools.r8.a.l(this, qVar);
    }
}
