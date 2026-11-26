package j$.time.chrono;

import java.io.InvalidObjectException;
import java.io.ObjectInputStream;
import java.io.Serializable;

/* JADX INFO: loaded from: classes2.dex */
public final class w extends a implements Serializable {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final w f24655c = new w();
    private static final long serialVersionUID = 459996390165777884L;

    private w() {
    }

    private void readObject(ObjectInputStream objectInputStream) throws InvalidObjectException {
        throw new InvalidObjectException("Deserialization via serialization delegate");
    }

    @Override // j$.time.chrono.m
    public final String h() {
        return "Japanese";
    }

    public final j$.time.temporal.u j(j$.time.temporal.a aVar) {
        switch (v.f24654a[aVar.ordinal()]) {
            case 1:
            case 2:
            case 3:
            case 4:
                throw new j$.time.temporal.t("Unsupported field: " + aVar);
            case 5:
                z[] zVarArr = z.f24662e;
                int i10 = zVarArr[zVarArr.length - 1].f24664b.f24672a;
                int iMin = 1000000000 - zVarArr[zVarArr.length - 1].f24664b.f24672a;
                int i11 = zVarArr[0].f24664b.f24672a;
                int i12 = 1;
                while (true) {
                    z[] zVarArr2 = z.f24662e;
                    if (i12 >= zVarArr2.length) {
                        return j$.time.temporal.u.f(iMin, 999999999 - i10);
                    }
                    z zVar = zVarArr2[i12];
                    iMin = Math.min(iMin, (zVar.f24664b.f24672a - i11) + 1);
                    i11 = zVar.f24664b.f24672a;
                    i12++;
                }
                break;
            case 6:
                z zVar2 = z.f24661d;
                long jMin = j$.time.temporal.a.DAY_OF_YEAR.f24763b.f24790c;
                for (z zVar3 : z.f24662e) {
                    jMin = Math.min(jMin, ((zVar3.f24664b.I() ? 366 : 365) - zVar3.f24664b.H()) + 1);
                    if (zVar3.n() != null) {
                        jMin = Math.min(jMin, zVar3.n().f24664b.H() - 1);
                    }
                }
                return j$.time.temporal.u.f(jMin, j$.time.temporal.a.DAY_OF_YEAR.f24763b.f24791d);
            case 7:
                return j$.time.temporal.u.e(y.f24657d.f24672a, 999999999L);
            case 8:
                long j = z.f24661d.f24663a;
                z[] zVarArr3 = z.f24662e;
                return j$.time.temporal.u.e(j, zVarArr3[zVarArr3.length - 1].f24663a);
            default:
                return aVar.f24763b;
        }
    }

    @Override // j$.time.chrono.m
    public final String n() {
        return "japanese";
    }

    @Override // j$.time.chrono.m
    public final n q(int i10) {
        return z.q(i10);
    }

    @Override // j$.time.chrono.m
    public final b t(j$.time.temporal.n nVar) {
        return nVar instanceof y ? (y) nVar : new y(j$.time.f.E(nVar));
    }

    public Object writeReplace() {
        return new f0((byte) 1, this);
    }
}
