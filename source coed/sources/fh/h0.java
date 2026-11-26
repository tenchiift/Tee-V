package fh;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class h0 implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f22971a;

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        int iA;
        int i10 = this.f22971a;
        String[] strArr = xa.k.f36809a;
        switch (i10) {
            case 0:
                String str = (String) obj2;
                if (str != null) {
                    i0.f22972e.getClass();
                    iA = i0.a.a(str);
                } else {
                    iA = 0;
                }
                cc.n nVar = ag.g0.f588c;
                return String.valueOf(((int) ((System.currentTimeMillis() + ag.g0.f586a) / ((long) 1000))) + iA);
            case 1:
                String str2 = (String) obj;
                gc.f.b bVar = (gc.f.b) obj2;
                if (str2.length() == 0) {
                    return bVar.toString();
                }
                return str2 + ", " + bVar;
            case 2:
                ah.a.f(115770843463680L, strArr);
                ah.a.f(115826678038528L, strArr);
                studio.scillarium.ottnavigator.c.b0((studio.scillarium.ottnavigator.c) obj2, 2);
                return cc.r.f5602a;
            default:
                ah.a.f(114667036868608L, strArr);
                ah.a.f(114722871443456L, strArr);
                ((studio.scillarium.ottnavigator.c) obj2).Z();
                return cc.r.f5602a;
        }
    }
}
