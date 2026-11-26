package ah;

import android.app.Activity;
import android.content.Context;
import java.util.Iterator;
import java.util.Map;
import java.util.concurrent.CopyOnWriteArrayList;

/* JADX INFO: loaded from: classes4.dex */
public final class i3 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ dg.a f844a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Activity f845b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ pc.a<cc.r> f846c;

    public i3(Activity activity, dg.a aVar, pc.a aVar2) {
        this.f844a = aVar;
        this.f845b = activity;
        this.f846c = aVar2;
    }

    @Override // pc.a
    public final Object invoke() {
        dg.a next;
        CopyOnWriteArrayList<dg.a> copyOnWriteArrayList = b3.f659a;
        if (b3.f661c) {
            dg.a aVar = this.f844a;
            if (!aVar.f21828f) {
                int i10 = 0;
                if (kotlin.jvm.internal.l.a(b3.f660b, aVar)) {
                    Iterator<dg.a> it = b3.f659a.iterator();
                    do {
                        if (!it.hasNext()) {
                            next = null;
                            break;
                        }
                        next = it.next();
                    } while (!next.f21828f);
                    dg.a aVar2 = next;
                    if (aVar2 == null) {
                        aVar2 = new dg.a("default", 0, 24, true);
                    }
                    b3.f660b = aVar2;
                }
                b3.f659a.remove(aVar);
                cg.l.f5877n.a(new cg.w((fg.c) null, (Map) null, new cg.u(dc.s.x0(b3.f659a)), 7));
                Context context = cg.k.f5863a;
                String strValueOf = String.valueOf(aVar.f21823a);
                wc.f.a aVar3 = new wc.f.a(wc.q.B(new dc.r(cg.l.f5888z), new cg.f(i10)));
                while (aVar3.hasNext()) {
                    cg.k.h((cg.l) aVar3.next(), strValueOf);
                }
                ag.z<String, cg.z> zVar = cg.z.f5923m;
                Iterator it2 = cg.z.a.a(new cg.g(i10)).iterator();
                while (it2.hasNext()) {
                    cg.k.k((cg.z) it2.next(), null, strValueOf);
                }
            }
        }
        CopyOnWriteArrayList<dg.a> copyOnWriteArrayList2 = b3.f659a;
        b3.h(this.f845b, this.f846c);
        return cc.r.f5602a;
    }
}
