package v;

/* JADX INFO: loaded from: classes.dex */
public final class i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Object f34888a = new Object();

    public static final void a(h hVar) {
        int i10 = hVar.f34887d;
        int[] iArr = hVar.f34885b;
        Object[] objArr = hVar.f34886c;
        int i11 = 0;
        for (int i12 = 0; i12 < i10; i12++) {
            Object obj = objArr[i12];
            if (obj != f34888a) {
                if (i12 != i11) {
                    iArr[i11] = iArr[i12];
                    objArr[i11] = obj;
                    objArr[i12] = null;
                }
                i11++;
            }
        }
        hVar.f34884a = false;
        hVar.f34887d = i11;
    }
}
