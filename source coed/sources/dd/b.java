package dd;

import cc.r;
import java.util.Arrays;

/* JADX INFO: loaded from: classes3.dex */
public abstract class b {

    /* JADX INFO: Incorrect field signature: [TS; */
    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public d[] f21763a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f21764b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f21765c;

    /* JADX WARN: Incorrect return type in method signature: ()TS; */
    public final d a() {
        d dVarB;
        synchronized (this) {
            try {
                d[] dVarArrD = this.f21763a;
                if (dVarArrD == null) {
                    dVarArrD = d();
                    this.f21763a = dVarArrD;
                } else if (this.f21764b >= dVarArrD.length) {
                    Object[] objArrCopyOf = Arrays.copyOf(dVarArrD, dVarArrD.length * 2);
                    this.f21763a = (d[]) objArrCopyOf;
                    dVarArrD = (d[]) objArrCopyOf;
                }
                int i10 = this.f21765c;
                do {
                    dVarB = dVarArrD[i10];
                    if (dVarB == null) {
                        dVarB = b();
                        dVarArrD[i10] = dVarB;
                    }
                    i10++;
                    if (i10 >= dVarArrD.length) {
                        i10 = 0;
                    }
                } while (!dVarB.a(this));
                this.f21765c = i10;
                this.f21764b++;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return dVarB;
    }

    /* JADX WARN: Incorrect return type in method signature: ()TS; */
    public abstract d b();

    public abstract d[] d();

    /* JADX WARN: Incorrect types in method signature: (TS;)V */
    public final void e(d dVar) {
        int i10;
        gc.d[] dVarArrB;
        synchronized (this) {
            try {
                int i11 = this.f21764b - 1;
                this.f21764b = i11;
                if (i11 == 0) {
                    this.f21765c = 0;
                }
                dVarArrB = dVar.b(this);
            } catch (Throwable th2) {
                throw th2;
            }
        }
        for (gc.d dVar2 : dVarArrB) {
            if (dVar2 != null) {
                dVar2.resumeWith(r.f5602a);
            }
        }
    }
}
