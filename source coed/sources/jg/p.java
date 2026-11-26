package jg;

import ah.l5;
import ah.x3;
import android.app.Activity;
import android.view.KeyEvent;
import android.view.View;
import androidx.fragment.app.FragmentActivity;
import java.util.ArrayList;
import java.util.Iterator;
import oh.d4;
import oh.u3;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class p implements View.OnKeyListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f25747a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ lh.b f25748b;

    public /* synthetic */ p(lh.b bVar, int i10) {
        this.f25747a = i10;
        this.f25748b = bVar;
    }

    @Override // android.view.View.OnKeyListener
    public final boolean onKey(View view, int i10, KeyEvent keyEvent) {
        int i11 = this.f25747a;
        lh.b bVar = this.f25748b;
        int i12 = 0;
        switch (i11) {
            case 0:
                studio.scillarium.ottnavigator.c cVar = (studio.scillarium.ottnavigator.c) bVar;
                cc.j<Long, ? extends pc.p<? super Activity, ? super studio.scillarium.ottnavigator.c, cc.r>> jVar = studio.scillarium.ottnavigator.c.o0;
                if (!vh.k0.f35915a.contains(Integer.valueOf(i10)) || keyEvent.getAction() != 0 || keyEvent.getRepeatCount() != 1) {
                    return false;
                }
                cc.n nVar = x3.f1092a;
                x3.f(cVar.K(), new s(cVar, i12));
                return true;
            default:
                d4 d4Var = (d4) bVar;
                if (!keyEvent.isCanceled() && keyEvent.getAction() == 0) {
                    if (keyEvent.getRepeatCount() >= 2) {
                        if (i10 != 19 && i10 != 20) {
                            return true;
                        }
                    } else if (keyEvent.getRepeatCount() == 1) {
                        if (vh.k0.f35915a.contains(Integer.valueOf(i10))) {
                            mh.p<jh.j> pVar = d4Var.f30230f0;
                            if (pVar == null) {
                                pVar = null;
                            }
                            jh.j jVar2 = (jh.j) pVar.h();
                            if (jVar2 == null) {
                                return true;
                            }
                            FragmentActivity fragmentActivityK = d4Var.K();
                            jh.j jVar3 = d4Var.f30236l0;
                            u3.b(fragmentActivityK, jVar2, jVar3 == null ? null : jVar3, false, new ah.u1(d4Var, 10), 8);
                            return true;
                        }
                        if (i10 == 21 || i10 == 22) {
                            jh.j jVar4 = d4Var.f30236l0;
                            if (jVar4 == null) {
                                jVar4 = null;
                            }
                            jh.j jVar5 = jVar4.f25965a;
                            if (jVar5 != null) {
                                sh.h hVar = new sh.h(jVar5.f25967c.f22868a, (pc.a) null, 2);
                                sh.h.h(hVar, jVar5.d(), null, 2);
                                ag.y<jh.j> yVar = jVar5.f25968d;
                                ArrayList arrayList = new ArrayList();
                                Iterator it = yVar.iterator();
                                while (true) {
                                    ag.y.a aVar = (ag.y.a) it;
                                    if (!aVar.hasNext()) {
                                        break;
                                    }
                                    Object next = aVar.next();
                                    jh.j jVar6 = (jh.j) next;
                                    if (jVar6.f25968d.isEmpty()) {
                                        ng.j jVar7 = jVar6.f25966b;
                                        if (!jVar7.f29091a && jVar7 != ng.j.f29081f && jVar7 != ng.j.f29079d) {
                                        }
                                    }
                                    arrayList.add(next);
                                }
                                for (jh.j jVar8 : dc.s.r0(arrayList, new oh.f1(1))) {
                                    String str = jVar8.f25967c.f22868a;
                                    jh.j jVar9 = d4Var.f30236l0;
                                    if (jVar9 == null) {
                                        jVar9 = null;
                                    }
                                    sh.h.d(hVar, str, null, null, false, false, null, null, null, null, null, null, jVar8.equals(jVar9), null, null, false, new og.h0(5, d4Var, jVar8), 63486);
                                }
                                hVar.g(d4Var.K());
                            }
                        }
                    } else if (vh.k0.f35915a.contains(Integer.valueOf(i10)) || i10 == 21 || i10 == 22) {
                        keyEvent.startTracking();
                    } else {
                        if (i10 == 82) {
                            mh.p<jh.j> pVar2 = d4Var.f30230f0;
                            if (pVar2 == null) {
                                pVar2 = null;
                            }
                            jh.j jVar10 = (jh.j) pVar2.h();
                            if (jVar10 == null) {
                                return true;
                            }
                            FragmentActivity fragmentActivityK2 = d4Var.K();
                            jh.j jVar11 = d4Var.f30236l0;
                            u3.b(fragmentActivityK2, jVar10, jVar11 == null ? null : jVar11, false, new l5(d4Var, 14), 8);
                            return true;
                        }
                        if (7 <= i10 && i10 < 17) {
                            return true;
                        }
                    }
                }
                return false;
        }
    }
}
