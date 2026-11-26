package t2;

/* JADX INFO: loaded from: classes.dex */
public final class f extends v1.b {
    @Override // v1.k
    public final String b() {
        return "INSERT OR REPLACE INTO `SystemIdInfo` (`work_spec_id`,`system_id`) VALUES (?,?)";
    }

    @Override // v1.b
    public final void d(a2.e eVar, Object obj) {
        e eVar2 = (e) obj;
        String str = eVar2.f34054a;
        if (str == null) {
            eVar.d(1);
        } else {
            eVar.h(1, str);
        }
        eVar.b(2, eVar2.f34055b);
    }
}
