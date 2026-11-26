package vg;

import ah.d5;
import android.net.Uri;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class j extends x {
    /* JADX WARN: Code duplicated, block: B:51:0x0156  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v0, types: [T, dc.u, java.util.List<jh.j>] */
    @Override // vg.x, og.m
    public final List<jh.j> G(jh.j jVar, d5.a aVar) {
        ?? r10 = dc.u.f21755a;
        String[] strArr = xa.k.f36809a;
        ah.a.f(90413356548096L, strArr);
        if (jVar != null) {
            return r10;
        }
        String strF = this.f35764s;
        if (strF == null) {
            strF = ah.a.f(90430536417280L, strArr);
        }
        ag.c0 c0VarA = ag.c0.a.a(4, strF, null);
        ag.c0.c(c0VarA, ah.a.f(90482076024832L, strArr));
        ag.c0.c(c0VarA, ah.a.f(90520730730496L, strArr));
        String strF2 = ah.a.f(90537910599680L, strArr);
        og.a0.a aVar2 = this.f30064a;
        if (aVar2 == null) {
            aVar2 = null;
        }
        c0VarA.a(aVar2.f29891f, strF2);
        String strF3 = ah.a.f(90563680403456L, strArr);
        og.a0.a aVar3 = this.f30064a;
        if (aVar3 == null) {
            aVar3 = null;
        }
        c0VarA.a(aVar3.f29892g, strF3);
        com.google.android.gms.internal.cast.h hVar = new com.google.android.gms.internal.cast.h(2);
        kotlin.jvm.internal.a0 a0Var = new kotlin.jvm.internal.a0();
        a0Var.f27018a = r10;
        try {
            bg.f fVar = bg.f.f4679a;
            bg.f.p(c0VarA.f570a.toString(), null, false, null, null, null, new ag.f(2, a0Var, hVar), 62);
        } catch (IOException unused) {
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
        jh.j jVar2 = new jh.j(null, ng.j.f29081f);
        ag.y<jh.j> yVar = jVar2.f25968d;
        String string = studio.scillarium.ottnavigator.b.f33463h.get("vod-video");
        if (string == null) {
            string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.vod_folder_movies);
            if (string.length() > 0) {
                StringBuilder sb2 = new StringBuilder();
                char cCharAt = string.charAt(0);
                string = a0.g.e(sb2, Character.isLowerCase(cCharAt) ? a4.c.q(cCharAt, Locale.getDefault()) : String.valueOf(cCharAt), string, 1);
            }
        }
        jVar2.k(string);
        jVar2.f25971g = 559;
        jVar2.b("_bt", "root_vod");
        ArrayList arrayListJ = dc.l.J(jVar2);
        Iterable iterable = (Iterable) a0Var.f27018a;
        ArrayList arrayList = new ArrayList(dc.m.O(iterable));
        Iterator it = iterable.iterator();
        while (it.hasNext()) {
            arrayList.add((jh.j) ((cc.j) it.next()).f5588a);
        }
        yVar.addAll(arrayList);
        ag.y<jh.j> yVar2 = yVar.f624b > 0 ? yVar : null;
        if (yVar2 != null) {
            List<jh.j> listX0 = dc.s.x0(yVar2);
            LinkedHashMap linkedHashMap = new LinkedHashMap();
            yVar.clear();
            for (jh.j jVar3 : listX0) {
                List<String> listG = jVar3.f25967c.g();
                if (listG == null) {
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    listG = Collections.singletonList(studio.scillarium.ottnavigator.b.a.a().getString(R.string.by_default));
                } else {
                    if (listG.isEmpty()) {
                        listG = null;
                    }
                    if (listG == null) {
                        studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                        listG = Collections.singletonList(studio.scillarium.ottnavigator.b.a.a().getString(R.string.by_default));
                    }
                }
                int i10 = 0;
                for (Object obj : dc.s.x0(listG)) {
                    int i11 = i10 + 1;
                    if (i10 < 0) {
                        dc.l.N();
                        throw null;
                    }
                    String str = (String) obj;
                    String lowerCase = str.length() == 0 ? str : str.toLowerCase(Locale.getDefault());
                    Object obj2 = linkedHashMap.get(lowerCase);
                    Object obj3 = obj2;
                    if (obj2 == null) {
                        jh.j jVar4 = new jh.j(jVar2, ng.j.f29081f);
                        yVar.add(jVar4);
                        jVar4.k(str);
                        linkedHashMap.put(lowerCase, jVar4);
                        obj3 = jVar4;
                    }
                    jh.j jVar5 = (jh.j) obj3;
                    if (i10 == 0) {
                        jVar3.f25965a = jVar5;
                        jVar5.f25968d.add(jVar3);
                    } else {
                        jh.b0.a(jVar5, jVar3);
                    }
                    i10 = i11;
                }
            }
        }
        LinkedHashMap linkedHashMap2 = new LinkedHashMap();
        for (cc.j jVar6 : (Iterable) a0Var.f27018a) {
            jh.j jVar7 = (jh.j) jVar6.f5588a;
            String str2 = (String) jVar6.f5589b;
            if (str2 != null) {
                String lowerCase2 = str2.length() == 0 ? str2 : str2.toLowerCase(Locale.getDefault());
                Object obj4 = linkedHashMap2.get(lowerCase2);
                Object obj5 = obj4;
                if (obj4 == null) {
                    jh.j jVar8 = new jh.j(null, ng.j.f29081f);
                    jVar8.k(str2);
                    arrayListJ.add(jVar8);
                    linkedHashMap2.put(lowerCase2, jVar8);
                    obj5 = jVar8;
                }
                jh.b0.a((jh.j) obj5, jVar7);
            }
        }
        ArrayList arrayList2 = new ArrayList();
        int size = arrayListJ.size();
        int i12 = 0;
        while (i12 < size) {
            Object obj6 = arrayListJ.get(i12);
            i12++;
            if (!((jh.j) obj6).f25968d.isEmpty()) {
                arrayList2.add(obj6);
            }
        }
        return arrayList2;
    }

    @Override // vg.x, og.m
    public final int J() {
        return 2;
    }

    @Override // vg.x
    public final List<String> N() {
        String[] strArr = xa.k.f36809a;
        return Arrays.asList(ah.a.f(89477053677568L, strArr), ah.a.f(89524298317824L, strArr), ah.a.f(89605902696448L, strArr), ah.a.f(89691802042368L, strArr));
    }

    @Override // vg.x
    public final int O() {
        return 1;
    }

    @Override // vg.x
    public final Uri R() {
        String[] strArr = xa.k.f36809a;
        ag.c0 c0VarA = ag.c0.a.a(4, ah.a.f(89786291322880L, strArr), null);
        ag.c0.c(c0VarA, ah.a.f(89837830930432L, strArr));
        ag.c0.c(c0VarA, ah.a.f(89876485636096L, strArr));
        String strF = ah.a.f(89889370537984L, strArr);
        og.a0.a aVar = this.f30064a;
        if (aVar == null) {
            aVar = null;
        }
        c0VarA.a(aVar.f29891f, strF);
        String strF2 = ah.a.f(89928025243648L, strArr);
        og.a0.a aVar2 = this.f30064a;
        if (aVar2 == null) {
            aVar2 = null;
        }
        c0VarA.a(aVar2.f29892g, strF2);
        String strF3 = ah.a.f(89966679949312L, strArr);
        og.a0.a aVar3 = this.f30064a;
        if (aVar3 == null) {
            aVar3 = null;
        }
        c0VarA.a(aVar3.f29891f, strF3);
        String strF4 = ah.a.f(89992449753088L, strArr);
        og.a0.a aVar4 = this.f30064a;
        c0VarA.a((aVar4 != null ? aVar4 : null).f29892g, strF4);
        return c0VarA.f570a.build();
    }

    /* JADX WARN: Code duplicated, block: B:16:0x0077  */
    @Override // vg.x
    public final boolean S(ng.e eVar, Map<fh.g.b, String> map) {
        String[] strArr = xa.k.f36809a;
        ah.a.f(90031104458752L, strArr);
        ah.a.f(90043989360640L, strArr);
        if (eVar.f29046d == null) {
            String lowerCase = eVar.f29045c;
            if (lowerCase.length() != 0) {
                Locale locale = Locale.getDefault();
                ah.a.f(90065464197120L, strArr);
                lowerCase = lowerCase.toLowerCase(locale);
                ah.a.f(90134183673856L, strArr);
            }
            if (xc.l.q(lowerCase, ah.a.f(90207198117888L, strArr), false)) {
                String str = eVar.f29045c;
                eVar.x(xc.n.j0(' ', str, str));
            } else {
                String lowerCase2 = eVar.f29045c;
                if (lowerCase2.length() != 0) {
                    Locale locale2 = Locale.getDefault();
                    ah.a.f(90232967921664L, strArr);
                    lowerCase2 = lowerCase2.toLowerCase(locale2);
                    ah.a.f(90301687398400L, strArr);
                }
                if (xc.l.q(lowerCase2, ah.a.f(90374701842432L, strArr), false)) {
                    String str2 = eVar.f29045c;
                    eVar.x(xc.n.j0(' ', str2, str2));
                }
            }
        }
        return super.S(eVar, map);
    }

    @Override // vg.x, og.m
    public final boolean n() {
        return true;
    }

    @Override // vg.x, og.m
    public final boolean t() {
        og.a0.a aVar = this.f30064a;
        if ((aVar != null ? aVar : null).f29891f == null) {
            return false;
        }
        if (aVar == null) {
            aVar = null;
        }
        return aVar.f29892g != null;
    }
}
