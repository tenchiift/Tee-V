package zc;

/* JADX INFO: loaded from: classes3.dex */
public final class r1 extends z1 {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final gc.d<cc.r> f37556d;

    public r1(gc.f fVar, pc.p<? super c0, ? super gc.d<? super cc.r>, ? extends Object> pVar) {
        super(fVar, false);
        this.f37556d = androidx.appcompat.widget.i.i(this, this, pVar);
    }

    @Override // zc.p1
    public final void e0() {
        try {
            ed.i.a(androidx.appcompat.widget.i.n(this.f37556d), cc.r.f5602a);
        } catch (Throwable th2) {
            resumeWith(new cc.k.a(th2));
            throw th2;
        }
    }
}
