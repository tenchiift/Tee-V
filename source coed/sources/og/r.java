package og;

import ah.d1;
import ah.d5;
import ah.e2;
import ah.w4;
import java.util.concurrent.CopyOnWriteArrayList;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class r implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30084a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ a0.a f30085b;

    public /* synthetic */ r(a0.a aVar, int i10) {
        this.f30084a = i10;
        this.f30085b = aVar;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f30084a;
        a0.a aVar = this.f30085b;
        switch (i10) {
            case 0:
                String str = aVar.f29893h;
                if (str == null) {
                    return null;
                }
                String[] strArr = xa.k.f36809a;
                ag.c0 c0VarA = ag.c0.a.a(4, ah.a.f(100708393156608L, strArr), null);
                ag.c0.c(c0VarA, ah.a.f(100742752894976L, strArr));
                ag.c0.c(c0VarA, ah.a.f(100755637796864L, strArr));
                ag.c0.c(c0VarA, str);
                ag.c0.c(c0VarA, ah.a.f(100768522698752L, strArr));
                return c0VarA.f570a.build();
            default:
                e2 e2Var = e2.f761a;
                e2Var.getClass();
                e2.f765e.o(aVar);
                d5 d5Var = e2.f768h;
                d5Var.getClass();
                e2.f(e2Var, new w4(0, d5Var, aVar));
                CopyOnWriteArrayList<d1.a> copyOnWriteArrayList = d1.f732a;
                d1.b(new y(aVar));
                return cc.r.f5602a;
        }
    }
}
