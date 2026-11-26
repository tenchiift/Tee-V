package b0;

import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class m {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public p f4380a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public ArrayList<p> f4381b;

    public static long a(f fVar, long j) {
        p pVar = fVar.f4360d;
        ArrayList arrayList = fVar.f4366k;
        if (pVar instanceof k) {
            return j;
        }
        int size = arrayList.size();
        long jMin = j;
        for (int i10 = 0; i10 < size; i10++) {
            d dVar = (d) arrayList.get(i10);
            if (dVar instanceof f) {
                f fVar2 = (f) dVar;
                if (fVar2.f4360d != pVar) {
                    jMin = Math.min(jMin, a(fVar2, ((long) fVar2.f4362f) + j));
                }
            }
        }
        f fVar3 = pVar.f4398i;
        f fVar4 = pVar.f4397h;
        if (fVar != fVar3) {
            return jMin;
        }
        long j10 = j - pVar.j();
        return Math.min(Math.min(jMin, a(fVar4, j10)), j10 - ((long) fVar4.f4362f));
    }

    public static long b(f fVar, long j) {
        p pVar = fVar.f4360d;
        ArrayList arrayList = fVar.f4366k;
        if (pVar instanceof k) {
            return j;
        }
        int size = arrayList.size();
        long jMax = j;
        for (int i10 = 0; i10 < size; i10++) {
            d dVar = (d) arrayList.get(i10);
            if (dVar instanceof f) {
                f fVar2 = (f) dVar;
                if (fVar2.f4360d != pVar) {
                    jMax = Math.max(jMax, b(fVar2, ((long) fVar2.f4362f) + j));
                }
            }
        }
        f fVar3 = pVar.f4397h;
        f fVar4 = pVar.f4398i;
        if (fVar != fVar3) {
            return jMax;
        }
        long j10 = pVar.j() + j;
        return Math.max(Math.max(jMax, b(fVar4, j10)), j10 - ((long) fVar4.f4362f));
    }
}
