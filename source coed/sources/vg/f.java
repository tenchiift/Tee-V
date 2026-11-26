package vg;

import ah.d5;
import android.net.Uri;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import vh.j1;

/* JADX INFO: loaded from: classes4.dex */
public final class f extends x {
    public String u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public String f35625v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public String f35626w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public String f35627x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public boolean f35628y;

    @Override // og.m
    public final boolean E(String str) {
        if (ag.h0.E(str) != null) {
            bg.f fVar = bg.f.f4679a;
            ag.c0 c0VarA = ag.c0.a.a(6, V(), null);
            String[] strArr = xa.k.f36809a;
            ag.c0.c(c0VarA, ah.a.f(84829899063296L, strArr));
            String strC = bg.f.c(c0VarA.f570a.toString(), null, 118, Collections.singletonMap(ah.a.f(84851373899776L, strArr), String.valueOf(ag.h0.E(str))));
            if (strC != null && xc.l.w(strC, ah.a.f(84872848736256L, strArr), false)) {
                cc.n nVar = ag.k.f605a;
                Map mapI = ag.k.i(strC);
                Object obj = mapI.get(ah.a.f(84881438670848L, strArr));
                if (ag.h0.E(obj != null ? obj.toString() : null) != null) {
                    og.a0.a aVar = this.f30064a;
                    (aVar != null ? aVar : null).f29893h = String.valueOf(mapI.get(ah.a.f(84928683311104L, strArr)));
                    return true;
                }
            }
        }
        return false;
    }

