package hh;

import ah.j3;
import ah.m0;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.metadata.LocalChannelInfo;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.io.BufferedReader;
import java.net.SocketTimeoutException;
import java.util.AbstractMap;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ConcurrentSkipListSet;
import java.util.concurrent.CopyOnWriteArrayList;
import javax.xml.stream.XMLStreamException;
import kg.g3;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;
import studio.scillarium.ottnavigator.R;
import vh.h1;
import vh.j1;

/* JADX INFO: loaded from: classes4.dex */
public final class g0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final o f24047a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final o.a f24048b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final m.a f24049c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final z f24050d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final pc.q<String, List<String>, String, cc.r> f24051e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final pc.r<String, Long, Long, String, cc.r> f24052f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final cc.n f24053g = new cc.n(new ag.d(4));

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final cc.n f24054h = new cc.n(new ah.l(2));

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final cc.n f24055i = new cc.n(new m0(5));
    public final ArrayList<String> j = new ArrayList<>();

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ArrayList<String> f24056k = new ArrayList<>();

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final ArrayList<String> f24057l = new ArrayList<>();

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final ArrayList<String> f24058m = new ArrayList<>();

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final ArrayList<String> f24059n = new ArrayList<>();

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final ArrayList<ng.e> f24060o = new ArrayList<>();

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final ih.a f24061p = new ih.a();

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public long f24062q = -1;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public long f24063r = -1;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public long f24064s = -1;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public long f24065t = -1;
    public final a u = new a();

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final int f24066v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public final String f24067w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public Object f24068x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final boolean f24069y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final HashMap<String, Set<String>> f24070z;

    public final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public String f24071a = "";

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final HashMap<ng.e, ArrayList<fg.c>> f24072b = new HashMap<>();

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f24073c;

        public a() {
        }

        public final void a(String str, Map<ng.e, ? extends fg.c> map) {
            if (!this.f24071a.equals(str) || this.f24073c >= 1000) {
                b();
            }
            this.f24071a = str;
            for (Map.Entry<ng.e, ? extends fg.c> entry : map.entrySet()) {
                ng.e key = entry.getKey();
                fg.c value = entry.getValue();
                HashMap<ng.e, ArrayList<fg.c>> map2 = this.f24072b;
                ArrayList<fg.c> arrayList = map2.get(key);
                if (arrayList == null) {
                    arrayList = new ArrayList<>();
                    map2.put(key, arrayList);
                }
                arrayList.add(value);
                this.f24073c++;
            }
        }

        public final void b() {
            HashMap<ng.e, ArrayList<fg.c>> map = this.f24072b;
            for (Map.Entry<ng.e, ArrayList<fg.c>> entry : map.entrySet()) {
                ng.e key = entry.getKey();
                g0.this.f24049c.a(entry.getValue(), key);
            }
            map.clear();
            this.f24073c = 0;
        }
    }

    public g0(o oVar, o.a aVar, m.a aVar2, z zVar, q qVar, r rVar) {
        this.f24047a = oVar;
        this.f24048b = aVar;
        this.f24049c = aVar2;
        this.f24050d = zVar;
        this.f24051e = qVar;
        this.f24052f = rVar;
        zVar.getClass();
        this.f24066v = (int) g3.J0.t(true);
        this.f24067w = String.valueOf(zVar.f24149a);
        this.f24068x = dc.u.f21755a;
        this.f24069y = kg.a.f26505m;
        this.f24070z = new HashMap<>();
    }

    public static List f(ArrayList arrayList, List list) {
        if (!arrayList.isEmpty()) {
            return new ArrayList(arrayList);
        }
        List list2 = list;
        if (list2 == null || list2.isEmpty()) {
            return null;
        }
        return list;
    }

    public final HashMap<String, HashSet<ng.e>> a() {
        return (HashMap) this.f24053g.getValue();
    }

    /* JADX WARN: Code duplicated, block: B:162:0x02b5  */
    /* JADX WARN: Code duplicated, block: B:165:0x02c1  */
    /* JADX WARN: Code duplicated, block: B:167:0x02c7 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:172:0x02d5  */
    /* JADX WARN: Code duplicated, block: B:176:0x02e5  */
    /* JADX WARN: Code duplicated, block: B:179:0x02eb  */
    /* JADX WARN: Code duplicated, block: B:181:0x02ee A[EDGE_INSN: B:181:0x02ee->B:188:0x0306 BREAK  A[LOOP:4: B:101:0x01eb->B:106:0x01f9]] */
    /* JADX WARN: Code duplicated, block: B:220:0x008c A[EDGE_INSN: B:220:0x008c->B:29:0x008c BREAK  A[LOOP:0: B:35:0x00a9->B:93:0x0199, LOOP_LABEL: LOOP:0: B:35:0x00a9->B:93:0x0199], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:228:0x00e9 A[EDGE_INSN: B:228:0x00e9->B:52:0x00e9 BREAK  A[LOOP:1: B:36:0x00ab->B:235:0x00ab], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:229:0x00d1 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:232:0x00e1 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:233:0x00c3 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:234:0x00e9 A[EDGE_INSN: B:234:0x00e9->B:52:0x00e9 BREAK  A[LOOP:1: B:36:0x00ab->B:235:0x00ab], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:238:0x00fd A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:241:0x0120 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:242:0x012e A[ADDED_TO_REGION, EDGE_INSN: B:242:0x012e->B:78:0x012e BREAK  A[LOOP:3: B:67:0x010f->B:72:0x011d], REMOVE, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:249:0x02cc A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:30:0x0090  */
    /* JADX WARN: Code duplicated, block: B:33:0x0097  */
    /* JADX WARN: Code duplicated, block: B:37:0x00ad  */
    /* JADX WARN: Code duplicated, block: B:39:0x00c1 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:49:0x00da  */
    /* JADX WARN: Code duplicated, block: B:53:0x00eb  */
    /* JADX WARN: Code duplicated, block: B:56:0x00f2  */
    /* JADX WARN: Code duplicated, block: B:62:0x0103  */
    /* JADX WARN: Code duplicated, block: B:63:0x0108  */
    /* JADX WARN: Code duplicated, block: B:65:0x010c A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:66:0x010e  */
    /* JADX WARN: Code duplicated, block: B:69:0x0115  */
    /* JADX WARN: Code duplicated, block: B:71:0x011b A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:75:0x0126  */
    /* JADX WARN: Code duplicated, block: B:76:0x012b  */
    public final void b(fg.c cVar, String str, String str2, String str3, String str4, String str5, String str6, String str7) {
        StringBuilder sb2;
        int i10;
        Integer numN;
        int iIntValue;
        Integer num;
        char cCharAt;
        char cCharAt2;
        ArrayList<String> arrayList;
        int size;
        int i11;
        boolean z10;
        boolean z11;
        String str8;
        int iHashCode;
        int i12;
        Integer numN2;
        int iIntValue2;
        char cCharAt3;
        int i13;
        Integer numN3;
        int iIntValue3;
        char cCharAt4;
        String strH0;
        String lowerCase = str2;
        cVar.f22878l = str;
        if (lowerCase != null && lowerCase.length() != 0) {
            if (xc.n.z(lowerCase, '.')) {
                List listW = xc.n.W(lowerCase, new char[]{'.'}, 6);
                String strE = ag.h0.E((String) listW.get(0));
                String str9 = (String) dc.s.e0(1, listW);
                String strE2 = str9 != null ? ag.h0.E(str9) : null;
                if (strE == null || strE2 == null || !androidx.lifecycle.s.l(strE) || !androidx.lifecycle.s.l(strE2)) {
                    if (lowerCase.length() != 0) {
                        lowerCase = lowerCase.toLowerCase(Locale.getDefault());
                    }
                    arrayList = this.f24059n;
                    androidx.lifecycle.s.s(lowerCase, arrayList);
                    size = arrayList.size();
                    i11 = 0;
                    loop0: while (true) {
                        z10 = false;
                        z11 = false;
                        while (true) {
                            if (i11 < size) {
                                break loop0;
                            }
                            String str10 = arrayList.get(i11);
                            i11++;
                            str8 = str10;
                            iHashCode = str8.hashCode();
                            if (iHashCode != 101) {
                                if (!str8.equals("e")) {
                                    break;
                                }
                                z10 = true;
                            } else if (iHashCode != 115) {
                                if (iHashCode != 3243 || !str8.equals("ep")) {
                                    break;
                                }
                                z10 = true;
                            } else if (!str8.equals("s")) {
                                break;
                            } else {
                                z11 = true;
                            }
                        }
                        if (z10) {
                            i13 = 0;
                            while (true) {
                                if (i13 < str8.length()) {
                                    cCharAt4 = str8.charAt(i13);
                                    if ('0' > cCharAt4 && cCharAt4 < ':') {
                                        i13++;
                                    } else if (z11) {
                                        i12 = 0;
                                        while (true) {
                                            if (i12 < str8.length()) {
                                                numN2 = xc.k.n(10, str8);
                                                if (numN2 != null) {
                                                    iIntValue2 = numN2.intValue();
                                                } else {
                                                    iIntValue2 = 0;
                                                }
                                                cVar.j = iIntValue2;
                                                break;
                                            }
                                            cCharAt3 = str8.charAt(i12);
                                            if ('0' > cCharAt3 || cCharAt3 >= ':') {
                                                break;
                                            } else {
                                                i12++;
                                            }
                                        }
                                    }
                                } else {
                                    numN3 = xc.k.n(10, str8);
                                    if (numN3 != null) {
                                        iIntValue3 = numN3.intValue();
                                    } else {
                                        iIntValue3 = 0;
                                    }
                                    cVar.f22877k = iIntValue3;
                                }
                            }
                        } else if (z11) {
                            i12 = 0;
                            while (true) {
                                if (i12 < str8.length()) {
                                    numN2 = xc.k.n(10, str8);
                                    if (numN2 != null) {
                                        iIntValue2 = numN2.intValue();
                                    } else {
                                        iIntValue2 = 0;
                                    }
                                    cVar.j = iIntValue2;
                                    break;
                                }
                                cCharAt3 = str8.charAt(i12);
                                if ('0' > cCharAt3) {
                                    break;
                                }
                                break;
                                break;
                                i12++;
                            }
                        }
                        if (z10 && !z11 && str8.length() > 1) {
                            if (xc.n.Z(str8, 's') && xc.n.z(str8, 'e')) {
                                cVar.j = androidx.lifecycle.s.t(cVar.j, xc.n.h0(xc.n.c0('s', str8, str8), 'e'));
                                cVar.f22877k = androidx.lifecycle.s.t(cVar.f22877k, xc.n.h0(xc.n.c0('e', str8, str8), '/'));
                            } else if (xc.n.Z(str8, 's')) {
                                cVar.j = androidx.lifecycle.s.t(cVar.j, str8.substring(1));
                            } else if (xc.n.Z(str8, 'e')) {
                                cVar.f22877k = androidx.lifecycle.s.t(cVar.f22877k, xc.n.h0(str8.substring(1), '/'));
                            }
                        }
                    }
                } else {
                    cVar.j = Integer.parseInt(strE) + 1;
                    cVar.f22877k = Integer.parseInt(strE2) + 1;
                    String str11 = (String) dc.s.e0(2, listW);
                    String strE3 = (str11 == null || (strH0 = xc.n.h0(str11, '/')) == null) ? null : ag.h0.E(strH0);
                    if (strE3 != null && androidx.lifecycle.s.l(strE3)) {
                        cVar.f22879m = Integer.parseInt(strE3) + 1;
                    }
                }
            } else {
                if (lowerCase.length() != 0) {
                    lowerCase = lowerCase.toLowerCase(Locale.getDefault());
                }
                arrayList = this.f24059n;
                androidx.lifecycle.s.s(lowerCase, arrayList);
                size = arrayList.size();
                i11 = 0;
                loop0: while (true) {
                    z10 = false;
                    z11 = false;
                    while (true) {
                        if (i11 < size) {
                            break loop0;
                            break loop0;
                        }
                        String str12 = arrayList.get(i11);
                        i11++;
                        str8 = str12;
                        iHashCode = str8.hashCode();
                        if (iHashCode != 101) {
                            if (!str8.equals("e")) {
                                break;
                                break;
                            }
                            z10 = true;
                        } else if (iHashCode != 115) {
                            if (iHashCode != 3243) {
                                break;
                            }
                            break;
                            break;
                        } else {
                            if (!str8.equals("s")) {
                                break;
                                break;
                            }
                            z11 = true;
                        }
                    }
                    if (z10) {
                        i13 = 0;
                        while (true) {
                            if (i13 < str8.length()) {
                                cCharAt4 = str8.charAt(i13);
                                if ('0' > cCharAt4) {
                                }
                                if (z11) {
                                    i12 = 0;
                                    while (true) {
                                        if (i12 < str8.length()) {
                                            numN2 = xc.k.n(10, str8);
                                            if (numN2 != null) {
                                                iIntValue2 = numN2.intValue();
                                            } else {
                                                iIntValue2 = 0;
                                            }
                                            cVar.j = iIntValue2;
                                            break;
                                        }
                                        cCharAt3 = str8.charAt(i12);
                                        if ('0' > cCharAt3) {
                                            break;
                                            break;
                                        } else {
                                            break;
                                            break;
                                        }
                                        i12++;
                                    }
                                }
                            } else {
                                numN3 = xc.k.n(10, str8);
                                if (numN3 != null) {
                                    iIntValue3 = numN3.intValue();
                                } else {
                                    iIntValue3 = 0;
                                }
                                cVar.f22877k = iIntValue3;
                            }
                            i13++;
                        }
                    } else if (z11) {
                        i12 = 0;
                        while (true) {
                            if (i12 < str8.length()) {
                                numN2 = xc.k.n(10, str8);
                                if (numN2 != null) {
                                    iIntValue2 = numN2.intValue();
                                } else {
                                    iIntValue2 = 0;
                                }
                                cVar.j = iIntValue2;
                                break;
                            }
                            cCharAt3 = str8.charAt(i12);
                            if ('0' > cCharAt3) {
                                break;
                                break;
                            } else {
                                break;
                                break;
                            }
                            i12++;
                        }
                    }
                    if (z10) {
                    }
                }
            }
        }
        cVar.f22882p = str3;
        cVar.f22885s = str6;
        cVar.f22886t = str7;
        cc.n nVar = b.f24028a;
        cVar.f22870c = b.a(this.j);
        cVar.f22871d = f(this.f24056k, cVar.f());
        cVar.f22872e = f(this.f24057l, cVar.j());
        cVar.f22880n = f(this.f24058m, cVar.h());
        if (str4 != null && str4.length() != 0) {
            int i14 = 0;
            while (true) {
                if (i14 >= str4.length()) {
                    Integer numN4 = xc.k.n(10, str4);
                    cVar.f22881o = numN4 != null ? numN4.intValue() : 0;
                    break;
                }
                char cCharAt5 = str4.charAt(i14);
                if ('0' > cCharAt5 || cCharAt5 >= ':') {
                    if (xc.l.q(str4, "+", false) && '0' <= (cCharAt2 = str4.charAt(0)) && cCharAt2 < ':') {
                        Integer numN5 = xc.k.n(10, xc.n.h0(str4, '+'));
                        cVar.f22881o = numN5 != null ? numN5.intValue() : 0;
                        break;
                    }
                    String lowerCase2 = str4.length() == 0 ? str4 : str4.toLowerCase(Locale.getDefault());
                    int iHashCode2 = lowerCase2.hashCode();
                    if (iHashCode2 == 109) {
                        if (!lowerCase2.equals("m")) {
                            sb2 = new StringBuilder();
                            for (i10 = 0; i10 < str4.length(); i10++) {
                                cCharAt = str4.charAt(i10);
                                if ('0' > cCharAt) {
                                }
                            }
                            if (sb2.length() <= 0) {
                                break;
                            }
                            iIntValue = numN.intValue();
                            if (3 <= iIntValue) {
                                num = null;
                            } else {
                                num = null;
                            }
                            if (num == null) {
                                break;
                            }
                            cVar.f22881o = num.intValue();
                            break;
                        }
                        cVar.f22881o = 17;
                        break;
                    }
                    if (iHashCode2 == 116) {
                        if (!lowerCase2.equals("t")) {
                            sb2 = new StringBuilder();
                            while (i10 < str4.length()) {
                                cCharAt = str4.charAt(i10);
                                if ('0' > cCharAt) {
                                }
                            }
                            if (sb2.length() <= 0) {
                                break;
                            }
                            iIntValue = numN.intValue();
                            if (3 <= iIntValue) {
                                num = null;
                            } else {
                                num = null;
                            }
                            if (num == null) {
                                break;
                            }
                            cVar.f22881o = num.intValue();
                            break;
                        }
                        cVar.f22881o = 13;
                        break;
                    }
                    if (iHashCode2 == 3118) {
                        if (!lowerCase2.equals("ao")) {
                            sb2 = new StringBuilder();
                            while (i10 < str4.length()) {
                                cCharAt = str4.charAt(i10);
                                if ('0' > cCharAt) {
                                }
                            }
                            if (sb2.length() <= 0) {
                                break;
                            }
                            iIntValue = numN.intValue();
                            if (3 <= iIntValue) {
                                num = null;
                            } else {
                                num = null;
                            }
                            if (num == null) {
                                break;
                            }
                            cVar.f22881o = num.intValue();
                            break;
                        }
                        cVar.f22881o = 18;
                        break;
                    }
                    if (iHashCode2 == 3230) {
                        if (!lowerCase2.equals("ec")) {
                            sb2 = new StringBuilder();
                            while (i10 < str4.length()) {
                                cCharAt = str4.charAt(i10);
                                if ('0' > cCharAt) {
                                }
                            }
                            if (sb2.length() <= 0) {
                                break;
                            }
                            iIntValue = numN.intValue();
                            if (3 <= iIntValue) {
                                num = null;
                            } else {
                                num = null;
                            }
                            if (num == null) {
                                break;
                            }
                            cVar.f22881o = num.intValue();
                            break;
                        }
                        cVar.f22881o = 3;
                        break;
                    }
                    if (iHashCode2 == 3057511) {
                        if (!lowerCase2.equals("e10+")) {
                            sb2 = new StringBuilder();
                            while (i10 < str4.length()) {
                                cCharAt = str4.charAt(i10);
                                if ('0' > cCharAt) {
                                }
                            }
                            if (sb2.length() <= 0) {
                                break;
                            }
                            iIntValue = numN.intValue();
                            if (3 <= iIntValue) {
                                num = null;
                            } else {
                                num = null;
                            }
                            if (num == null) {
                                break;
                            }
                            cVar.f22881o = num.intValue();
                            break;
                        }
                        cVar.f22881o = 10;
                        break;
                    }
                    if (iHashCode2 == 3570725) {
                        if (!lowerCase2.equals("tv14")) {
                            sb2 = new StringBuilder();
                            while (i10 < str4.length()) {
                                cCharAt = str4.charAt(i10);
                                if ('0' > cCharAt) {
                                }
                            }
                            if (sb2.length() <= 0) {
                                break;
                            }
                            iIntValue = numN.intValue();
                            if (3 <= iIntValue) {
                                num = null;
                            } else {
                                num = null;
                            }
                            if (num == null) {
                                break;
                            }
                            cVar.f22881o = num.intValue();
                            break;
                        }
                        cVar.f22881o = 14;
                        break;
                    }
                    if (iHashCode2 != 3572630 || !lowerCase2.equals("tvma")) {
                        sb2 = new StringBuilder();
                        while (i10 < str4.length()) {
                            cCharAt = str4.charAt(i10);
                            if ('0' > cCharAt && cCharAt < ':') {
                                sb2.append(cCharAt);
                            }
                        }
                        if (sb2.length() <= 0 || (numN = xc.k.n(10, sb2.toString())) == null) {
                            break;
                            break;
                        }
                        iIntValue = numN.intValue();
                        if (3 <= iIntValue || iIntValue >= 30) {
                            num = null;
                        } else {
                            num = numN;
                        }
                        if (num == null) {
                            break;
                        }
                        cVar.f22881o = num.intValue();
                        break;
                    }
                    cVar.f22881o = 17;
                    break;
                }
                i14++;
            }
        }
        if (str5 != null) {
            double d10 = 0.0d;
            if (!xc.n.z(str5, '/')) {
                try {
                    d10 = Double.parseDouble(str5);
                } catch (NumberFormatException unused) {
                }
                cVar.f22883q = d10;
                return;
            }
            List listW2 = xc.n.W(str5, new char[]{'/'}, 2);
            ArrayList arrayList2 = new ArrayList(dc.m.O(listW2));
            Iterator it = listW2.iterator();
            while (it.hasNext()) {
                arrayList2.add(xc.n.l0((String) it.next()).toString());
            }
            String str13 = (String) arrayList2.get(0);
            String str14 = (String) arrayList2.get(1);
            if (!TextUtils.isDigitsOnly(str13) || str13.length() <= 0 || !TextUtils.isDigitsOnly(str14) || str14.length() <= 0) {
                return;
            }
            try {
                d10 = Double.parseDouble(str13);
            } catch (NumberFormatException unused2) {
            }
            double d11 = 10.0d;
            double d12 = d10 * 10.0d;
            try {
                d11 = Double.parseDouble(str14);
            } catch (NumberFormatException unused3) {
            }
            cVar.f22883q = d12 / d11;
        }
    }

    public final int c(BufferedReader bufferedReader) throws XMLStreamException {
        String string;
        int i10;
        int i11;
        HashSet hashSet;
        HashSet<ng.e> hashSet2;
        o oVar = this.f24047a;
        ag.z<String, String> zVar = oVar.j;
        CopyOnWriteArrayList<String> copyOnWriteArrayList = oVar.f24108i;
        kh.b bVarD = h1.d(h1.f35887a, bufferedReader);
        XmlPullParser xmlPullParser = bVarD.f27017a;
        pc.q<String, List<String>, String, cc.r> qVar = this.f24051e;
        int i12 = 1;
        String str = this.f24067w;
        try {
            if (qVar == null) {
                try {
                    CopyOnWriteArrayList<cc.o<ng.e, String, String>> copyOnWriteArrayList2 = oVar.f24106g;
                    ArrayList arrayList = new ArrayList();
                    for (cc.o<ng.e, String, String> oVar2 : copyOnWriteArrayList2) {
                        if (kotlin.jvm.internal.l.a(oVar2.f5599b, this.f24050d.f24156h)) {
                            arrayList.add(oVar2);
                        }
                    }
                    ArrayList arrayList2 = new ArrayList(dc.m.O(arrayList));
                    int size = arrayList.size();
                    int i13 = 0;
                    while (i13 < size) {
                        Object obj = arrayList.get(i13);
                        i13++;
                        cc.o oVar3 = (cc.o) obj;
                        arrayList2.add(new cc.j(oVar3.f5600c, oVar3.f5598a));
                    }
                    i10 = 0;
                    this.f24068x = arrayList2;
                } catch (Exception e10) {
                    if (e10 instanceof SocketTimeoutException) {
                        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                        string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.err_timeout);
                    } else {
                        string = e10.getClass().getSimpleName() + ":" + e10.getMessage();
                    }
                    copyOnWriteArrayList.add(str + ": ERR:" + string);
                    bVarD.close();
                    return 1;
                }
            } else {
                i10 = 0;
            }
            while (true) {
                i11 = 2;
                if (xmlPullParser.getEventType() == 1) {
                    break;
                }
                if (xmlPullParser.getEventType() == 2) {
                    String name = xmlPullParser.getName();
                    if (name.equals(LocalChannelInfo.KEY_CHANNEL)) {
                        d(bVarD);
                    } else if (name.equals("programme")) {
                        e(bVarD);
                    }
                }
                bVarD.next();
            }
            if (qVar == null && this.f24052f == null) {
                this.u.a("", dc.v.f21756a);
                cc.n nVar = new cc.n(new dh.i(this, i12));
                for (Map.Entry entry : ((HashMap) this.f24055i.getValue()).entrySet()) {
                    String str2 = (String) entry.getKey();
                    cc.n nVar2 = new cc.n(new cg.h((String) entry.getValue(), i12));
                    int i14 = this.f24066v;
                    if (i14 >= 0 && (hashSet2 = a().get(str2)) != null) {
                        for (ng.e eVar : hashSet2) {
                            String str3 = (String) nVar2.getValue();
                            if (str3 != null) {
                                String lowerCase = eVar.f29045c;
                                if (lowerCase.length() != 0) {
                                    lowerCase = lowerCase.toLowerCase(Locale.getDefault());
                                }
                                kotlin.jvm.internal.l.a(zVar.f(lowerCase, new h0(str3)), str3);
                            }
                        }
                    }
                    if (i14 != i11 && (hashSet = (HashSet) ((HashMap) this.f24054h.getValue()).get(str2)) != null) {
                        ArrayList arrayList3 = new ArrayList();
                        for (Object obj2 : hashSet) {
                            ng.e eVar2 = (ng.e) obj2;
                            Collection collection = (HashSet) a().get(str2);
                            if (collection == null) {
                                collection = dc.u.f21755a;
                            }
                            if (!collection.contains(eVar2)) {
                                arrayList3.add(obj2);
                            }
                        }
                        int size2 = arrayList3.size();
                        int i15 = 0;
                        while (i15 < size2) {
                            Object obj3 = arrayList3.get(i15);
                            i15++;
                            ng.e eVar3 = (ng.e) obj3;
                            String str4 = (String) nVar2.getValue();
                            if (str4 != null) {
                                String lowerCase2 = eVar3.f29045c;
                                if (lowerCase2.length() != 0) {
                                    lowerCase2 = lowerCase2.toLowerCase(Locale.getDefault());
                                }
                                kotlin.jvm.internal.l.a(zVar.f(lowerCase2, new j3(str4, 1)), str4);
                            }
                        }
                    }
                    i12 = 1;
                    i11 = 2;
                }
                cc.n nVar3 = ag.g0.f588c;
                long j = this.f24062q;
                if (j < 0) {
                    copyOnWriteArrayList.add(str + ": no data in source. " + nVar.getValue());
                    bVarD.close();
                    return 2;
                }
                long j10 = this.f24063r;
                long j11 = oVar.f24101b;
                if (j > j11 || j11 > j10) {
                    copyOnWriteArrayList.add(str + ": data range: " + j1.c(j) + aw.ky + j1.c(this.f24063r) + "  ");
                    bVarD.close();
                    return 3;
                }
                long j12 = this.f24064s;
                if (j12 < 0) {
                    copyOnWriteArrayList.add(str + ": no matched data in source. " + nVar.getValue());
                    bVarD.close();
                    return 4;
                }
                long j13 = this.f24065t;
                if (j12 <= j11 && j11 <= j13) {
                    bVarD.close();
                    return i10;
                }
                copyOnWriteArrayList.add(str + ": matched data range: " + j1.c(j12) + aw.ky + j1.c(this.f24065t) + "  ");
                bVarD.close();
                return i10;
            }
            bVarD.close();
            return i10;
        } catch (Throwable th2) {
            bVarD.close();
            throw th2;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void d(kh.b bVar) throws XmlPullParserException {
        List<ng.e> list;
        ConcurrentSkipListSet<String> concurrentSkipListSet = this.f24047a.f24109k;
        XmlPullParser xmlPullParser = bVar.f27017a;
        String attributeValue = xmlPullParser.getAttributeValue(null, "id");
        if (attributeValue != null) {
            if (xc.n.J(attributeValue)) {
                attributeValue = null;
            }
            if (attributeValue == null) {
                return;
            }
            o.a aVar = this.f24048b;
            pc.q<String, List<String>, String, cc.r> qVar = this.f24051e;
            if (qVar == null) {
                String lowerCase = (this.f24069y || attributeValue.length() == 0) ? attributeValue : attributeValue.toLowerCase(Locale.getDefault());
                String lowerCase2 = attributeValue.length() == 0 ? attributeValue : attributeValue.toLowerCase(Locale.getDefault());
                HashMap<String, Set<String>> map = this.f24070z;
                Set<String> linkedHashSet = map.get(lowerCase2);
                if (linkedHashSet == null) {
                    linkedHashSet = new LinkedHashSet<>();
                    map.put(lowerCase2, linkedHashSet);
                }
                linkedHashSet.add(attributeValue);
                if (this.f24066v >= 0 && (list = (List) aVar.f24112c.get(lowerCase)) != null) {
                    for (ng.e eVar : list) {
                        HashMap<String, HashSet<ng.e>> mapA = a();
                        HashSet<ng.e> hashSet = mapA.get(attributeValue);
                        if (hashSet == null) {
                            hashSet = new HashSet<>();
                            mapA.put(attributeValue, hashSet);
                        }
                        hashSet.add(eVar);
                        concurrentSkipListSet.add(eVar.f29043a);
                    }
                }
                for (cc.j jVar : (Iterable) this.f24068x) {
                    A a10 = jVar.f5588a;
                    B b10 = jVar.f5589b;
                    if (kotlin.jvm.internal.l.a(a10, lowerCase)) {
                        AbstractMap abstractMapA = a();
                        Object hashSet2 = abstractMapA.get(attributeValue);
                        if (hashSet2 == null) {
                            hashSet2 = new HashSet();
                            abstractMapA.put(attributeValue, hashSet2);
                        }
                        ((HashSet) hashSet2).add(b10);
                        concurrentSkipListSet.add(((ng.e) b10).f29043a);
                    }
                }
            }
            List arrayList = null;
            String str = null;
            while (xmlPullParser.getEventType() != 1) {
                int eventType = xmlPullParser.getEventType();
                if (eventType == 2) {
                    String name = xmlPullParser.getName();
                    if (name.equals("display-name")) {
                        if (xmlPullParser.next() == 4) {
                            String string = xc.n.l0(xmlPullParser.getText()).toString();
                            if (qVar != null) {
                                if (arrayList == null) {
                                    arrayList = new ArrayList();
                                }
                                arrayList.add(string);
                            } else {
                                if (string.length() != 0) {
                                    string = string.toLowerCase(Locale.getDefault());
                                }
                                List<ng.e> list2 = (List) aVar.f24111b.get(string);
                                if (list2 != null) {
                                    for (ng.e eVar2 : list2) {
                                        HashMap map2 = (HashMap) this.f24054h.getValue();
                                        Object hashSet3 = map2.get(attributeValue);
                                        if (hashSet3 == null) {
                                            hashSet3 = new HashSet();
                                            map2.put(attributeValue, hashSet3);
                                        }
                                        ((HashSet) hashSet3).add(eVar2);
                                    }
                                }
                            }
                        }
                    } else if (name.equals("icon")) {
                        String attributeValue2 = xmlPullParser.getAttributeValue(null, "src");
                        String strE = ag.h0.E(attributeValue2 != null ? xc.n.h0(attributeValue2, '|') : null);
                        if (strE != null) {
                            if (qVar != null) {
                                str = strE;
                            } else {
                                ((HashMap) this.f24055i.getValue()).put(attributeValue, strE);
                            }
                        }
                    }
                } else if (eventType == 3 && xmlPullParser.getName().equals(LocalChannelInfo.KEY_CHANNEL)) {
                    if (qVar != null) {
                        if (arrayList == null) {
                            arrayList = dc.u.f21755a;
                        }
                        qVar.invoke(attributeValue, arrayList, str);
                        return;
                    }
                    return;
                }
                bVar.next();
            }
        }
    }

    public final void e(kh.b bVar) throws XmlPullParserException {
        String strE;
        long j;
        long j10;
        long j11;
        ArrayList<ng.e> arrayList;
        String strE2;
        String strC0;
        String strC1;
        ih.a aVar;
        int iIntValue;
        ArrayList<String> arrayList2;
        String strE3;
        ArrayList<String> arrayList3;
        ih.a aVar2;
        String strE4;
        String str;
        String str2;
        String str3;
        HashSet<ng.e> hashSet;
        g0 g0Var = this;
        XmlPullParser xmlPullParser = bVar.f27017a;
        String attributeValue = xmlPullParser.getAttributeValue(null, LocalChannelInfo.KEY_CHANNEL);
        if (attributeValue == null || (strE = ag.h0.E(xmlPullParser.getAttributeValue(null, "start"))) == null) {
            return;
        }
        long jC = vh.r.c(strE);
        long j12 = g0Var.f24062q;
        long j13 = 0;
        if (j12 < 0 || j12 > jC) {
            g0Var.f24062q = jC;
        }
        long j14 = g0Var.f24063r;
        if (j14 < 0 || j14 < jC) {
            g0Var.f24063r = jC;
        }
        ArrayList<ng.e> arrayList4 = g0Var.f24060o;
        arrayList4.clear();
        o oVar = g0Var.f24047a;
        pc.r<String, Long, Long, String, cc.r> rVar = g0Var.f24052f;
        if (rVar == null) {
            int i10 = g0Var.f24066v;
            if (i10 >= 0) {
                HashSet<ng.e> hashSet2 = g0Var.a().get(attributeValue);
                if (hashSet2 != null) {
                    dc.p.P(hashSet2, arrayList4);
                } else {
                    Set<String> set = g0Var.f24070z.get(attributeValue.length() == 0 ? attributeValue : attributeValue.toLowerCase(Locale.getDefault()));
                    if (set != null) {
                        Iterator<T> it = set.iterator();
                        while (it.hasNext()) {
                            long j15 = j13;
                            HashSet<ng.e> hashSet3 = g0Var.a().get((String) it.next());
                            if (hashSet3 != null) {
                                arrayList4.addAll(hashSet3);
                            }
                            j13 = j15;
                        }
                    }
                }
            }
            j = j13;
            if (i10 != 2 && (hashSet = (HashSet) ((HashMap) g0Var.f24054h.getValue()).get(attributeValue)) != null) {
                for (ng.e eVar : hashSet) {
                    if (!arrayList4.contains(eVar) && (i10 != 0 || !oVar.f24109k.contains(eVar.f29043a))) {
                        arrayList4.add(eVar);
                    }
                }
            }
            if (arrayList4.isEmpty()) {
                return;
            }
        } else {
            j = 0;
        }
        long j16 = g0Var.f24064s;
        if (j16 < j || j16 > jC) {
            g0Var.f24064s = jC;
        }
        long j17 = g0Var.f24065t;
        if (j17 < j || j17 < jC) {
            g0Var.f24065t = jC;
        }
        String strE5 = ag.h0.E(xmlPullParser.getAttributeValue(null, "stop"));
        if (strE5 == null) {
            return;
        }
        long jC2 = vh.r.c(strE5);
        if (rVar == null) {
            long j18 = oVar.f24101b;
            long j19 = j18 - aw.bx;
            long j20 = j18 + aw.bx;
            if (jC > j20 || j19 > jC || jC2 > j20 || j19 > jC2 || jC2 < jC || jC2 <= ((long) 59000) + jC) {
                return;
            }
        }
        ArrayList<String> arrayList5 = g0Var.j;
        arrayList5.clear();
        ArrayList<String> arrayList6 = g0Var.f24057l;
        arrayList6.clear();
        ArrayList<String> arrayList7 = g0Var.f24056k;
        arrayList7.clear();
        ArrayList<String> arrayList8 = g0Var.f24058m;
        arrayList8.clear();
        ih.a aVar3 = g0Var.f24061p;
        LinkedHashMap linkedHashMap = aVar3.f24588b;
        Iterator it2 = linkedHashMap.values().iterator();
        while (it2.hasNext()) {
            aVar3.f24590d.add((ih.a.C0251a) it2.next());
        }
        linkedHashMap.clear();
        aVar3.f24589c.clear();
        int i11 = 1;
        ArrayList<ng.e> arrayList9 = arrayList4;
        ArrayList<String> arrayList10 = arrayList6;
        ArrayList<String> arrayList11 = arrayList7;
        boolean z10 = rVar != null;
        ih.a aVar4 = aVar3;
        String strE6 = null;
        String strE7 = null;
        String text = null;
        String text2 = null;
        String strE8 = null;
        int i12 = 0;
        boolean z11 = false;
        boolean z12 = false;
        String str4 = null;
        while (xmlPullParser.getEventType() != i11) {
            int eventType = xmlPullParser.getEventType();
            strE6 = strE6;
            strE7 = strE7;
            if (eventType == 2) {
                int i13 = i12;
                strE7 = strE7;
                j10 = jC2;
                j11 = jC;
                arrayList = arrayList9;
                String name = xmlPullParser.getName();
                switch (name.hashCode()) {
                    case -1473756021:
                        strE7 = strE7;
                        arrayList11 = arrayList11;
                        i12 = i13;
                        aVar4 = aVar4;
                        xmlPullParser = xmlPullParser;
                        if (name.equals("sub-title")) {
                            if (z10) {
                                bVar.next();
                            } else {
                                String strA = ih.a.a(bVar);
                                if (xmlPullParser.next() == 4 && (strE2 = ag.h0.E(xmlPullParser.getText())) != null) {
                                    aVar4.b(strA).f24592b = strE2;
                                }
                            }
                        }
                        strE7 = strE7;
                        strE6 = strE6;
                        break;
                    case -1196267340:
                        arrayList11 = arrayList11;
                        i12 = i13;
                        aVar4 = aVar4;
                        if (name.equals("episode-num")) {
                            String attributeValue2 = xmlPullParser.getAttributeCount() > 0 ? xmlPullParser.getAttributeValue(null, "system") : null;
                            if (xmlPullParser.next() == 4 && !z10) {
                                strE6 = ag.h0.E(xmlPullParser.getText());
                                if (attributeValue2 != null) {
                                    int iHashCode = attributeValue2.hashCode();
                                    xmlPullParser = xmlPullParser;
                                    if (iHashCode != -1888113909) {
                                        strE7 = strE7;
                                        if (iHashCode != -779965899) {
                                            if (iHashCode == 434409363 && attributeValue2.equals("themoviedb.org")) {
                                                if (strE6 != null && (strC1 = xc.n.c0('/', strE6, strE6)) != null) {
                                                    strE8 = strC1;
                                                }
                                            }
                                        } else if (attributeValue2.equals("imdb.com")) {
                                            if (strE6 != null && (strC0 = xc.n.c0('/', strE6, strE6)) != null) {
                                                str4 = strC0;
                                            }
                                        }
                                        strE7 = strE7;
                                        strE6 = strE6;
                                    } else {
                                        strE7 = strE7;
                                        if (!attributeValue2.equals("onscreen")) {
                                        }
                                        strE7 = strE7;
                                    }
                                } else {
                                    xmlPullParser = xmlPullParser;
                                    strE7 = strE7;
                                }
                                if (strE6 == null) {
                                    strE7 = strE7;
                                } else {
                                    strE7 = strE7;
                                    strE6 = strE6;
                                }
                                break;
                            }
                        }
                        strE7 = strE7;
                        strE7 = strE7;
                        strE6 = strE6;
                        break;
                    case -938102371:
                        arrayList11 = arrayList11;
                        i12 = i13;
                        aVar4 = aVar4;
                        if (name.equals("rating") && rVar == null) {
                            xmlPullParser = xmlPullParser;
                            strE6 = strE6;
                            z12 = true;
                        } else {
                            strE7 = strE7;
                            strE7 = strE7;
                            strE6 = strE6;
                        }
                        break;
                    case 3076014:
                        arrayList11 = arrayList11;
                        aVar = aVar4;
                        i12 = i13;
                        if (name.equals("date") && xmlPullParser.next() == 4 && rVar == null) {
                            String text3 = xmlPullParser.getText();
                            if (xc.n.J(text3) || text3.length() < 4) {
                                iIntValue = i12;
                            } else {
                                Integer numN = xc.k.n(10, xc.o.r0(4, text3));
                                iIntValue = numN != null ? numN.intValue() : 0;
                            }
                            i12 = iIntValue;
                            aVar4 = aVar;
                            strE6 = strE6;
                        }
                        aVar4 = aVar;
                        strE7 = strE7;
                        strE6 = strE6;
                        break;
                    case 3079825:
                        arrayList11 = arrayList11;
                        arrayList2 = arrayList10;
                        aVar = aVar4;
                        i12 = i13;
                        if (name.equals("desc")) {
                            if (!z10) {
                                String strA2 = ih.a.a(bVar);
                                arrayList10 = arrayList2;
                                if (xmlPullParser.next() == 4 && (strE3 = ag.h0.E(xmlPullParser.getText())) != null) {
                                    aVar.b(strA2).f24593c = strE3;
                                }
                                aVar4 = aVar;
                                strE7 = strE7;
                                strE6 = strE6;
                            } else {
                                bVar.next();
                            }
                        }
                        arrayList10 = arrayList2;
                        aVar4 = aVar;
                        strE7 = strE7;
                        strE6 = strE6;
                        break;
                    case 3226745:
                        arrayList11 = arrayList11;
                        arrayList2 = arrayList10;
                        aVar = aVar4;
                        i12 = i13;
                        if (name.equals("icon") && rVar == null && strE7 == null) {
                            strE7 = ag.h0.E(xmlPullParser.getAttributeValue(null, "src"));
                            arrayList10 = arrayList2;
                            aVar4 = aVar;
                            strE6 = strE6;
                        }
                        arrayList10 = arrayList2;
                        aVar4 = aVar;
                        strE7 = strE7;
                        strE6 = strE6;
                        break;
                    case 3563703:
                        arrayList11 = arrayList11;
                        arrayList2 = arrayList10;
                        aVar = aVar4;
                        i12 = i13;
                        if (name.equals("tmdb") && xmlPullParser.next() == 4 && rVar == null) {
                            strE8 = ag.h0.E(xmlPullParser.getText());
                            arrayList10 = arrayList2;
                            aVar4 = aVar;
                            strE6 = strE6;
                        }
                        arrayList10 = arrayList2;
                        aVar4 = aVar;
                        strE7 = strE7;
                        strE6 = strE6;
                        break;
                    case 50511102:
                        arrayList11 = arrayList11;
                        arrayList2 = arrayList10;
                        aVar = aVar4;
                        i12 = i13;
                        if (name.equals(com.huawei.openalliance.ad.constant.w.cl) && xmlPullParser.next() == 4 && rVar == null) {
                            arrayList5.add(xmlPullParser.getText());
                        }
                        arrayList10 = arrayList2;
                        aVar4 = aVar;
                        strE7 = strE7;
                        strE6 = strE6;
                        break;
                    case 92645877:
                        arrayList2 = arrayList10;
                        aVar = aVar4;
                        if (name.equals("actor")) {
                            if (xmlPullParser.next() == 4 && rVar == null) {
                                arrayList11 = arrayList11;
                                arrayList11.add(xmlPullParser.getText());
                            } else {
                                arrayList11 = arrayList11;
                            }
                            i12 = i13;
                            arrayList10 = arrayList2;
                        } else {
                            xmlPullParser = xmlPullParser;
                            arrayList10 = arrayList2;
                            arrayList11 = arrayList11;
                            i12 = i13;
                        }
                        aVar4 = aVar;
                        strE7 = strE7;
                        strE6 = strE6;
                        break;
                    case 110371416:
                        arrayList3 = arrayList10;
                        if (name.equals(com.huawei.openalliance.ad.constant.w.ck)) {
                            String strA3 = ih.a.a(bVar);
                            if (xmlPullParser.next() != 4 || (strE4 = ag.h0.E(xmlPullParser.getText())) == null) {
                                aVar2 = aVar4;
                            } else {
                                aVar2 = aVar4;
                                aVar2.b(strA3).f24591a = strE4;
                            }
                            ArrayList<String> arrayList12 = arrayList11;
                            i12 = i13;
                            aVar4 = aVar2;
                            arrayList11 = arrayList12;
                            arrayList10 = arrayList3;
                            strE7 = strE7;
                            strE7 = strE7;
                            strE6 = strE6;
                        }
                        arrayList10 = arrayList3;
                        strE7 = strE7;
                        arrayList11 = arrayList11;
                        i12 = i13;
                        xmlPullParser = xmlPullParser;
                        strE7 = strE7;
                        strE6 = strE6;
                        break;
                    case 111972721:
                        arrayList3 = arrayList10;
                        if (name.equals("value") && rVar == null) {
                            if (z11 && xmlPullParser.next() == 4) {
                                text2 = xmlPullParser.getText();
                            } else if (z12 && xmlPullParser.next() == 4) {
                                text = xmlPullParser.getText();
                            }
                            arrayList10 = arrayList3;
                            i12 = i13;
                            aVar4 = aVar4;
                            xmlPullParser = xmlPullParser;
                        }
                        arrayList10 = arrayList3;
                        strE7 = strE7;
                        arrayList11 = arrayList11;
                        i12 = i13;
                        xmlPullParser = xmlPullParser;
                        strE7 = strE7;
                        strE6 = strE6;
                        break;
                    case 246043532:
                        if (name.equals("director") && xmlPullParser.next() == 4 && rVar == null) {
                            arrayList10.add(xmlPullParser.getText());
                        }
                        strE7 = strE7;
                        arrayList11 = arrayList11;
                        i12 = i13;
                        xmlPullParser = xmlPullParser;
                        strE7 = strE7;
                        strE6 = strE6;
                        break;
                    case 415610232:
                        if (name.equals("star-rating") && rVar == null) {
                            z11 = true;
                            i12 = i13;
                            aVar4 = aVar4;
                            xmlPullParser = xmlPullParser;
                        }
                        strE7 = strE7;
                        arrayList11 = arrayList11;
                        i12 = i13;
                        xmlPullParser = xmlPullParser;
                        strE7 = strE7;
                        strE6 = strE6;
                        break;
                    case 957831062:
                        if (name.equals("country") && xmlPullParser.next() == 4 && rVar == null) {
                            arrayList8.add(xmlPullParser.getText());
                        }
                        strE7 = strE7;
                        arrayList11 = arrayList11;
                        i12 = i13;
                        xmlPullParser = xmlPullParser;
                        strE7 = strE7;
                        strE6 = strE6;
                        break;
                    default:
                        arrayList3 = arrayList10;
                        arrayList10 = arrayList3;
                        i12 = i13;
                        aVar4 = aVar4;
                        xmlPullParser = xmlPullParser;
                        break;
                }
            } else if (eventType != 3) {
                ArrayList<String> arrayList13 = arrayList11;
                i12 = i12;
                arrayList11 = arrayList13;
                long j21 = jC;
                arrayList = arrayList9;
                strE7 = strE7;
                j10 = jC2;
                j11 = j21;
                xmlPullParser = xmlPullParser;
                strE7 = strE7;
                strE6 = strE6;
            } else {
                String name2 = xmlPullParser.getName();
                int iHashCode2 = name2.hashCode();
                text = text;
                if (iHashCode2 != -968778980) {
                    if (iHashCode2 != -938102371) {
                        if (iHashCode2 == 415610232 && name2.equals("star-rating")) {
                            arrayList11 = arrayList11;
                            z11 = false;
                            xmlPullParser = xmlPullParser;
                            j10 = jC2;
                            j11 = jC;
                            arrayList = arrayList9;
                        }
                    } else if (name2.equals("rating")) {
                        arrayList11 = arrayList11;
                        z12 = false;
                        xmlPullParser = xmlPullParser;
                        j10 = jC2;
                        j11 = jC;
                        arrayList = arrayList9;
                    }
                    strE6 = strE6;
                } else if (name2.equals("programme")) {
                    Iterator<T> it3 = aVar4.c().iterator();
                    while (true) {
                        if (!it3.hasNext()) {
                            str = "";
                            break;
                        }
                        ih.a.C0251a c0251a = (ih.a.C0251a) it3.next();
                        if (c0251a.f24591a.length() > 0) {
                            str = c0251a.f24591a;
                            break;
                        }
                    }
                    if (rVar != null) {
                        rVar.a(attributeValue, Long.valueOf(jC), Long.valueOf(jC2), str);
                        return;
                    }
                    if (xc.n.y(str, "://", false)) {
                        return;
                    }
                    Iterator<T> it4 = aVar4.c().iterator();
                    while (true) {
                        if (!it4.hasNext()) {
                            str2 = null;
                            break;
                        }
                        ih.a.C0251a c0251a2 = (ih.a.C0251a) it4.next();
                        String str5 = c0251a2.f24593c;
                        if (str5 != null && !xc.n.J(str5)) {
                            str2 = c0251a2.f24593c;
                            break;
                        }
                    }
                    Iterator<T> it5 = aVar4.c().iterator();
                    while (true) {
                        if (!it5.hasNext()) {
                            str3 = null;
                            break;
                        }
                        ih.a.C0251a c0251a3 = (ih.a.C0251a) it5.next();
                        String str6 = c0251a3.f24592b;
                        if (str6 != null && !xc.n.J(str6)) {
                            str3 = c0251a3.f24592b;
                            break;
                        }
                    }
                    int size = arrayList9.size();
                    a aVar5 = g0Var.u;
                    if (size == 1) {
                        ng.e eVar2 = (ng.e) dc.s.b0(arrayList9);
                        fg.c cVar = new fg.c(i12, jC, jC2, eVar2.f29043a, str, str2);
                        g0Var.b(cVar, str3, strE6, strE7, text, text2, strE8, str4);
                        if (!aVar5.f24071a.equals(attributeValue) || aVar5.f24073c >= 1000) {
                            aVar5.b();
                        }
                        aVar5.f24071a = attributeValue;
                        HashMap<ng.e, ArrayList<fg.c>> map = aVar5.f24072b;
                        ArrayList<fg.c> arrayList14 = map.get(eVar2);
                        if (arrayList14 == null) {
                            arrayList14 = new ArrayList<>();
                            map.put(eVar2, arrayList14);
                        }
                        arrayList14.add(cVar);
                        aVar5.f24073c++;
                        return;
                    }
                    fg.c cVar2 = new fg.c(i12, jC, jC2, "", str, str2);
                    ArrayList<ng.e> arrayList15 = arrayList9;
                    b(cVar2, str3, strE6, strE7, text, text2, strE8, str4);
                    int iC = dc.a0.c(dc.m.O(arrayList15));
                    if (iC < 16) {
                        iC = 16;
                    }
                    LinkedHashMap linkedHashMap2 = new LinkedHashMap(iC);
                    int size2 = arrayList15.size();
                    int i14 = 0;
                    while (i14 < size2) {
                        ng.e eVar3 = arrayList15.get(i14);
                        i14++;
                        linkedHashMap2.put(eVar3, fg.c.b(cVar2, eVar3.f29043a, null, 2));
                    }
                    aVar5.a(attributeValue, linkedHashMap2);
                    return;
                }
                ArrayList<String> arrayList16 = arrayList11;
                i12 = i12;
                arrayList11 = arrayList16;
                aVar4 = aVar4;
                text = text;
                xmlPullParser = xmlPullParser;
                long j22 = jC;
                arrayList = arrayList9;
                strE7 = strE7;
                j10 = jC2;
                j11 = j22;
                strE7 = strE7;
                strE6 = strE6;
            }
            bVar.next();
            int i15 = i12;
            arrayList11 = arrayList11;
            i12 = i15;
            g0Var = this;
            arrayList9 = arrayList;
            jC = j11;
            xmlPullParser = xmlPullParser;
            jC2 = j10;
            i11 = 1;
            aVar4 = aVar4;
        }
    }
}
