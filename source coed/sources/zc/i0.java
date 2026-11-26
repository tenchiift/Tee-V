package zc;

/* JADX INFO: loaded from: classes3.dex */
public final class i0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final l0 f37512a;

    static {
        String property;
        ad.g gVar;
        int i10 = ed.a0.f22522a;
        try {
            property = System.getProperty("kotlinx.coroutines.main.delay");
        } catch (SecurityException unused) {
            property = null;
        }
        if (property != null ? Boolean.parseBoolean(property) : false) {
            gd.c cVar = r0.f37554a;
            ad.g gVar2 = ed.r.f22573a;
            gVar2.getClass();
            gVar = !(gVar2 instanceof l0) ? h0.f37502g : gVar2;
        } else {
            gVar = h0.f37502g;
        }
        f37512a = gVar;
    }
}
