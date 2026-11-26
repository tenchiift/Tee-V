package vh;

import ah.z3;
import java.io.IOException;
import kg.g3;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class p0 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f35969a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ r0 f35970b;

    public /* synthetic */ p0(int i10, r0 r0Var) {
        this.f35969a = i10;
        this.f35970b = r0Var;
    }

    /* JADX WARN: Type inference failed for: r1v2, types: [java.lang.Object, java.util.List] */
    @Override // pc.a
    public final Object invoke() throws IOException {
        switch (this.f35969a) {
            case 0:
                ag.z<String, String> zVar = this.f35970b.f35982b.f29897m;
                String[] strArr = xa.k.f36809a;
                zVar.i(ah.a.f(10492605104128L, strArr), ah.a.f(10514079940608L, strArr));
                cc.r rVar = cc.r.f5602a;
                og.a0 a0Var = og.a0.f29882a;
                g3.f26686i.getClass();
                og.a0.k(g3.a.f(), og.a0.q(og.a0.f29883b));
                break;
            default:
                r0 r0Var = this.f35970b;
                ag.g0.d(new z3(13, r0Var, new sh.x(r0Var.f35981a)));
                break;
        }
        return cc.r.f5602a;
    }
}
