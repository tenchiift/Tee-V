package sh;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class d4 implements pc.q {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ ah.p1 f32762a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ g4 f32763b;

    public /* synthetic */ d4(ah.p1 p1Var, g4 g4Var) {
        this.f32762a = p1Var;
        this.f32763b = g4Var;
    }

    @Override // pc.q
    public final Object invoke(Object obj, Object obj2, Object obj3) {
        ng.h hVar = (ng.h) obj;
        ng.e eVar = (ng.e) obj2;
        ng.c cVar = (ng.c) obj3;
        this.f32762a.invoke();
        g4 g4Var = this.f32763b;
        if (g4Var.f32797e) {
            w4 w4Var = g4Var.f32751b;
            if (w4Var == null) {
                w4Var = null;
            }
            w4Var.dismiss();
        }
        g4Var.f32801i.invoke(hVar, eVar, cVar);
        return cc.r.f5602a;
    }
}
