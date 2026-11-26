package mg;

import ag.g0;
import ah.e2;
import ah.m1;
import ah.v1;
import java.io.IOException;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class u implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f28452a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f28453b;

    public /* synthetic */ u(Object obj, int i10) {
        this.f28452a = i10;
        this.f28453b = obj;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) throws IOException {
        int i10 = this.f28452a;
        Object obj3 = this.f28453b;
        switch (i10) {
            case 0:
                ag.n nVar = (ag.n) obj;
                cc.j jVar = (cc.j) obj2;
                List<String> list = (List) jVar.f5588a;
                jh.j jVar2 = (jh.j) jVar.f5589b;
                StringBuilder sb2 = ((t.d.a) obj3).f28451e;
                nVar.a(list);
                nVar.c((byte) jVar2.f25966b.ordinal());
                nVar.d(jVar2.f25969e);
                nVar.c((byte) jVar2.f25970f);
                Integer num = jVar2.f25971g;
                nVar.d(num != null ? num.intValue() : 0);
                long j = jVar2.f25972h;
                nVar.d(j == Long.MAX_VALUE ? -1 : (int) (j / 1000));
                nVar.e(jVar2.f25973i);
                nVar.e(jVar2.j);
                Integer num2 = jVar2.f25974k;
                nVar.d(num2 != null ? num2.intValue() : -1);
                nVar.e(jVar2.f25976m);
                nVar.b(jVar2.f25979p);
                nVar.f611a.v(kotlin.jvm.internal.l.a(jVar2.f25978o, Boolean.TRUE) ? (byte) -61 : (byte) -62);
                nVar.c((byte) jVar2.f25980q);
                nVar.d(jVar2.f25981r);
                nVar.e(jVar2.f25975l);
                fg.d.b(nVar.f612b, jVar2.f25967c, sb2);
                break;
            default:
                pc.a aVar = (pc.a) obj3;
                Collection<ng.e> collection = (Collection) obj2;
                String[] strArr = xa.k.f36809a;
                ah.a.f(126366527782912L, strArr);
                ah.a.f(126400887521280L, strArr);
                Iterator it = ((Collection) obj).iterator();
                while (it.hasNext()) {
                    m1 m1VarQ = ((ng.e) it.next()).q();
                    Boolean bool = m1VarQ.j;
                    Boolean bool2 = Boolean.TRUE;
                    if (!kotlin.jvm.internal.l.a(bool, bool2)) {
                        m1VarQ.j = bool2;
                        cc.r rVar = cc.r.f5602a;
                        e2.f761a.getClass();
                        v1 v1Var = e2.f769i;
                        v1Var.getClass();
                        cc.n nVar2 = g0.f588c;
                        v1Var.f1057f.a();
                    }
                }
                for (ng.e eVar : collection) {
                    m1 m1VarQ2 = eVar.q();
                    Boolean bool3 = m1VarQ2.j;
                    Boolean bool4 = Boolean.FALSE;
                    if (!kotlin.jvm.internal.l.a(bool3, bool4)) {
                        if (eVar.a("p_k") != null) {
                            m1VarQ2.j = bool4;
                        } else {
                            m1VarQ2.j = null;
                        }
                        cc.r rVar2 = cc.r.f5602a;
                        e2.f761a.getClass();
                        v1 v1Var2 = e2.f769i;
                        v1Var2.getClass();
                        cc.n nVar3 = g0.f588c;
                        v1Var2.f1057f.a();
                    }
                }
                if (aVar != null) {
                    aVar.invoke();
                }
                break;
        }
        return cc.r.f5602a;
    }
}
