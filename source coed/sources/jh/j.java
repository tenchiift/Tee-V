package jh;

import ah.s4;
import com.applovin.impl.v8;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.Locale;
import java.util.Set;
import oh.u3;
import vh.j1;

/* JADX INFO: loaded from: classes4.dex */
public final class j implements Comparable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public j f25965a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public ng.j f25966b;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f25969e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f25970f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public transient Integer f25971g;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public String f25973i;
    public String j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Integer f25974k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public transient String f25975l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public String f25976m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f25977n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public Boolean f25978o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public HashMap f25979p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f25980q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f25981r;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public fg.c f25967c = new fg.c();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final ag.y<j> f25968d = new ag.y();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public long f25972h = Long.MAX_VALUE;

    public j(j jVar, ng.j jVar2) {
        this.f25965a = jVar;
        this.f25966b = jVar2;
    }

    public final String a(String str) {
        HashMap map = this.f25979p;
        if (map != null) {
            return (String) map.get(str);
        }
        return null;
    }

    public final void b(String str, String str2) {
        if ((str2 == null || xc.n.J(str2)) && this.f25979p == null) {
            return;
        }
        if (this.f25979p == null) {
            this.f25979p = new HashMap();
        }
        if (str2 == null || xc.n.J(str2)) {
            HashMap map = this.f25979p;
            if (map != null) {
                return;
            }
            return;
        }
        HashMap map2 = this.f25979p;
        if (map2 != null) {
        }
    }

    public final j c(j jVar) {
        j jVar2 = new j(jVar, this.f25966b);
        jVar2.f25967c = this.f25967c;
        jVar2.f25969e = this.f25969e;
        jVar2.f25970f = this.f25970f;
        jVar2.f25971g = this.f25971g;
        jVar2.j = this.j;
        jVar2.f25974k = this.f25974k;
        jVar2.f25975l = this.f25975l;
        jVar2.f25976m = this.f25976m;
        jVar2.f25972h = this.f25972h;
        jVar2.f25979p = this.f25979p;
        return jVar2;
    }

    @Override // java.lang.Comparable
    public final int compareTo(Object obj) {
        return vh.c0.b(this, obj);
    }

    public final String d() {
        LinkedList linkedListL = l();
        ArrayList arrayList = new ArrayList(dc.m.O(linkedListL));
        Iterator it = linkedListL.iterator();
        while (it.hasNext()) {
            arrayList.add(((j) it.next()).f25967c.f22868a);
        }
        return dc.s.h0(dc.s.m0(arrayList, this.f25967c.f22868a), "/", null, null, null, 62);
    }

    public final fg.c e() {
        return this.f25967c;
    }

    public final int f() {
        ng.j jVar = this.f25966b;
        if (jVar == ng.j.f29083h) {
            return 337;
        }
        if (jVar == ng.j.f29079d || jVar == ng.j.f29080e) {
            return 2158;
        }
        if (jVar == ng.j.f29084i) {
            return 75;
        }
        if (jVar == ng.j.j) {
            return 1229;
        }
        if (jVar == ng.j.f29089o) {
            return 1805;
        }
        if (jVar == ng.j.f29085k) {
            return 1723;
        }
        if (jVar == ng.j.f29086l) {
            return 455;
        }
        if (jVar == ng.j.f29087m) {
            return 571;
        }
        if (jVar == ng.j.f29088n) {
            return 1182;
        }
        Integer num = this.f25971g;
        if (num != null) {
            return num.intValue();
        }
        return this.f25968d.isEmpty() ? 559 : 817;
    }

    public final String g() {
        return this.j;
    }

    public final boolean h() {
        ng.j jVar;
        return !this.f25968d.isEmpty() || (jVar = this.f25966b) == ng.j.f29079d || jVar.f29091a;
    }

    /* JADX WARN: Code duplicated, block: B:104:0x024f  */
    /* JADX WARN: Code duplicated, block: B:106:0x0257  */
    /* JADX WARN: Code duplicated, block: B:35:0x00da  */
    /* JADX WARN: Code duplicated, block: B:37:0x00df  */
    /* JADX WARN: Code duplicated, block: B:39:0x00e7  */
    /* JADX WARN: Code duplicated, block: B:48:0x011c  */
    /* JADX WARN: Code duplicated, block: B:50:0x0123  */
    /* JADX WARN: Code duplicated, block: B:61:0x0173  */
    /* JADX WARN: Code duplicated, block: B:63:0x017b  */
    /* JADX WARN: Code duplicated, block: B:84:0x0206 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:85:0x0208  */
    /* JADX WARN: Code duplicated, block: B:93:0x0225  */
    /* JADX WARN: Code duplicated, block: B:98:0x023b A[ADDED_TO_REGION] */
    public final void i(Set<String> set) {
        int iT;
        String strReplace = this.f25967c.f22868a.replace('.', ' ').replace('_', ' ').replace('-', '_');
        StringBuilder sb2 = new StringBuilder(50);
        StringBuilder sb3 = new StringBuilder(50);
        ArrayList arrayList = new ArrayList(5);
        androidx.lifecycle.s.q(strReplace, arrayList);
        ArrayList arrayList2 = new ArrayList();
        androidx.lifecycle.s.s((String) arrayList.get(0), arrayList2);
        int size = arrayList2.size();
        boolean z10 = false;
        for (int i10 = 0; i10 < size; i10++) {
            String str = (String) arrayList2.get(i10);
            if (!set.contains(str.length() == 0 ? str : str.toLowerCase(Locale.getDefault()))) {
                int length = str.length();
                if (4 <= length && length < 6 && dc.k.t(k.f25982a, xc.o.p0(str))) {
                    String strR0 = xc.o.r0(str.length() - 1, str);
                    int i11 = 0;
                    while (true) {
                        if (i11 < strR0.length()) {
                            char cCharAt = strR0.charAt(i11);
                            if ('0' <= cCharAt && cCharAt < ':') {
                                i11++;
                            } else if (str.length() != 3) {
                                if (str.length() != 3) {
                                    if (str.length() != 6) {
                                        if (str.length() != 9) {
                                            if (i10 > 0) {
                                                iT = androidx.lifecycle.s.t(0, str);
                                                boolean z11 = j1.f35898a;
                                                if (iT < 1950) {
                                                }
                                            }
                                            if (sb2.length() > 0) {
                                                if (sb2.length() > 0) {
                                                    sb2.append(' ');
                                                }
                                                sb2.append(str);
                                            } else {
                                                if (sb2.length() > 0) {
                                                    sb2.append(' ');
                                                }
                                                sb2.append(str);
                                            }
                                        } else {
                                            if (i10 > 0) {
                                                iT = androidx.lifecycle.s.t(0, str);
                                                boolean z12 = j1.f35898a;
                                                if (iT < 1950) {
                                                }
                                            }
                                            if (sb2.length() > 0) {
                                                if (sb2.length() > 0) {
                                                    sb2.append(' ');
                                                }
                                                sb2.append(str);
                                            } else {
                                                if (sb2.length() > 0) {
                                                    sb2.append(' ');
                                                }
                                                sb2.append(str);
                                            }
                                        }
                                    } else if (str.length() != 9) {
                                        if (i10 > 0) {
                                            iT = androidx.lifecycle.s.t(0, str);
                                            boolean z13 = j1.f35898a;
                                            if (iT < 1950) {
                                            }
                                        }
                                        if (sb2.length() > 0) {
                                            if (sb2.length() > 0) {
                                                sb2.append(' ');
                                            }
                                            sb2.append(str);
                                        } else {
                                            if (sb2.length() > 0) {
                                                sb2.append(' ');
                                            }
                                            sb2.append(str);
                                        }
                                    } else {
                                        if (i10 > 0) {
                                            iT = androidx.lifecycle.s.t(0, str);
                                            boolean z14 = j1.f35898a;
                                            if (iT < 1950) {
                                            }
                                        }
                                        if (sb2.length() > 0) {
                                            if (sb2.length() > 0) {
                                                sb2.append(' ');
                                            }
                                            sb2.append(str);
                                        } else {
                                            if (sb2.length() > 0) {
                                                sb2.append(' ');
                                            }
                                            sb2.append(str);
                                        }
                                    }
                                } else if (str.length() != 6) {
                                    if (str.length() != 9) {
                                        if (i10 > 0) {
                                            iT = androidx.lifecycle.s.t(0, str);
                                            boolean z15 = j1.f35898a;
                                            if (iT < 1950) {
                                            }
                                        }
                                        if (sb2.length() > 0) {
                                            if (sb2.length() > 0) {
                                                sb2.append(' ');
                                            }
                                            sb2.append(str);
                                        } else {
                                            if (sb2.length() > 0) {
                                                sb2.append(' ');
                                            }
                                            sb2.append(str);
                                        }
                                    } else {
                                        if (i10 > 0) {
                                            iT = androidx.lifecycle.s.t(0, str);
                                            boolean z16 = j1.f35898a;
                                            if (iT < 1950) {
                                            }
                                        }
                                        if (sb2.length() > 0) {
                                            if (sb2.length() > 0) {
                                                sb2.append(' ');
                                            }
                                            sb2.append(str);
                                        } else {
                                            if (sb2.length() > 0) {
                                                sb2.append(' ');
                                            }
                                            sb2.append(str);
                                        }
                                    }
                                } else if (str.length() != 9) {
                                    if (i10 > 0) {
                                        iT = androidx.lifecycle.s.t(0, str);
                                        boolean z17 = j1.f35898a;
                                        if (iT < 1950) {
                                        }
                                    }
                                    if (sb2.length() > 0) {
                                        if (sb2.length() > 0) {
                                            sb2.append(' ');
                                        }
                                        sb2.append(str);
                                    } else {
                                        if (sb2.length() > 0) {
                                            sb2.append(' ');
                                        }
                                        sb2.append(str);
                                    }
                                } else {
                                    if (i10 > 0) {
                                        iT = androidx.lifecycle.s.t(0, str);
                                        boolean z18 = j1.f35898a;
                                        if (iT < 1950) {
                                        }
                                    }
                                    if (sb2.length() > 0) {
                                        if (sb2.length() > 0) {
                                            sb2.append(' ');
                                        }
                                        sb2.append(str);
                                    } else {
                                        if (sb2.length() > 0) {
                                            sb2.append(' ');
                                        }
                                        sb2.append(str);
                                    }
                                }
                            } else if (str.length() != 3) {
                                if (str.length() != 6) {
                                    if (str.length() != 9) {
                                        if (i10 > 0) {
                                            iT = androidx.lifecycle.s.t(0, str);
                                            boolean z19 = j1.f35898a;
                                            if (iT < 1950) {
                                            }
                                        }
                                        if (sb2.length() > 0) {
                                            if (sb2.length() > 0) {
                                                sb2.append(' ');
                                            }
                                            sb2.append(str);
                                        } else {
                                            if (sb2.length() > 0) {
                                                sb2.append(' ');
                                            }
                                            sb2.append(str);
                                        }
                                    } else {
                                        if (i10 > 0) {
                                            iT = androidx.lifecycle.s.t(0, str);
                                            boolean z110 = j1.f35898a;
                                            if (iT < 1950) {
                                            }
                                        }
                                        if (sb2.length() > 0) {
                                            if (sb2.length() > 0) {
                                                sb2.append(' ');
                                            }
                                            sb2.append(str);
                                        } else {
                                            if (sb2.length() > 0) {
                                                sb2.append(' ');
                                            }
                                            sb2.append(str);
                                        }
                                    }
                                } else if (str.length() != 9) {
                                    if (i10 > 0) {
                                        iT = androidx.lifecycle.s.t(0, str);
                                        boolean z111 = j1.f35898a;
                                        if (iT < 1950) {
                                        }
                                    }
                                    if (sb2.length() > 0) {
                                        if (sb2.length() > 0) {
                                            sb2.append(' ');
                                        }
                                        sb2.append(str);
                                    } else {
                                        if (sb2.length() > 0) {
                                            sb2.append(' ');
                                        }
                                        sb2.append(str);
                                    }
                                } else {
                                    if (i10 > 0) {
                                        iT = androidx.lifecycle.s.t(0, str);
                                        boolean z112 = j1.f35898a;
                                        if (iT < 1950) {
                                        }
                                    }
                                    if (sb2.length() > 0) {
                                        if (sb2.length() > 0) {
                                            sb2.append(' ');
                                        }
                                        sb2.append(str);
                                    } else {
                                        if (sb2.length() > 0) {
                                            sb2.append(' ');
                                        }
                                        sb2.append(str);
                                    }
                                }
                            } else if (str.length() != 6) {
                                if (str.length() != 9) {
                                    if (i10 > 0) {
                                        iT = androidx.lifecycle.s.t(0, str);
                                        boolean z113 = j1.f35898a;
                                        if (iT < 1950) {
                                        }
                                    }
                                    if (sb2.length() > 0) {
                                        if (sb2.length() > 0) {
                                            sb2.append(' ');
                                        }
                                        sb2.append(str);
                                    } else {
                                        if (sb2.length() > 0) {
                                            sb2.append(' ');
                                        }
                                        sb2.append(str);
                                    }
                                } else {
                                    if (i10 > 0) {
                                        iT = androidx.lifecycle.s.t(0, str);
                                        boolean z114 = j1.f35898a;
                                        if (iT < 1950) {
                                        }
                                    }
                                    if (sb2.length() > 0) {
                                        if (sb2.length() > 0) {
                                            sb2.append(' ');
                                        }
                                        sb2.append(str);
                                    } else {
                                        if (sb2.length() > 0) {
                                            sb2.append(' ');
                                        }
                                        sb2.append(str);
                                    }
                                }
                            } else if (str.length() != 9) {
                                if (i10 > 0) {
                                    iT = androidx.lifecycle.s.t(0, str);
                                    boolean z115 = j1.f35898a;
                                    if (iT < 1950) {
                                    }
                                }
                                if (sb2.length() > 0) {
                                    if (sb2.length() > 0) {
                                        sb2.append(' ');
                                    }
                                    sb2.append(str);
                                } else {
                                    if (sb2.length() > 0) {
                                        sb2.append(' ');
                                    }
                                    sb2.append(str);
                                }
                            } else {
                                if (i10 > 0) {
                                    iT = androidx.lifecycle.s.t(0, str);
                                    boolean z116 = j1.f35898a;
                                    if (iT < 1950) {
                                    }
                                }
                                if (sb2.length() > 0) {
                                    if (sb2.length() > 0) {
                                        sb2.append(' ');
                                    }
                                    sb2.append(str);
                                } else {
                                    if (sb2.length() > 0) {
                                        sb2.append(' ');
                                    }
                                    sb2.append(str);
                                }
                            }
                        }
                    }
                } else if (str.length() != 3 && Character.toLowerCase(str.charAt(0)) == 's' && androidx.lifecycle.s.m(str.charAt(1)) && androidx.lifecycle.s.m(str.charAt(2))) {
                    fg.c cVar = this.f25967c;
                    String strSubstring = str.substring(1, str.length());
                    String str2 = this.f25967c.f22868a;
                    cVar.j = androidx.lifecycle.s.t(0, strSubstring);
                    if (i10 > 0) {
                        z10 = true;
                    }
                } else if (str.length() != 3 && Character.toLowerCase(str.charAt(0)) == 'e' && androidx.lifecycle.s.m(str.charAt(1)) && androidx.lifecycle.s.m(str.charAt(2))) {
                    fg.c cVar2 = this.f25967c;
                    String strSubstring2 = str.substring(1, str.length());
                    String str3 = this.f25967c.f22868a;
                    cVar2.f22877k = androidx.lifecycle.s.t(0, strSubstring2);
                    if (i10 > 0) {
                        z10 = true;
                    }
                } else if (str.length() != 6 && Character.toLowerCase(str.charAt(0)) == 's' && Character.toLowerCase(str.charAt(3)) == 'e' && androidx.lifecycle.s.m(str.charAt(1)) && androidx.lifecycle.s.m(str.charAt(4))) {
                    fg.c cVar3 = this.f25967c;
                    String strSubstring3 = str.substring(1, 3);
                    String str4 = this.f25967c.f22868a;
                    cVar3.j = androidx.lifecycle.s.t(0, strSubstring3);
                    fg.c cVar4 = this.f25967c;
                    String strSubstring4 = str.substring(4, 6);
                    String str5 = this.f25967c.f22868a;
                    cVar4.f22877k = androidx.lifecycle.s.t(0, strSubstring4);
                    if (i10 > 0) {
                        z10 = true;
                    }
                } else if (str.length() != 9 && str.charAt(0) == 's' && str.charAt(3) == 'e' && str.charAt(6) == 'e' && androidx.lifecycle.s.m(str.charAt(1)) && androidx.lifecycle.s.m(str.charAt(2)) && androidx.lifecycle.s.m(str.charAt(4)) && androidx.lifecycle.s.m(str.charAt(5)) && androidx.lifecycle.s.m(str.charAt(7)) && androidx.lifecycle.s.m(str.charAt(8))) {
                    fg.c cVar5 = this.f25967c;
                    String strSubstring5 = str.substring(1, 3);
                    String str6 = this.f25967c.f22868a;
                    cVar5.j = androidx.lifecycle.s.t(0, strSubstring5);
                    fg.c cVar6 = this.f25967c;
                    String strSubstring6 = str.substring(4, 6);
                    String str7 = this.f25967c.f22868a;
                    cVar6.f22877k = androidx.lifecycle.s.t(0, strSubstring6);
                    fg.c cVar7 = this.f25967c;
                    cVar7.f22878l = a9.a.d(cVar7.f22878l, str.substring(3));
                    if (i10 > 0) {
                        z10 = true;
                    }
                } else {
                    if (i10 > 0 && sb2.length() > 0 && str.length() == 4 && androidx.lifecycle.s.l(str)) {
                        iT = androidx.lifecycle.s.t(0, str);
                        boolean z117 = j1.f35898a;
                        if (iT < 1950 && iT <= Calendar.getInstance().get(1)) {
                            this.f25967c.f22873f = iT;
                        }
                    }
                    if (sb2.length() > 0 || !z10) {
                        if (sb2.length() > 0) {
                            sb2.append(' ');
                        }
                        sb2.append(str);
                    } else {
                        if (sb3.length() > 0) {
                            sb3.append(' ');
                        }
                        sb3.append(str);
                    }
                }
            }
        }
        int size2 = arrayList.size();
        for (int i12 = 1; i12 < size2; i12++) {
            String str8 = (String) arrayList.get(i12);
            if (str8.length() == 4 && androidx.lifecycle.s.l(str8)) {
                int iT2 = androidx.lifecycle.s.t(0, str8);
                boolean z20 = j1.f35898a;
                if (iT2 >= 1950 && iT2 <= Calendar.getInstance().get(1)) {
                    this.f25967c.f22873f = iT2;
                }
            }
        }
        this.f25967c.f22868a = sb2.toString();
        if (sb3.length() > 0) {
            this.f25967c.f22878l = sb3.toString();
        }
    }

    public final void j(j jVar) {
        this.f25965a = jVar;
    }

    public final void k(String str) {
        this.f25967c.f22868a = str;
        ng.j jVar = this.f25966b;
        if ((jVar == ng.j.f29081f || jVar == ng.j.f29079d) && this.f25978o == null) {
            ng.d dVarB = ng.d.a.b(ng.d.f29025f, str);
            this.f25978o = Boolean.valueOf((dVarB != null ? dVarB.f29038a : null) == og.i.Adult);
        }
    }

    public final LinkedList l() {
        LinkedList linkedList = new LinkedList();
        u3.c(this.f25965a, new dc.a(linkedList, 1));
        return linkedList;
    }

    public final String toString() {
        LinkedList linkedList = new LinkedList();
        u3.c(this.f25965a, new s4(linkedList, 2));
        ng.j jVar = this.f25966b;
        String strH0 = dc.s.h0(linkedList, "/", null, null, null, 62);
        String str = this.f25967c.f22868a;
        String strC = this.j;
        if (strC == null) {
            strC = v8.c(this.f25968d.f624b, " children");
        }
        StringBuilder sb2 = new StringBuilder("Vod");
        sb2.append(jVar);
        sb2.append(" ");
        sb2.append(strH0);
        sb2.append("/");
        return androidx.appcompat.app.q.c(sb2, str, " - ", strC);
    }
}
