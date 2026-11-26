package j$.util.concurrent;

/* JADX INFO: loaded from: classes2.dex */
public final class g extends l {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final l[] f24880e;

    public g(l[] lVarArr) {
        super(-1, null, null);
        this.f24880e = lVarArr;
    }

    @Override // j$.util.concurrent.l
    public final l a(int i10, Object obj) {
        l lVarK;
        Object obj2;
        l[] lVarArr = this.f24880e;
        while (true) {
            int length = lVarArr.length;
            if (length == 0 || (lVarK = ConcurrentHashMap.k(lVarArr, (length - 1) & i10)) == null) {
                return null;
            }
            while (true) {
                int i11 = lVarK.f24886a;
                if (i11 == i10 && ((obj2 = lVarK.f24887b) == obj || (obj2 != null && obj.equals(obj2)))) {
                    return lVarK;
                }
                if (i11 < 0) {
                    break;
                }
                lVarK = lVarK.f24889d;
                if (lVarK == null) {
                    return null;
                }
            }
            if (!(lVarK instanceof g)) {
                return lVarK.a(i10, obj);
            }
            lVarArr = ((g) lVarK).f24880e;
        }
    }
}
