package a1;

/* JADX INFO: loaded from: classes.dex */
public final class o extends kotlin.jvm.internal.m implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ s f204a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ q<Object> f205b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ pc.p<Object, Throwable, cc.r> f206c;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public o(s sVar, q qVar, pc.p pVar) {
        super(1);
        this.f204a = sVar;
        this.f205b = qVar;
        this.f206c = pVar;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        cc.r rVar;
        Throwable th2 = (Throwable) obj;
        this.f204a.invoke(th2);
        bd.b bVar = this.f205b.f212c;
        bVar.l(th2, false);
        do {
            Object objF = bVar.f();
            rVar = null;
            if (objF instanceof bd.k.b) {
                objF = null;
            }
            if (objF != null) {
                this.f206c.invoke(objF, th2);
                rVar = cc.r.f5602a;
            }
        } while (rVar != null);
        return cc.r.f5602a;
    }
}
