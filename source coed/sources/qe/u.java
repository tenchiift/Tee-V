package qe;

/* JADX INFO: loaded from: classes.dex */
public final class u {
    public static void a(k[] kVarArr) throws y {
        for (int i10 = 0; i10 < kVarArr.length - 1; i10++) {
            if (!kVarArr[i10].c()) {
                throw new y("Unsupported XZ filter chain");
            }
        }
        if (!kVarArr[kVarArr.length - 1].e()) {
            throw new y("Unsupported XZ filter chain");
        }
        int i11 = 0;
        for (k kVar : kVarArr) {
            if (kVar.f()) {
                i11++;
            }
        }
        if (i11 > 3) {
            throw new y("Unsupported XZ filter chain");
        }
    }
}
