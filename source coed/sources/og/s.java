package og;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class s implements pc.q {
    @Override // pc.q
    public final Object invoke(Object obj, Object obj2, Object obj3) {
        ng.h hVar = (ng.h) obj2;
        String str = (String) obj3;
        String[] strArr = xa.k.f36809a;
        ah.a.f(101305393610752L, strArr);
        if (hVar != null) {
            long jU = hVar.u();
            long jV = hVar.v();
            cc.n nVar = ag.g0.f588c;
            long jCurrentTimeMillis = System.currentTimeMillis() + ag.g0.f586a;
            if (jU <= jCurrentTimeMillis && jCurrentTimeMillis <= jV && str != null && (xc.n.y(str, ah.a.f(101361228185600L, strArr), false) || xc.n.y(str, ah.a.f(101404177858560L, strArr), false))) {
                String strJ0 = xc.n.j0('/', str, str);
                String strH0 = xc.n.h0(xc.n.e0('/', str, str), '?');
                return androidx.appcompat.app.s.f(strJ0, "/timeshift_abs-", xc.n.h0(xc.n.h0(xc.n.c0('-', strH0, strH0), '-'), '.'), ".m3u8?", xc.n.c0('?', str, str));
            }
        }
        return str;
    }
}
