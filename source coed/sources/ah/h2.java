package ah;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class h2 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f812a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ int f813b;

    public /* synthetic */ h2(int i10, int i11) {
        this.f812a = i11;
        this.f813b = i10;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // pc.l
    public final Object invoke(Object obj) {
        int i10 = this.f812a;
        int i11 = this.f813b;
        switch (i10) {
            case 0:
                fg.c cVar = (fg.c) obj;
                a.f(24361054502912L, xa.k.f36809a);
                ((hh.y) j2.f855b.f621b.get()).b(cVar);
                ((fh.j) j2.f854a.f621b.get()).c(cVar, i11);
                return cc.r.f5602a;
            default:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(i11);
        }
    }
}
