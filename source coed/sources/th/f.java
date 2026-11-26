package th;

/* JADX INFO: loaded from: classes4.dex */
public final class f implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final f f34496a = new f();

    @Override // pc.l
    public final Object invoke(Object obj) {
        String str;
        c.C0367c c0367c = (c.C0367c) obj;
        ng.c cVar = c0367c.f34486a;
        if (cVar != null && (str = cVar.f29018b) != null) {
            return str;
        }
        ng.e eVar = c0367c.f34487b;
        return eVar != null ? eVar.displayName() : "";
    }
}
