package fh;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class t implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f23029a;

    public /* synthetic */ t(int i10) {
        this.f23029a = i10;
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        int iA;
        switch (this.f23029a) {
            case 0:
                return ((i0.b) obj).f22983a.f29893h;
            case 1:
                i0.b bVar = (i0.b) obj;
                String str = (String) obj2;
                if (str != null) {
                    i0.f22972e.getClass();
                    iA = i0.a.a(str);
                } else {
                    iA = 0;
                }
                cc.n nVar = ag.g0.f588c;
                return String.valueOf((((int) ((System.currentTimeMillis() + ag.g0.f586a) / ((long) 1000))) - bVar.f22984b) + iA);
            default:
                studio.scillarium.ottnavigator.c.b0((studio.scillarium.ottnavigator.c) obj2, 1);
                return cc.r.f5602a;
        }
    }
}
