package e;

import ld.a0;

/* JADX INFO: loaded from: classes.dex */
public final class q extends kotlin.jvm.internal.m implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f21896a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f21897b;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ q(Object obj, int i10) {
        super(0);
        this.f21896a = i10;
        this.f21897b = obj;
    }

    @Override // pc.a
    public final Object invoke() {
        switch (this.f21896a) {
            case 0:
                ((u) this.f21897b).c();
                return cc.r.f5602a;
            case 1:
                return "action receive:\n" + ((String) this.f21897b);
            default:
                ld.x.b bVar = ld.x.f27765g;
                ld.x xVar = (ld.x) this.f21897b;
                bVar.getClass();
                a0 a0Var = new a0();
                ld.m mVar = xVar.f27768c.f27737f;
                return a0Var;
        }
    }
}
