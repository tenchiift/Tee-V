package ld;

/* JADX INFO: loaded from: classes3.dex */
public final class p extends kotlin.jvm.internal.m implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ m f27718a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ v.a f27719b;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public p(m mVar, v.a aVar) {
        super(0);
        this.f27718a = mVar;
        this.f27719b = aVar;
    }

    @Override // pc.a
    public final Object invoke() {
        m mVar = this.f27718a;
        v.a aVar = this.f27719b;
        kd.h hVar = new kd.h(true);
        String strG = aVar.f27756n.g();
        try {
            try {
                od.a.a(hVar, aVar);
                v vVarA = aVar.a(null);
                androidx.appcompat.app.m mVar2 = m.f27698n;
                vVarA.m(hVar);
                synchronized (mVar.j) {
                    try {
                        if (mVar.f27705g.remove(strG) != null) {
                            mVar.a(vVarA);
                        }
                        cc.r rVar = cc.r.f5602a;
                    } catch (Throwable th2) {
                        throw th2;
                    }
                }
            } catch (Exception e10) {
                new q(e10);
                new r(aVar, 0);
                synchronized (mVar.j) {
                }
            }
            hVar.a();
            return cc.r.f5602a;
        } catch (Throwable th3) {
            hVar.a();
            throw th3;
        }
    }
}
