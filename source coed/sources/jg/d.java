package jg;

/* JADX INFO: loaded from: classes4.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static boolean f25667a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final cc.n f25668b = new cc.n(new ag.e0(3));

    public static String a() {
        String[] strArr = xa.k.f36809a;
        ah.a.f(20637317857280L, strArr);
        return ah.a.f(20658792693760L, strArr);
    }

    public static boolean b(String str) {
        ah.a.f(20753281974272L, xa.k.f36809a);
        if (!xc.l.q(str, (String) f25668b.getValue(), false)) {
            return f25667a;
        }
        f25667a = !f25667a;
        return true;
    }
}
