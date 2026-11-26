package t2;

/* JADX INFO: loaded from: classes.dex */
public final class j extends v1.b {
    @Override // v1.k
    public final String b() {
        return "INSERT OR IGNORE INTO `WorkName` (`name`,`work_spec_id`) VALUES (?,?)";
    }

    @Override // v1.b
    public final void d(a2.e eVar, Object obj) {
        i iVar = (i) obj;
        iVar.getClass();
        eVar.d(1);
        String str = iVar.f34059a;
        if (str == null) {
            eVar.d(2);
        } else {
            eVar.h(2, str);
        }
    }
}
