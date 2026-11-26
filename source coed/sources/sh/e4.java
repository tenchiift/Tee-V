package sh;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class e4 implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ kotlin.jvm.internal.w f32779a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ g4 f32780b;

    public /* synthetic */ e4(kotlin.jvm.internal.w wVar, g4 g4Var) {
        this.f32779a = wVar;
        this.f32780b = g4Var;
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        ng.e eVar = (ng.e) obj;
        ng.c cVar = (ng.c) obj2;
        this.f32779a.f27027a = true;
        g4 g4Var = this.f32780b;
        if (g4Var.f32797e) {
            w4 w4Var = g4Var.f32751b;
            if (w4Var == null) {
                w4Var = null;
            }
            w4Var.dismiss();
        }
        g4Var.f32800h.invoke(eVar, cVar);
        return cc.r.f5602a;
    }
}
