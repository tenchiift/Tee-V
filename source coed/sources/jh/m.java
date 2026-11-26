package jh;

import ag.h0;
import java.io.BufferedReader;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collection;
import java.util.EnumMap;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Set;

/* JADX INFO: loaded from: classes4.dex */
public final class m {
    public static ArrayList a(BufferedReader bufferedReader) throws IOException {
        ng.j jVar = ng.j.f29081f;
        final j jVar2 = new j(null, jVar);
        jVar2.k(b0.d());
        jVar2.f25971g = 559;
        jVar2.b("_bt", "root_vod");
        final j jVar3 = new j(null, jVar);
        jVar3.k(b0.c());
        jVar3.f25971g = 817;
        jVar3.b("_bt", "root_series");
        final fh.g gVar = new fh.g();
        final EnumMap enumMap = new EnumMap(fh.g.b.class);
        final fh.j jVar4 = new fh.j();
        final ArrayList arrayList = new ArrayList();
        final HashMap map = new HashMap();
        final HashMap map2 = new HashMap();
        nc.f.a(bufferedReader, new pc.l(gVar, enumMap, jVar2, jVar3, map, map2, arrayList, jVar4) { // from class: jh.l

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final /* synthetic */ EnumMap f25983a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final /* synthetic */ j f25984b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public final /* synthetic */ j f25985c;

            /* JADX INFO: renamed from: d, reason: collision with root package name */
            public final /* synthetic */ HashMap f25986d;

            /* JADX INFO: renamed from: e, reason: collision with root package name */
            public final /* synthetic */ HashMap f25987e;

            /* JADX INFO: renamed from: f, reason: collision with root package name */
            public final /* synthetic */ ArrayList f25988f;

            /* JADX INFO: renamed from: g, reason: collision with root package name */
            public final /* synthetic */ fh.j f25989g;

            {
                this.f25983a = enumMap;
                this.f25984b = jVar2;
                this.f25985c = jVar3;
                this.f25986d = map;
                this.f25987e = map2;
                this.f25988f = arrayList;
                this.f25989g = jVar4;
            }

            /* JADX WARN: Code duplicated, block: B:119:0x025d  */
            /* JADX WARN: Code duplicated, block: B:126:0x0283  */
            /* JADX WARN: Code duplicated, block: B:127:0x0290  */
            /* JADX WARN: Code duplicated, block: B:188:0x0291 A[SYNTHETIC] */
            /* JADX WARN: Multi-variable type inference failed */
            @Override // pc.l
            public final Object invoke(Object obj) {
                String strE0;
                cc.j jVar5;
                String str;
                int i10;
                int iIntValue;
                String str2;
                Object next;
                j jVar6;
                Object obj2;
                String string;
                Integer numN;
                Integer numN2;
                String str3 = (String) obj;
                if (xc.n.J(str3)) {
                    return cc.r.f5602a;
                }
                char cCharAt = str3.charAt(0);
                EnumMap enumMap2 = this.f25983a;
                if (cCharAt != '#') {
                    List<String> list = vg.z.f35769a;
                    if (!(list instanceof Collection) || !list.isEmpty()) {
                        Iterator<T> it = list.iterator();
                        while (it.hasNext()) {
                            if (xc.l.w(str3, (String) it.next(), false)) {
                                fh.g.b bVar = fh.g.b.f22925e;
                                CharSequence charSequence = (CharSequence) enumMap2.get(bVar);
                                if (charSequence == null || xc.n.J(charSequence)) {
                                    break;
                                    break;
                                }
                                if (xc.n.y(str3, "/movie/", false) || xc.n.y(str3, "/movies/", false)) {
                                    jVar5 = new cc.j(Boolean.TRUE, Boolean.FALSE);
                                } else if (xc.n.y(str3, "/series/", false)) {
                                    jVar5 = new cc.j(Boolean.FALSE, Boolean.TRUE);
                                } else {
                                    fh.g.b bVar2 = fh.g.b.f22941w;
                                    if (kotlin.jvm.internal.l.a(enumMap2.get(bVar2), "movie")) {
                                        jVar5 = new cc.j(Boolean.TRUE, Boolean.FALSE);
                                    } else if (kotlin.jvm.internal.l.a(enumMap2.get(bVar2), "series") || kotlin.jvm.internal.l.a(enumMap2.get(bVar2), "series")) {
                                        jVar5 = new cc.j(Boolean.FALSE, Boolean.TRUE);
                                    } else {
                                        Set<String> set = vg.z.f35772d;
                                        String[] strArr = xa.k.f36809a;
                                        String strI0 = xc.n.i0(str3, ah.a.f(12545599471616L, strArr));
                                        if (strI0 == null || (strE0 = xc.n.e0('.', strI0, strI0)) == null) {
                                            strE0 = null;
                                        } else if (strE0.length() != 0) {
                                            Locale locale = Locale.getDefault();
                                            ah.a.f(12554189406208L, strArr);
                                            strE0 = strE0.toLowerCase(locale);
                                            ah.a.f(12622908882944L, strArr);
                                        }
                                        jVar5 = new cc.j(Boolean.valueOf(dc.s.U(set, strE0)), Boolean.FALSE);
                                    }
                                }
                                boolean zBooleanValue = ((Boolean) jVar5.f5588a).booleanValue();
                                boolean zBooleanValue2 = ((Boolean) jVar5.f5589b).booleanValue();
                                if (!zBooleanValue && !zBooleanValue2) {
                                    enumMap2.clear();
                                    return cc.r.f5602a;
                                }
                                boolean z10 = enumMap2.get(fh.g.b.f22929i) != null;
                                String strE = h0.E((String) enumMap2.get(fh.g.b.f22927g));
                                String strE2 = h0.E((String) enumMap2.get(fh.g.b.f22932m));
                                String string2 = xc.n.l0((String) enumMap2.get(bVar)).toString();
                                int i11 = 5;
                                if (xc.n.Z(string2, '|') && string2.length() > 5 && string2.charAt(3) == '|') {
                                    string2 = xc.n.l0(string2.substring(4)).toString();
                                }
                                j jVar7 = this.f25984b;
                                j jVar8 = this.f25985c;
                                if (strE == null) {
                                    if (!zBooleanValue) {
                                        jVar7 = jVar8;
                                    }
                                } else if (zBooleanValue) {
                                    HashMap map3 = this.f25986d;
                                    jVar8 = (j) map3.get(strE);
                                    if (jVar8 == null) {
                                        jVar8 = new j(jVar7, ng.j.f29081f);
                                        jVar8.k(strE);
                                        if (z10) {
                                            jVar8.f25978o = Boolean.TRUE;
                                        }
                                        jVar7.f25968d.add(jVar8);
                                        map3.put(strE, jVar8);
                                    }
                                    jVar7 = jVar8;
                                } else {
                                    HashMap map4 = this.f25987e;
                                    jVar7 = (j) map4.get(strE);
                                    if (jVar7 == null) {
                                        jVar7 = new j(jVar8, ng.j.f29081f);
                                        jVar7.k(strE);
                                        if (z10) {
                                            jVar7.f25978o = Boolean.TRUE;
                                        }
                                        jVar8.f25968d.add(jVar7);
                                        map4.put(strE, jVar7);
                                    }
                                }
                                ag.y<j> yVar = jVar7.f25968d;
                                if (zBooleanValue2) {
                                    String str4 = (String) enumMap2.get(fh.g.b.Q);
                                    int iIntValue2 = (str4 == null || (numN2 = xc.k.n(10, str4)) == null) ? 0 : numN2.intValue();
                                    String str5 = (String) enumMap2.get(fh.g.b.R);
                                    iIntValue = (str5 == null || (numN = xc.k.n(10, str5)) == null) ? 0 : numN.intValue();
                                    if (iIntValue2 == 0 && iIntValue == 0) {
                                        ArrayList arrayList2 = this.f25988f;
                                        androidx.lifecycle.s.s(string2, arrayList2);
                                        int size = arrayList2.size();
                                        int i12 = 0;
                                        while (i12 < size) {
                                            Object obj3 = arrayList2.get(i12);
                                            i12++;
                                            String str6 = (String) obj3;
                                            int length = str6.length();
                                            String str7 = str3;
                                            if (2 <= length && length < i11 && androidx.lifecycle.s.l(str6.substring(1))) {
                                                char cCharAt2 = str6.charAt(0);
                                                if (cCharAt2 == 'E') {
                                                    iIntValue = Integer.parseInt(str6.substring(1));
                                                    if (iIntValue > 0) {
                                                        string = xc.n.l0(xc.l.t(string2, str6, "", false)).toString();
                                                        string2 = string;
                                                    }
                                                } else {
                                                    if (cCharAt2 != 'S') {
                                                        if (cCharAt2 == 'e') {
                                                            iIntValue = Integer.parseInt(str6.substring(1));
                                                            if (iIntValue > 0) {
                                                                string = xc.n.l0(xc.l.t(string2, str6, "", false)).toString();
                                                                string2 = string;
                                                            }
                                                        } else if (cCharAt2 != 's') {
                                                        }
                                                    }
                                                    iIntValue2 = Integer.parseInt(str6.substring(1));
                                                    if (iIntValue2 > 0) {
                                                        string = xc.n.l0(xc.l.t(string2, str6, "", false)).toString();
                                                        string2 = string;
                                                    }
                                                }
                                            }
                                            str3 = str7;
                                            i11 = 5;
                                        }
                                    }
                                    str = str3;
                                    String str8 = (String) enumMap2.get(fh.g.b.O);
                                    String str9 = (String) enumMap2.get(fh.g.b.P);
                                    if (str9 == null) {
                                        str9 = string2;
                                    }
                                    if (str8 != null) {
                                        Iterator it2 = yVar.iterator();
                                        while (true) {
                                            ag.y.a aVar = (ag.y.a) it2;
                                            if (!aVar.hasNext()) {
                                                obj2 = null;
                                                break;
                                            }
                                            Object next2 = aVar.next();
                                            if (kotlin.jvm.internal.l.a(((j) next2).f25976m, str8)) {
                                                obj2 = next2;
                                                break;
                                            }
                                        }
                                        jVar6 = (j) obj2;
                                        if (jVar6 == null) {
                                            jVar6 = new j(jVar7, ng.j.f29081f);
                                            jVar6.k(str9);
                                            jVar6.f25976m = str8;
                                            jVar6.f25967c.f22882p = strE2;
                                            yVar.add(jVar6);
                                        }
                                    } else {
                                        Iterator it3 = yVar.iterator();
                                        do {
                                            ag.y.a aVar2 = (ag.y.a) it3;
                                            if (!aVar2.hasNext()) {
                                                next = null;
                                                break;
                                            }
                                            next = aVar2.next();
                                        } while (!kotlin.jvm.internal.l.a(((j) next).f25967c.f22868a, string2));
                                        jVar6 = (j) next;
                                        if (jVar6 == null) {
                                            j jVar9 = new j(jVar7, ng.j.f29081f);
                                            jVar9.k(string2);
                                            jVar9.f25967c.f22882p = strE2;
                                            yVar.add(jVar9);
                                            jVar7 = jVar9;
                                        }
                                        if (enumMap2.get(fh.g.b.P) != null && !kotlin.jvm.internal.l.a(jVar7.f25967c.f22868a, str9)) {
                                            jVar7.k(str9);
                                        }
                                        i10 = iIntValue2;
                                    }
                                    jVar7 = jVar6;
                                    if (enumMap2.get(fh.g.b.P) != null) {
                                        jVar7.k(str9);
                                    }
                                    i10 = iIntValue2;
                                } else {
                                    str = str3;
                                    i10 = 0;
                                    iIntValue = 0;
                                }
                                j jVar10 = new j(jVar7, ng.j.f29082g);
                                jVar10.k(string2);
                                this.f25989g.c(jVar10.f25967c, 0);
                                fg.c cVar = jVar10.f25967c;
                                cVar.j = i10;
                                cVar.f22877k = iIntValue;
                                cVar.f22882p = strE2;
                                jVar10.j = xc.n.l0(str).toString();
                                if (z10) {
                                    jVar10.f25978o = Boolean.TRUE;
                                }
                                for (fh.g.b bVar3 : fh.g.b.W) {
                                    if (bVar3.f22947c != null && (str2 = (String) enumMap2.get(bVar3)) != null) {
                                        jVar10.b(bVar3.f22947c, str2);
                                    }
                                }
                                String str10 = (String) enumMap2.get(fh.g.b.S);
                                if (str10 != null) {
                                    jVar10.f25967c.f22885s = str10;
                                }
                                String str11 = (String) enumMap2.get(fh.g.b.T);
                                if (str11 != null) {
                                    jVar10.f25967c.f22886t = str11;
                                }
                                jVar7.f25968d.add(jVar10);
                                enumMap2.clear();
                                break;
                            }
                        }
                    }
                } else {
                    fh.g.a(str3, enumMap2);
                }
                return cc.r.f5602a;
            }
        });
        int i10 = 0;
        ArrayList arrayListF = dc.l.F(jVar2, jVar3);
        ArrayList arrayList2 = new ArrayList();
        int size = arrayListF.size();
        while (i10 < size) {
            Object obj = arrayListF.get(i10);
            i10++;
            if (!((j) obj).f25968d.isEmpty()) {
                arrayList2.add(obj);
            }
        }
        return arrayList2;
    }
}
