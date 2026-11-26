package ah;

import j$.util.concurrent.ConcurrentHashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class e0 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f754a = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ boolean f755b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f756c;

    public /* synthetic */ e0(i0 i0Var, boolean z10) {
        this.f756c = i0Var;
        this.f755b = z10;
    }

    public /* synthetic */ e0(boolean z10, ng.c cVar) {
        this.f755b = z10;
        this.f756c = cVar;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f754a;
        Object obj = this.f756c;
        boolean z10 = this.f755b;
        switch (i10) {
            case 0:
                i0 i0Var = (i0) obj;
                ConcurrentHashMap<String, ng.e> concurrentHashMap = i0Var.f824b.f833d;
                boolean z11 = false;
                if (!concurrentHashMap.isEmpty()) {
                    for (Map.Entry entry : concurrentHashMap.entrySet()) {
                        if (!kotlin.jvm.internal.l.a(((ng.e) entry.getValue()).a("type"), "radio")) {
                            ng.c cVar = ((ng.e) entry.getValue()).f29048f;
                            if ((cVar != null ? cVar.f29017a : null) != og.i.Radio && ((ng.e) entry.getValue()).f29055n) {
                                z11 = true;
                                break;
                            }
                        }
                    }
                }
                i0Var.f826d = z11;
                if (z10) {
                    cc.n nVar = ag.g0.f588c;
                    i0Var.f827e = System.currentTimeMillis() + ag.g0.f586a;
                }
                break;
            default:
                ng.c cVar2 = (ng.c) obj;
                String[] strArr = xa.k.f36809a;
                if (z10) {
                    e2.f761a.getClass();
                    p2 p2Var = e2.f764d;
                    String strF = a.f(125529009160192L, strArr);
                    p2Var.getClass();
                    cg.k.l(strF, "");
                } else {
                    e2.f761a.getClass();
                    p2 p2Var2 = e2.f764d;
                    String strF2 = a.f(125511829291008L, strArr);
                    String str = cVar2.f29018b;
                    p2Var2.getClass();
                    cg.k.l(strF2, str);
                }
                break;
        }
        return cc.r.f5602a;
    }
}
