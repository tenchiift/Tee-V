package ng;

import ah.e2;
import ah.h5;
import ah.i0;
import ah.x3;
import android.app.Activity;
import cc.n;
import cg.y;
import dc.s;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import jg.p0;
import jg.q0;
import pc.l;
import sh.g2;
import xa.k;

/* JADX INFO: loaded from: classes4.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final n f29012a = new n(new y(9));

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final n f29013b = new n(new bg.b(9));

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final n f29014c = new n(new bg.c(9));

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final n f29015d = new n(new dh.c(11));

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final n f29016e = new n(new gh.j(8));

    public static boolean a(int i10, Activity activity, c cVar, pc.a aVar, l lVar) {
        boolean z10 = (i10 & 4) == 0;
        l lVar2 = (i10 & 8) != 0 ? null : lVar;
        pc.a aVar2 = (i10 & 16) != 0 ? null : aVar;
        ah.a.f(28535762714624L, k.f36809a);
        if (cVar != null) {
            og.i iVar = cVar.f29017a;
            if (iVar == og.i.QuickSwitch) {
                if (!z10) {
                    new g2(activity, new a(aVar2, 0));
                    return true;
                }
            } else if (iVar == og.i.Fold) {
                if (!z10 && lVar2 != null) {
                    sh.h hVar = new sh.h(cVar.f29018b, (pc.a) null, 2);
                    List<? extends c> list = cVar.f29021e;
                    if (list != null) {
                        for (c cVar2 : s.r0(list, new h5(1))) {
                            String str = cVar2.f29018b;
                            og.i iVar2 = cVar2.f29017a;
                            iVar2.getClass();
                            sh.h.d(hVar, str, null, null, false, false, null, Integer.valueOf(iVar2.f29994b), null, null, null, null, false, new ig.a(2, cVar2, activity), null, false, new p0(1, lVar2, cVar2), 61342);
                        }
                    }
                    hVar.g(activity);
                    return true;
                }
            } else if (iVar == og.i.Adult || kotlin.jvm.internal.l.a(cVar.p().f994h, Boolean.TRUE)) {
                e2.f761a.getClass();
                List listL = i0.l(e2.f765e, cVar, false, 62);
                if (!(listL instanceof Collection) || !listL.isEmpty()) {
                    Iterator it = listL.iterator();
                    while (it.hasNext()) {
                        if (!((e) it.next()).u()) {
                        }
                    }
                }
                if (!z10 && lVar2 != null) {
                    x3.d(activity, 1, true, new q0(1, lVar2, cVar));
                }
            }
            return true;
        }
        return false;
    }
}
