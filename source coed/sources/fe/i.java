package fe;

/* JADX INFO: loaded from: classes.dex */
public final class i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final ge.a f22836a = ge.a.f23516e;

    public static boolean a(de.a aVar, de.a aVar2, de.a aVar3) {
        int iK = aVar2.k();
        int iK2 = aVar3.k();
        int iK3 = aVar.k();
        String str = aVar.f21809a;
        if (iK3 > iK && !aVar.m(aVar2) && aVar.y(iK).f21809a.compareTo(aVar2.f21809a) < 0) {
            return false;
        }
        if (iK3 <= iK && str.compareTo(aVar2.y(iK3).f21809a) < 0) {
            return false;
        }
        if (iK3 <= iK2 || aVar.m(aVar3) || aVar.y(iK2).f21809a.compareTo(aVar3.f21809a) <= 0) {
            return iK3 > iK2 || str.compareTo(aVar3.y(iK3).f21809a) < 0;
        }
        return false;
    }
}
