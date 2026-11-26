package t2;

/* JADX INFO: loaded from: classes.dex */
public final class d extends v1.b {
    @Override // v1.k
    public final String b() {
        return "INSERT OR REPLACE INTO `Preference` (`key`,`long_value`) VALUES (?,?)";
    }

    @Override // v1.b
    public final void d(a2.e eVar, Object obj) {
        c cVar = (c) obj;
        String str = cVar.f34052a;
        if (str == null) {
            eVar.d(1);
        } else {
            eVar.h(1, str);
        }
        Long l10 = cVar.f34053b;
        if (l10 == null) {
            eVar.d(2);
        } else {
            eVar.b(2, l10.longValue());
        }
    }
}
