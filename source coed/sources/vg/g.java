package vg;

import java.io.BufferedReader;
import java.io.StringReader;
import java.util.Arrays;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes4.dex */
public final class g extends x {
    public final boolean u;

    public g() {
        super(null, 9, new bg.c(14), 3);
        this.u = true;
    }

    @Override // og.m
    public final void H(List list, hh.o oVar, hh.n nVar) throws Throwable {
        String[] strArr = xa.k.f36809a;
        ah.a.f(55138790146048L, strArr);
        ah.a.f(55177444851712L, strArr);
        ah.a.f(55203214655488L, strArr);
        Iterator it = list.iterator();
        while (it.hasNext()) {
            ng.e eVar = (ng.e) it.next();
            cc.n nVar2 = ag.g0.f588c;
            long jCurrentTimeMillis = System.currentTimeMillis() + ag.g0.f586a;
            String str = eVar.f29045c;
            switch (str.hashCode()) {
                case -2130543834:
                    if (str.equals(ah.a.f(55241869361152L, strArr))) {
                        nVar.a(Arrays.asList(new fg.c(2014, jCurrentTimeMillis - ag.h0.t(10), (ag.h0.t(40) + (ag.h0.s(2) + jCurrentTimeMillis)) - 1, eVar.f29043a, ah.a.f(55997783605248L, strArr), ah.a.f(56169582297088L, strArr)), new fg.c(2014, ag.h0.t(40) + ag.h0.s(2) + jCurrentTimeMillis, ag.h0.t(40) + ag.h0.s(5) + jCurrentTimeMillis, eVar.f29043a, ah.a.f(56435870269440L, strArr), ah.a.f(56607668961280L, strArr))), eVar);
                    }
                    break;
                case 715832765:
                    if (str.equals(ah.a.f(55340653608960L, strArr))) {
                        nVar.a(Collections.singletonList(new fg.c(0, jCurrentTimeMillis - ag.h0.t(40), (ag.h0.t(40) + (ag.h0.s(2) + jCurrentTimeMillis)) - 1, eVar.f29043a, ah.a.f(56873956933632L, strArr), ah.a.f(56968446214144L, strArr))), eVar);
                    }
                    break;
                case 1548663739:
                    if (str.equals(ah.a.f(55271934132224L, strArr))) {
                        nVar.a(Arrays.asList(new fg.c(2006, jCurrentTimeMillis - ag.h0.t(10), (ag.h0.t(40) + (ag.h0.s(2) + jCurrentTimeMillis)) - 1, eVar.f29043a, ah.a.f(57161719742464L, strArr), ah.a.f(57230439219200L, strArr)), new fg.c(2006, ag.h0.t(40) + ag.h0.s(2) + jCurrentTimeMillis, ag.h0.t(40) + ag.h0.s(5) + jCurrentTimeMillis, eVar.f29043a, ah.a.f(57501022158848L, strArr), ah.a.f(57569741635584L, strArr))), eVar);
                    }
                    break;
                case 1556603583:
                    if (str.equals(ah.a.f(55396488183808L, strArr))) {
                        nVar.a(Arrays.asList(new fg.c(0, jCurrentTimeMillis - ag.h0.t(10), (ag.h0.t(40) + (ag.h0.s(2) + jCurrentTimeMillis)) - 1, eVar.f29043a, ah.a.f(55430847922176L, strArr), ah.a.f(55555401973760L, strArr)), new fg.c(0, ag.h0.t(40) + ag.h0.s(2) + jCurrentTimeMillis, ag.h0.t(40) + ag.h0.s(5) + jCurrentTimeMillis, eVar.f29043a, ah.a.f(55714315763712L, strArr), ah.a.f(55838869815296L, strArr))), eVar);
                    }
                    break;
            }
        }
    }

    @Override // vg.x
    public final BufferedReader P(String str) {
        String[] strArr = xa.k.f36809a;
        ah.a.f(52583284604928L, strArr);
        return new BufferedReader(new StringReader(ah.a.f(52621939310592L, strArr)));
    }

    @Override // vg.x
    public final BufferedReader Q(String str) {
        String[] strArr = xa.k.f36809a;
        ah.a.f(47429323849728L, strArr);
        return new BufferedReader(new StringReader(ah.a.f(47472273522688L, strArr)));
    }

    @Override // vg.x
    public final boolean S(ng.e eVar, Map<fh.g.b, String> map) {
        String[] strArr = xa.k.f36809a;
        ah.a.f(52548924866560L, strArr);
        ah.a.f(52561809768448L, strArr);
        return true;
    }

    @Override // vg.x, og.m
    public final boolean n() {
        return this.u;
    }
}
