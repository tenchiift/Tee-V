package t2;

/* JADX INFO: loaded from: classes.dex */
public final class l extends v1.b {
    @Override // v1.k
    public final String b() {
        return "INSERT OR REPLACE INTO `WorkProgress` (`work_spec_id`,`progress`) VALUES (?,?)";
    }

    @Override // v1.b
    public final void d(a2.e eVar, Object obj) throws Throwable {
        k kVar = (k) obj;
        String str = kVar.f34060a;
        if (str == null) {
            eVar.d(1);
        } else {
            eVar.h(1, str);
        }
        byte[] bArrD = androidx.work.b.d(kVar.f34061b);
        if (bArrD == null) {
            eVar.d(2);
        } else {
            eVar.a(2, bArrD);
        }
    }
}
