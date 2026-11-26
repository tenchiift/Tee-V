package a1;

import cd.s0;

/* JADX INFO: loaded from: classes.dex */
public final class s extends kotlin.jvm.internal.m implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f230a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f231b;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ s(Object obj, int i10) {
        super(1);
        this.f230a = i10;
        this.f231b = obj;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        switch (this.f230a) {
            case 0:
                Throwable th2 = (Throwable) obj;
                if (th2 != null) {
                    s0 s0Var = ((r) this.f231b).f221g;
                    k kVar = new k(th2);
                    s0Var.getClass();
                    s0Var.g(null, kVar);
                }
                Object obj2 = r.f214k;
                r rVar = (r) this.f231b;
                synchronized (obj2) {
                    r.j.remove(rVar.c().getAbsolutePath());
                }
                return cc.r.f5602a;
            default:
                ((ag.l) ((ld.m) this.f231b).f27710m.f31638b).b(new ld.i(this, (kd.q) obj));
                return cc.r.f5602a;
        }
    }
}
