package jh;

import ag.h0;
import java.io.BufferedReader;
import java.util.Collection;
import java.util.EnumMap;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes4.dex */
public final class n {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final BufferedReader f25990a;

    public n(BufferedReader bufferedReader) {
        this.f25990a = bufferedReader;
    }

    public static void a(j jVar, j jVar2, String str, String str2) {
        j jVar3;
        ag.y<j> yVar = jVar.f25968d;
        fg.c cVar = jVar2.f25967c;
        if (cVar.j <= 0 && cVar.f22877k <= 0 && str == null) {
            jVar2.f25965a = jVar;
            yVar.add(jVar2);
            return;
        }
        Object obj = null;
        if (str != null) {
            Iterator it = yVar.iterator();
            while (true) {
                ag.y.a aVar = (ag.y.a) it;
                if (!aVar.hasNext()) {
                    break;
                }
                Object next = aVar.next();
                if (kotlin.jvm.internal.l.a(((j) next).f25976m, str)) {
                    obj = next;
                    break;
                }
            }
            jVar3 = (j) obj;
            if (jVar3 == null) {
                jVar3 = new j(jVar, ng.j.f29081f);
                jVar3.k(str2 == null ? jVar2.f25967c.f22868a : str2);
                jVar3.f25976m = str;
                yVar.add(jVar3);
            }
        } else {
            Iterator it2 = yVar.iterator();
            while (true) {
                ag.y.a aVar2 = (ag.y.a) it2;
                if (!aVar2.hasNext()) {
                    break;
                }
                Object next2 = aVar2.next();
                if (kotlin.jvm.internal.l.a(((j) next2).f25967c.f22868a, jVar2.f25967c.f22868a)) {
                    obj = next2;
                    break;
                }
            }
            jVar3 = (j) obj;
            if (jVar3 == null) {
                jVar3 = new j(jVar, ng.j.f29081f);
                jVar3.k(jVar2.f25967c.f22868a);
                yVar.add(jVar3);
            }
        }
        if (str2 != null && !kotlin.jvm.internal.l.a(jVar3.f25967c.f22868a, str2)) {
            jVar3.k(str2);
        }
        jVar2.f25965a = jVar3;
        jVar3.f25968d.add(jVar2);
    }

    public final List<j> b() {
        Collection collectionValues;
        String str;
        Integer numN;
        Integer numN2;
        j jVar = new j(null, ng.j.f29081f);
        cc.n nVar = fh.g.f22922a;
        fh.h hVar = new fh.h(this.f25990a, null);
        EnumMap enumMap = new EnumMap(fh.g.b.class);
        fh.j jVar2 = new fh.j();
        wc.i iVarI = ag.w.i(hVar);
        HashMap map = null;
        while (iVarI.hasNext()) {
            String str2 = (String) iVarI.next();
            if (!xc.n.J(str2)) {
                if (str2.charAt(0) == '#') {
                    fh.g.a(str2, enumMap);
                } else {
                    List<String> list = vg.z.f35769a;
                    if (!(list instanceof Collection) || !list.isEmpty()) {
                        Iterator<T> it = list.iterator();
                        while (it.hasNext()) {
                            if (xc.l.w(str2, (String) it.next(), false)) {
                                fh.g.b bVar = fh.g.b.f22925e;
                                CharSequence charSequence = (CharSequence) enumMap.get(bVar);
                                if (charSequence != null && !xc.n.J(charSequence)) {
                                    boolean z10 = "playlist".equals(enumMap.get(fh.g.b.u)) || "playlist".equals(enumMap.get(fh.g.b.f22941w));
                                    j jVar3 = new j(null, z10 ? ng.j.f29081f : ng.j.f29082g);
                                    jVar3.k(xc.n.l0((String) enumMap.get(bVar)).toString());
                                    jVar2.c(jVar3.f25967c, 0);
                                    String strE = h0.E((String) enumMap.get(fh.g.b.f22932m));
                                    if (strE != null) {
                                        jVar3.f25967c.f22882p = strE;
                                    }
                                    if (z10) {
                                        jVar3.f25966b = ng.j.f29079d;
                                        jVar3.f25975l = xc.n.l0(str2).toString();
                                    } else {
                                        jVar3.j = xc.n.l0(str2).toString();
                                        String str3 = (String) enumMap.get(fh.g.b.Q);
                                        if (str3 != null && (numN2 = xc.k.n(10, str3)) != null) {
                                            jVar3.f25967c.j = numN2.intValue();
                                        }
                                        String str4 = (String) enumMap.get(fh.g.b.R);
                                        if (str4 != null && (numN = xc.k.n(10, str4)) != null) {
                                            jVar3.f25967c.f22877k = numN.intValue();
                                        }
                                        for (fh.g.b bVar2 : fh.g.b.W) {
                                            if (bVar2.f22947c != null && (str = (String) enumMap.get(bVar2)) != null) {
                                                jVar3.b(bVar2.f22947c, str);
                                            }
                                        }
                                        String str5 = (String) enumMap.get(fh.g.b.S);
                                        if (str5 != null) {
                                            jVar3.f25967c.f22885s = str5;
                                        }
                                        String str6 = (String) enumMap.get(fh.g.b.T);
                                        if (str6 != null) {
                                            jVar3.f25967c.f22886t = str6;
                                        }
                                        String str7 = (String) enumMap.get(fh.g.b.O);
                                        String str8 = (String) enumMap.get(fh.g.b.P);
                                        fh.g.b bVar3 = fh.g.b.f22927g;
                                        if (enumMap.get(bVar3) != null) {
                                            if (map == null) {
                                                map = new HashMap();
                                            }
                                            String str9 = (String) enumMap.get(bVar3);
                                            j jVar4 = (j) map.get(str9);
                                            if (jVar4 == null) {
                                                jVar4 = new j(null, ng.j.f29081f);
                                                jVar4.k(str9);
                                                map.put(str9, jVar4);
                                            }
                                            a(jVar4, jVar3, str7, str8);
                                        } else {
                                            a(jVar, jVar3, str7, str8);
                                        }
                                    }
                                    enumMap.clear();
                                    break;
                                }
                                break;
                            }
                        }
                    }
                }
            }
        }
        if (map == null || (collectionValues = map.values()) == null) {
            collectionValues = dc.u.f21755a;
        }
        ag.y<j> yVar = jVar.f25968d;
        yVar.addAll(collectionValues);
        Iterator it2 = yVar.iterator();
        while (true) {
            ag.y.a aVar = (ag.y.a) it2;
            if (!aVar.hasNext()) {
                return dc.s.x0(yVar);
            }
            j jVar5 = (j) aVar.next();
            jVar5.f25969e = jVar.f25969e;
            jVar5.f25965a = jVar;
        }
    }
}
