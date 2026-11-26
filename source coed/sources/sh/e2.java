package sh;

import java.util.Collections;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class e2 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f32775a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ pc.a f32776b;

    public /* synthetic */ e2(pc.a aVar, int i10) {
        this.f32775a = i10;
        this.f32776b = aVar;
    }

    @Override // pc.a
    public final Object invoke() {
        switch (this.f32775a) {
            case 0:
                pc.a aVar = this.f32776b;
                kg.f3.f26608e.e(null);
                ah.r0.b bVar = ah.r0.f995a;
                ah.r0.d();
                ah.k kVar = ah.k.f868a;
                ah.k.a();
                if (aVar != null) {
                    aVar.invoke();
                }
                break;
            default:
                pc.a aVar2 = this.f32776b;
                wh.t0 t0Var = wh.a.f36431a;
                String str = t0Var != null ? t0Var.f36539a : null;
                if (str != null) {
                    String[] strArr = xa.j.f36808a;
                    wh.a.a(new ah.b0(aVar2, 7), new zf.a(ah.a.f(3341484556288L, strArr), ah.a.f(3375844294656L, strArr), 4, Collections.singletonMap(ah.a.f(3393024163840L, strArr), str)));
                } else {
                    aVar2.invoke();
                }
                break;
        }
        return cc.r.f5602a;
    }
}