    @Override // vg.x, og.m
    public final List<ng.e> F() {
        Uri uriR;
        int iIntValue;
        String[] strArr = xa.k.f36809a;
        og.a0.a aVar = this.f30064a;
        if (aVar == null) {
            aVar = null;
        }
        String str = aVar.f29893h;
        dc.u uVar = dc.u.f21755a;
        if (str == null || (uriR = R()) == null) {
            return uVar;
        }
        try {
            bg.f fVar = bg.f.f4679a;
            ag.c0 c0VarA = ag.c0.a.a(6, V(), null);
            ag.c0.c(c0VarA, ah.a.f(83945135800320L, strArr));
            ag.c0.c(c0VarA, ah.a.f(83966610636800L, strArr));
            bg.f.p(c0VarA.f570a.toString(), Collections.singletonMap(ah.a.f(83988085473280L, strArr), str), false, null, null, null, new hh.d(4, this, str), 60);
            Integer num = this.f35758m;
            if (num != null && 1 <= (iIntValue = num.intValue())) {
                cc.n nVar = ag.g0.f588c;
                if (iIntValue < ((int) ((System.currentTimeMillis() + ag.g0.f586a) / ((long) 1000)))) {
                    String strF = this.f35626w;
                    if (strF == null) {
                        strF = ah.a.f(84043920048128L, strArr);
                    }
                    this.f35625v = strF + " expired on " + j1.c(((long) iIntValue) * 1000);
                    return uVar;
                }
            }
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
        ArrayList arrayList = new ArrayList();
        HashMap map = new HashMap();
        try {
            bg.f fVar2 = bg.f.f4679a;
            String string = uriR.toString();
            ah.a.f(84078279786496L, strArr);
            bg.f.p(string, Collections.singletonMap(ah.a.f(84138409328640L, strArr), str), false, null, null, null, new c(arrayList, this, map, 0), 60);
        } catch (Exception e11) {
            ag.g0.b(e11, null);
        }
        return arrayList;
    }

    @Override // vg.x, og.m
    public final List<jh.j> G(jh.j jVar, d5.a aVar) {
        String[] strArr = xa.k.f36809a;
        ah.a.f(84670985273344L, strArr);
        if (this.u == null || !this.f35628y) {
            return dc.u.f21755a;
        }
        jh.g gVar = new jh.g();
        ag.c0 c0VarA = ag.c0.a.a(6, V(), null);
        ag.c0.c(c0VarA, ah.a.f(84688165142528L, strArr));
        ag.c0.c(c0VarA, ah.a.f(84722524880896L, strArr));
        int i10 = 0;
        try {
            bg.f fVar = bg.f.f4679a;
            bg.f.p(c0VarA.f570a.toString(), null, false, null, null, null, new jh.e(gVar, i10), 62);
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
        jh.j jVar2 = gVar.f25926a;
        jh.g.b(jVar2);
        jh.j jVar3 = gVar.f25927b;
        jh.g.b(jVar3);
        ArrayList arrayListF = dc.l.F(jVar2, jVar3);
        arrayListF.addAll(gVar.f25928c.values());
        ArrayList arrayList = new ArrayList();
        int size = arrayListF.size();
        while (i10 < size) {
            Object obj = arrayListF.get(i10);
            i10++;
            if (!((jh.j) obj).f25968d.isEmpty()) {
                arrayList.add(obj);
            }
        }
        return arrayList;
    }

    @Override // vg.x
    public final Uri R() {
        og.a0.a aVar = this.f30064a;
        if (aVar == null) {
            aVar = null;
        }
        if (aVar.f29893h == null) {
            return null;
        }
        ag.c0 c0VarA = ag.c0.a.a(6, V(), null);
        ag.c0.c(c0VarA, ah.a.f(83910776061952L, xa.k.f36809a));
        return c0VarA.f570a.build();
    }

    public final String V() {
        og.a0.a aVar = this.f30064a;
        if (aVar == null) {
            aVar = null;
        }
        ag.z<String, String> zVar = aVar.f29897m;
        String[] strArr = xa.k.f36809a;
        String strE = ag.h0.E(zVar.d(ah.a.f(84975927951360L, strArr)));
        if (strE != null) {
            return strE;
        }
        HashMap<String, String> map = studio.scillarium.ottnavigator.a.f33449b;
        return studio.scillarium.ottnavigator.a.a(ah.a.f(85001697755136L, strArr)) ? ah.a.f(85014582657024L, strArr) : ah.a.f(85087597101056L, strArr);
    }

    @Override // og.m
    public final boolean c() {
        return false;
    }

    @Override // vg.x, og.m
    public final String f(ng.e eVar) {
        String[] strArr = xa.k.f36809a;
        ah.a.f(84383222464512L, strArr);
        String strF = super.f(eVar);
        if (strF == null) {
            return null;
        }
        og.a0.a aVar = this.f30064a;
        if (aVar == null) {
            aVar = null;
        }
        if (kotlin.jvm.internal.l.a(aVar.f29897m.d(ah.a.f(84417582202880L, strArr)), ah.a.f(84443352006656L, strArr))) {
            return strF;
        }
        ag.c0 c0VarA = ag.c0.a.a(6, strF, null);
        c0VarA.a(ah.a.f(84473416777728L, strArr), ah.a.f(84451941941248L, strArr));
        return c0VarA.f570a.toString();
    }

    @Override // vg.x, og.m
    public final List<String> h(hh.o oVar) {
        String[] strArr = xa.k.f36809a;
        ah.a.f(83738977370112L, strArr);
        return Collections.singletonList(ah.a.f(83764747173888L, strArr));
    }

    @Override // vg.x, og.m
    public final String m(ng.e eVar, ng.h hVar, int i10) {
        String[] strArr = xa.k.f36809a;
        ah.a.f(84516366450688L, strArr);
        ah.a.f(84550726189056L, strArr);
        String strM = super.m(eVar, hVar, i10);
        if (strM == null) {
            return null;
        }
        og.a0.a aVar = this.f30064a;
        if (aVar == null) {
            aVar = null;
        }
        if (kotlin.jvm.internal.l.a(aVar.f29897m.d(ah.a.f(84572201025536L, strArr)), ah.a.f(84597970829312L, strArr))) {
            return strM;
        }
        ag.c0 c0VarA = ag.c0.a.a(6, strM, null);
        c0VarA.a(ah.a.f(84628035600384L, strArr), ah.a.f(84606560763904L, strArr));
        return c0VarA.f570a.toString();
    }

    @Override // vg.x, og.m
    public final boolean n() {
        return true;
    }

    @Override // vg.x, og.m
    public final boolean o() {
        return true;
    }

    @Override // vg.x, og.m
    public final String q(jh.j jVar) {
        String[] strArr = xa.k.f36809a;
        ah.a.f(84769769521152L, strArr);
        String str = jVar.j;
        if (str == null) {
            return null;
        }
        if (xc.n.y(str, ah.a.f(84786949390336L, strArr), false)) {
            return str;
        }
        if (this.u == null) {
            return super.q(jVar);
        }
        ag.c0 c0VarA = ag.c0.a.a(6, this.f35627x + jVar.j, null);
        c0VarA.a(this.u, ah.a.f(84804129259520L, strArr));
        return c0VarA.f570a.toString();
    }

    @Override // og.m
    public final String y() {
        return this.f35625v;
    }

    @Override // og.m
    public final void z(sh.h hVar, vh.r0 r0Var, String str) {
        String[] strArr = xa.k.f36809a;
        ah.a.f(84194243903488L, strArr);
        ah.a.f(84207128805376L, strArr);
        ah.a.f(84220013707264L, strArr);
        if (str.equals(ah.a.f(84254373445632L, strArr))) {
            r0Var.a(hVar, ah.a.f(84288733184000L, strArr), ah.a.f(84357452660736L, strArr), false);
        }
    }
}
