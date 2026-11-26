package fh;

import com.huawei.openalliance.ad.ppskit.am;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
import java.util.TreeSet;
import kg.f3;

/* JADX INFO: loaded from: classes4.dex */
public final class j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final TreeSet f22986a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final TreeSet f22987b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final TreeMap f22988c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final ArrayList f22989d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ArrayList f22990e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final StringBuilder f22991f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final HashSet f22992g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HashSet f22993h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final TreeMap f22994i;
    public final ArrayList j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final boolean f22995k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final boolean f22996l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public String f22997m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f22998n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f22999o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public String f23000p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f23001q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f23002r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f23003s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final ArrayList f23004t;
    public int u;

    public j() {
        boolean zC = vh.z.c();
        boolean zA = f3.U.a();
        Comparator comparator = String.CASE_INSENSITIVE_ORDER;
        TreeSet treeSet = new TreeSet(comparator);
        this.f22986a = treeSet;
        TreeSet treeSet2 = new TreeSet(comparator);
        this.f22987b = treeSet2;
        TreeMap treeMap = new TreeMap(comparator);
        this.f22988c = treeMap;
        this.f22989d = new ArrayList();
        this.f22990e = new ArrayList();
        this.f22991f = new StringBuilder(1000);
        this.f22992g = new HashSet();
        this.f22993h = new HashSet();
        this.f22994i = new TreeMap();
        this.j = new ArrayList();
        this.f23004t = new ArrayList();
        this.f22995k = zC;
        this.f22996l = zA;
        if (zC) {
            treeSet.addAll(Arrays.asList("прямая трансляция", "прямой эфир"));
            treeSet2.addAll(Arrays.asList("премьера"));
            treeMap.put("х/ф", 1);
            treeMap.put("т/с", 2);
            treeMap.put("д/с", 2);
            treeMap.put("д/ф", 1);
            treeMap.put("м/с", 5);
        }
    }

    /* JADX WARN: Code duplicated, block: B:233:0x04eb A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:238:0x0500  */
    /* JADX WARN: Code duplicated, block: B:240:0x050e  */
    /* JADX WARN: Code duplicated, block: B:242:0x0511  */
    /* JADX WARN: Code duplicated, block: B:243:0x0513  */
    /* JADX WARN: Code duplicated, block: B:247:0x052e A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:252:0x0543  */
    /* JADX WARN: Code duplicated, block: B:254:0x0551  */
    /* JADX WARN: Code duplicated, block: B:256:0x0554  */
    /* JADX WARN: Code duplicated, block: B:257:0x0556  */
    /* JADX WARN: Code duplicated, block: B:262:0x0575 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:291:0x061f  */
    /* JADX WARN: Code duplicated, block: B:293:0x0627  */
    /* JADX WARN: Code duplicated, block: B:295:0x062c A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:302:0x0644  */
    /* JADX WARN: Code duplicated, block: B:306:0x0669  */
    /* JADX WARN: Code duplicated, block: B:307:0x066b  */
    /* JADX WARN: Code duplicated, block: B:312:0x0673 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:319:0x0689  */
    /* JADX WARN: Code duplicated, block: B:31:0x00df  */
    /* JADX WARN: Code duplicated, block: B:322:0x06aa  */
    /* JADX WARN: Code duplicated, block: B:324:0x06ad A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:331:0x06c4  */
    /* JADX WARN: Code duplicated, block: B:335:0x06e4  */
    /* JADX WARN: Code duplicated, block: B:337:0x06eb  */
    /* JADX WARN: Code duplicated, block: B:344:0x073b A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:352:0x0751  */
    /* JADX WARN: Code duplicated, block: B:354:0x0759  */
    /* JADX WARN: Code duplicated, block: B:358:0x076f  */
    /* JADX WARN: Code duplicated, block: B:361:0x078a  */
    /* JADX WARN: Code duplicated, block: B:369:0x07b5 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:374:0x07c7  */
    /* JADX WARN: Code duplicated, block: B:379:0x07eb  */
    /* JADX WARN: Code duplicated, block: B:381:0x07f5  */
    /* JADX WARN: Code duplicated, block: B:386:0x0819  */
    /* JADX WARN: Code duplicated, block: B:388:0x0820  */
    /* JADX WARN: Code duplicated, block: B:38:0x0120  */
    /* JADX WARN: Code duplicated, block: B:391:0x082c  */
    /* JADX WARN: Code duplicated, block: B:393:0x0832  */
    /* JADX WARN: Code duplicated, block: B:398:0x0852  */
    /* JADX WARN: Code duplicated, block: B:400:0x085a  */
    /* JADX WARN: Code duplicated, block: B:404:0x0874  */
    /* JADX WARN: Code duplicated, block: B:406:0x087d  */
    /* JADX WARN: Code duplicated, block: B:431:0x0927  */
    /* JADX WARN: Code duplicated, block: B:454:0x09b9  */
    /* JADX WARN: Code duplicated, block: B:562:0x09c0 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:565:0x07af A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
    public final void a() {
        int iIndexOf;
        String strSubstring;
        int iLastIndexOf;
        String str;
        boolean z10;
        boolean z11;
        boolean z12;
        boolean z13;
        boolean z14;
        boolean z15;
        String str2;
        String strTrim;
        int i10;
        int i11;
        boolean z16;
        int size;
        int i12;
        int i13;
        int size2;
        int i14;
        int i15;
        String string;
        int iIndexOf2;
        int iLastIndexOf2;
        while (true) {
            int iIndexOf3 = this.f22997m.indexOf("&quot;");
            if (iIndexOf3 == -1) {
                break;
            }
            this.f22997m = this.f22997m.substring(0, iIndexOf3) + this.f22997m.substring(iIndexOf3 + 6);
        }
        String strT = this.f22997m;
        if (xc.n.z(strT, (char) 160)) {
            strT = strT.replace((char) 160, ' ');
        }
        int i16 = 1;
        if (xc.n.z(strT, ' ')) {
            strT = xc.l.t(strT, "чемпионат мира", "ЧМ", true);
        }
        this.f22997m = strT;
        boolean z17 = this.f22995k;
        if (z17 && strT.length() > 4) {
            char cCharAt = this.f22997m.charAt(3);
            if (this.f22997m.charAt(1) == '/' && (cCharAt == ' ' || cCharAt == ':')) {
                Integer num = (Integer) this.f22988c.get(this.f22997m.substring(0, 3).toLowerCase());
                if (num != null) {
                    this.f22998n = num.intValue();
                    this.f22999o = num.intValue();
                    this.f22997m = this.f22997m.substring(4).trim();
                }
            }
        }
        int iIndexOf4 = this.f22997m.indexOf("+)");
        int i17 = 2;
        if (iIndexOf4 <= 0 || (iLastIndexOf2 = this.f22997m.lastIndexOf("(", iIndexOf4)) <= 0) {
            iIndexOf = this.f22997m.indexOf("+]");
            if (iIndexOf > 0 || (iLastIndexOf = this.f22997m.lastIndexOf("[", iIndexOf)) <= 0) {
                strSubstring = null;
            } else {
                strSubstring = this.f22997m.substring(iLastIndexOf + 1, iIndexOf);
                if (androidx.lifecycle.s.l(strSubstring)) {
                    this.f22997m = this.f22997m.substring(0, iLastIndexOf) + this.f22997m.substring(iIndexOf + 2);
                } else {
                    strSubstring = null;
                }
            }
        } else {
            strSubstring = this.f22997m.substring(iLastIndexOf2 + 1, iIndexOf4);
            if (androidx.lifecycle.s.l(strSubstring)) {
                this.f22997m = this.f22997m.substring(0, iLastIndexOf2) + this.f22997m.substring(iIndexOf4 + 2);
            } else {
                iIndexOf = this.f22997m.indexOf("+]");
                if (iIndexOf > 0) {
                    strSubstring = null;
                } else {
                    strSubstring = null;
                }
            }
        }
        if (strSubstring != null) {
            this.f23003s = androidx.lifecycle.s.t(0, strSubstring);
        }
        String str3 = this.f22997m;
        ArrayList arrayList = this.f22989d;
        androidx.lifecycle.s.q(str3, arrayList);
        this.f22997m = (String) arrayList.get(0);
        int i18 = 1;
        while (true) {
            str = " серии";
            if (i18 >= arrayList.size()) {
                break;
            }
            String strC = (String) arrayList.get(i18);
            if (strC.length() >= i17 && strC.length() <= 3 && strC.charAt(strC.length() - 1) == '+' && androidx.lifecycle.s.m(strC.charAt(0))) {
                this.f23003s = androidx.lifecycle.s.t(0, strC.substring(0, strC.length() - 1));
            } else if (!z17 || !strC.contains(" серия")) {
                if (strC.length() == 6 && Character.toLowerCase(strC.charAt(0)) == 's' && Character.toLowerCase(strC.charAt(3)) == 'e' && androidx.lifecycle.s.m(strC.charAt(1)) && androidx.lifecycle.s.m(strC.charAt(4))) {
                    this.f23002r = androidx.lifecycle.s.t(0, strC.substring(1, 3));
                    this.f23001q = androidx.lifecycle.s.t(0, strC.substring(4, 6));
                    break;
                }
                if (strC.length() == 5 && Character.toLowerCase(strC.charAt(0)) == 's' && Character.toLowerCase(strC.charAt(2)) == 'e' && androidx.lifecycle.s.m(strC.charAt(1)) && androidx.lifecycle.s.m(strC.charAt(3))) {
                    this.f23002r = androidx.lifecycle.s.t(0, strC.substring(1, 2));
                    this.f23001q = androidx.lifecycle.s.t(0, strC.substring(3, 5));
                    break;
                }
                if (z17 && strC.contains(" серии")) {
                    this.f22998n = this.f22999o;
                    int i19 = -1;
                    for (int i20 = 0; i20 < strC.length(); i20++) {
                        char cCharAt2 = strC.charAt(i20);
                        if (i19 != -1 || cCharAt2 < '0' || cCharAt2 > '9') {
                            if (i19 != -1 && (cCharAt2 < '0' || cCharAt2 > '9')) {
                                this.f23001q = androidx.lifecycle.s.t(0, strC.substring(i19, i20));
                                break;
                            }
                        } else {
                            i19 = i20;
                        }
                    }
                } else if (z17 && strC.startsWith("с.") && strC.length() > 2 && androidx.lifecycle.s.m(strC.charAt(2))) {
                    ArrayList arrayList2 = new ArrayList(2);
                    androidx.lifecycle.s.s(strC, arrayList2);
                    if (arrayList2.size() == 2 && androidx.lifecycle.s.l((String) arrayList2.get(1))) {
                        this.f23001q = androidx.lifecycle.s.t(0, (String) arrayList2.get(1));
                    }
                } else if (strC.length() == 4 && androidx.lifecycle.s.l(strC) && (strC.startsWith(am.f13903r) || strC.startsWith("2"))) {
                    this.u = androidx.lifecycle.s.t(0, strC);
                } else {
                    this.f22998n = this.f22999o;
                    if (this.f23000p != null) {
                        strC = androidx.appcompat.app.q.c(new StringBuilder(), this.f23000p, ", ", strC);
                    }
                    this.f23000p = strC;
                }
            } else {
                b(strC);
            }
            i18++;
            i17 = 2;
        }
        if (this.f23001q > 0 && this.f23000p == null && (iIndexOf2 = this.f22997m.indexOf(45)) > 0 && iIndexOf2 < this.f22997m.length() - 1) {
            int i21 = iIndexOf2 + 1;
            if (this.f22997m.charAt(i21) == ' ') {
                this.f23000p = this.f22997m.substring(i21).trim();
                this.f22997m = this.f22997m.substring(0, iIndexOf2).trim();
            }
        }
        String strReplace = this.f22997m.replace(',', '.');
        ArrayList arrayList3 = this.f22990e;
        androidx.lifecycle.s.r(strReplace, arrayList3);
        HashSet hashSet = this.f22992g;
        hashSet.clear();
        HashSet<Integer> hashSet2 = this.f22993h;
        hashSet2.clear();
        TreeMap treeMap = this.f22994i;
        treeMap.clear();
        int i22 = 0;
        while (i22 < arrayList3.size()) {
            String strTrim2 = (String) arrayList3.get(i22);
            ArrayList arrayList4 = this.f23004t;
            if ((z17 && this.f22987b.contains(strTrim2)) || strTrim2.isEmpty()) {
                z10 = true;
            } else if (z17 && this.f22986a.contains(strTrim2)) {
                if (!arrayList4.contains("live")) {
                    arrayList4.add("live");
                }
                z10 = true;
            } else {
                z10 = false;
            }
            if (!z10 && z17 && (strTrim2.startsWith("Прямая трансляция из ") || strTrim2.startsWith("Трансляция из "))) {
                if (!arrayList4.contains("live")) {
                    arrayList4.add("live");
                }
                z10 = true;
            }
            if (!z10 && z17 && arrayList3.size() > i16 && strTrim2.startsWith("Премьера в ")) {
                z10 = true;
            }
            if (!z10 && z17 && this.f23001q == 0 && strTrim2.contains(" серия") && (strTrim2.endsWith(" серия") || " .,-:!?\"".indexOf(strTrim2.charAt(strTrim2.indexOf(" серия") + 6)) != -1)) {
                b(strTrim2);
                z10 = this.f23001q > 0 && i22 > 0;
            }
            ArrayList arrayList5 = this.j;
            if (!z10 && z17 && this.f23001q == 0 && strTrim2.contains(str)) {
                androidx.lifecycle.s.f(strTrim2, arrayList5, false);
                int iIndexOf5 = arrayList5.indexOf("серии");
                if (iIndexOf5 > 0) {
                    int i23 = iIndexOf5 - 1;
                    z11 = z10;
                    if (((String) arrayList5.get(i23)).equals("я")) {
                        if (iIndexOf5 > 1) {
                            int i24 = iIndexOf5 - 2;
                            if (androidx.lifecycle.s.l((String) arrayList5.get(i24))) {
                                this.f22998n = this.f22999o;
                                this.f23001q = androidx.lifecycle.s.t(0, (String) arrayList5.get(i24));
                                if (arrayList5.size() <= 6) {
                                    z13 = true;
                                    z12 = true;
                                } else {
                                    for (int i25 = 0; i25 < 6; i25++) {
                                        arrayList5.remove(arrayList5.size() - 1);
                                    }
                                    if (arrayList5 == null || arrayList5.size() == 0) {
                                        string = "";
                                    } else if (arrayList5.size() == 1) {
                                        string = (String) arrayList5.get(0);
                                    } else if (arrayList5.size() == 2) {
                                        string = ((String) arrayList5.get(0)) + ' ' + ((String) arrayList5.get(1));
                                    } else {
                                        StringBuilder sb2 = new StringBuilder(50);
                                        int size3 = arrayList5.size();
                                        int i26 = 0;
                                        while (i26 < size3) {
                                            Object obj = arrayList5.get(i26);
                                            i26++;
                                            String str4 = (String) obj;
                                            if (sb2.length() > 0) {
                                                sb2.append(' ');
                                            }
                                            sb2.append(str4);
                                        }
                                        string = sb2.toString();
                                    }
                                    strTrim2 = string.trim();
                                    arrayList3.set(i22, strTrim2);
                                }
                            }
                        }
                    } else if (androidx.lifecycle.s.l((String) arrayList5.get(i23))) {
                        this.f22998n = this.f22999o;
                        this.f23001q = androidx.lifecycle.s.t(0, (String) arrayList5.get(i23));
                        z13 = true;
                        z12 = true;
                    }
                    if (!z12 && z17 && strTrim2.endsWith(" эп")) {
                        androidx.lifecycle.s.f(strTrim2, arrayList5, z13);
                        size2 = arrayList5.size();
                        i14 = size2 - 1;
                        if (i14 > 0) {
                            i15 = size2 - 2;
                            if (androidx.lifecycle.s.l((String) arrayList5.get(i15))) {
                                if (i14 == 1) {
                                    z12 = true;
                                } else {
                                    hashSet2.add(Integer.valueOf(i22));
                                }
                                this.f22998n = this.f22999o;
                                this.f23001q = androidx.lifecycle.s.t(0, (String) arrayList5.get(i15));
                            }
                        }
                        z13 = true;
                    }
                    if (!z12 && z17 && strTrim2.endsWith(" сез")) {
                        androidx.lifecycle.s.f(strTrim2, arrayList5, z13);
                        size = arrayList5.size();
                        i12 = size - 1;
                        if (i12 > 0) {
                            i13 = size - 2;
                            if (androidx.lifecycle.s.l((String) arrayList5.get(i13))) {
                                if (i12 == 1) {
                                    z12 = true;
                                } else {
                                    hashSet2.add(Integer.valueOf(i22));
                                }
                                this.f22998n = this.f22999o;
                                this.f23002r = androidx.lifecycle.s.t(0, (String) arrayList5.get(i13));
                            }
                        }
                        z13 = true;
                    }
                    if (z12 && z17) {
                        z14 = z12;
                        if (this.f23001q == 0 && strTrim2.endsWith(" с")) {
                            androidx.lifecycle.s.f(strTrim2, arrayList5, z13);
                            int size4 = arrayList5.size();
                            int i27 = size4 - 1;
                            if (i27 > 0) {
                                int i28 = size4 - 2;
                                if (androidx.lifecycle.s.l((String) arrayList5.get(i28))) {
                                    z15 = z17;
                                    if (i27 == 1) {
                                        this.f22998n = this.f22999o;
                                        this.f23001q = androidx.lifecycle.s.t(0, (String) arrayList5.get(i28));
                                        str2 = str;
                                        z13 = true;
                                        z14 = true;
                                    } else {
                                        if (i27 >= 4) {
                                            str2 = str;
                                            if (((String) arrayList5.get(size4 - 3)).equalsIgnoreCase("н") && ((String) arrayList5.get(size4 - 4)).equalsIgnoreCase("с")) {
                                                int i29 = size4 - 5;
                                                if (androidx.lifecycle.s.l((String) arrayList5.get(i29))) {
                                                    this.f23002r = androidx.lifecycle.s.t(0, (String) arrayList5.get(i29));
                                                    this.f22998n = this.f22999o;
                                                    this.f23001q = androidx.lifecycle.s.t(0, (String) arrayList5.get(i28));
                                                    boolean z18 = i27 == 4;
                                                    if (!z18) {
                                                        hashSet2.add(Integer.valueOf(i22));
                                                    }
                                                    z14 = z18;
                                                }
                                            }
                                        }
                                        z13 = true;
                                    }
                                } else {
                                    z15 = z17;
                                }
                                str2 = str;
                                z13 = true;
                            } else {
                                z15 = z17;
                                str2 = str;
                                z13 = true;
                            }
                        }
                        if (!z14 && z15 && this.f23002r == 0 && strTrim2.startsWith("Сезон ")) {
                            androidx.lifecycle.s.f(strTrim2, arrayList5, z13);
                            if (arrayList5.size() >= 2 && androidx.lifecycle.s.l((String) arrayList5.get(1))) {
                                this.f22998n = this.f22999o;
                                this.f23002r = androidx.lifecycle.s.t(0, (String) arrayList5.get(1));
                                if (arrayList5.size() == 2) {
                                    z16 = true;
                                } else {
                                    z16 = false;
                                }
                                z14 = z16;
                            }
                            z13 = true;
                        }
                        if (!z14 && z15 && this.f23002r == 0 && strTrim2.endsWith(" сезон")) {
                            androidx.lifecycle.s.f(strTrim2, arrayList5, z13);
                            if (arrayList5.size() == 2 || !androidx.lifecycle.s.l((String) arrayList5.get(0))) {
                                z13 = true;
                            } else {
                                this.f22998n = this.f22999o;
                                this.f23002r = androidx.lifecycle.s.t(0, (String) arrayList5.get(0));
                                z13 = true;
                                z14 = true;
                            }
                        }
                        if (!z14 && z15 && this.f23002r == 0 && strTrim2.endsWith(" с")) {
                            androidx.lifecycle.s.f(strTrim2, arrayList5, z13);
                            if (arrayList5.size() != 2 && androidx.lifecycle.s.l((String) arrayList5.get(0))) {
                                this.f22998n = this.f22999o;
                                this.f23001q = androidx.lifecycle.s.t(0, (String) a9.b.b(2, arrayList5));
                            } else if (arrayList5.size() != 3 && androidx.lifecycle.s.l((String) arrayList5.get(0)) && androidx.lifecycle.s.l((String) arrayList5.get(1))) {
                                this.f22998n = this.f22999o;
                                this.f23001q = androidx.lifecycle.s.t(0, (String) arrayList5.get(0));
                                this.f23000p = ((String) arrayList5.get(0)) + aw.ky + ((String) arrayList5.get(1));
                            } else {
                                z13 = true;
                            }
                            z13 = true;
                            z14 = true;
                        }
                        if (!z14 && z15 && this.f23002r == 0 && strTrim2.contains(" сезон")) {
                            androidx.lifecycle.s.f(strTrim2, arrayList5, z13);
                            for (i10 = 0; i10 < arrayList5.size(); i10++) {
                                String str5 = (String) arrayList5.get(i10);
                                if (i10 > 0 && str5.equals("сезон")) {
                                    i11 = i10 - 1;
                                    if (androidx.lifecycle.s.l((String) arrayList5.get(i11))) {
                                        this.f22998n = this.f22999o;
                                        this.f23002r = androidx.lifecycle.s.t(0, (String) arrayList5.get(i11));
                                    }
                                }
                                if (i10 != arrayList5.size() - 1 && str5.equals("с")) {
                                    int i30 = i10 - 1;
                                    if (androidx.lifecycle.s.l((String) arrayList5.get(i30))) {
                                        this.f22998n = this.f22999o;
                                        this.f23001q = androidx.lifecycle.s.t(0, (String) arrayList5.get(i30));
                                    }
                                }
                            }
                            z13 = true;
                        }
                        if (!z14 && i22 > 0 && hashSet.size() < i22) {
                            if (!strTrim2.startsWith("- \"") && strTrim2.endsWith("\"")) {
                                String strTrim3 = strTrim2.substring(3, strTrim2.length() - 1).trim();
                                if (!strTrim3.isEmpty()) {
                                    this.f22998n = this.f22999o;
                                    this.f23000p = strTrim3;
                                    z14 = true;
                                }
                            } else if (!strTrim2.startsWith("- «") && strTrim2.endsWith("»")) {
                                String strTrim4 = strTrim2.substring(3, strTrim2.length() - 1).trim();
                                if (!strTrim4.isEmpty()) {
                                    this.f22998n = this.f22999o;
                                    this.f23000p = strTrim4;
                                    z14 = true;
                                }
                            } else if (strTrim2.length() != 1 && strTrim2.charAt(0) == '\"') {
                                z14 = true;
                            } else if (!strTrim2.startsWith("\"") && strTrim2.endsWith("\"")) {
                                String strTrim5 = strTrim2.substring(1, strTrim2.length() - 1).trim();
                                if (!strTrim5.isEmpty()) {
                                    this.f22998n = this.f22999o;
                                    this.f23000p = strTrim5;
                                    z14 = true;
                                }
                            } else if (strTrim2.startsWith("«") && strTrim2.endsWith("»")) {
                                strTrim = strTrim2.substring(1, strTrim2.length() - 1).trim();
                                if (!strTrim.isEmpty()) {
                                    this.f22998n = this.f22999o;
                                    this.f23000p = strTrim;
                                    z14 = true;
                                }
                            }
                        }
                        if (z14 && this.f23001q == 0 && this.f23002r == 0 && androidx.lifecycle.s.m(strTrim2.charAt(strTrim2.length() - 1))) {
                            androidx.lifecycle.s.f(strTrim2, arrayList5, z13);
                            String str6 = (String) arrayList5.get(arrayList5.size() - 1);
                            if (str6.length() >= 2 && Character.toLowerCase(str6.charAt(0)) == 'e' && androidx.lifecycle.s.m(str6.charAt(1))) {
                                this.f23001q = str6.contains("/") ? androidx.lifecycle.s.t(0, str6.substring(1, str6.indexOf("/"))) : androidx.lifecycle.s.t(0, str6.substring(1));
                                treeMap.put(Integer.valueOf(i22), 1);
                                if (arrayList5.size() >= 3) {
                                    String str7 = (String) a9.b.b(2, arrayList5);
                                    if (str7.length() >= 2 && Character.toLowerCase(str7.charAt(0)) == 's' && androidx.lifecycle.s.m(str7.charAt(1))) {
                                        this.f23002r = androidx.lifecycle.s.t(0, str7.substring(1));
                                        treeMap.put(Integer.valueOf(i22), 2);
                                    }
                                }
                            } else if (str6.length() >= 4) {
                                if (Character.toLowerCase(str6.charAt(0)) == 's' && androidx.lifecycle.s.m(str6.charAt(1)) && androidx.lifecycle.s.m(str6.charAt(str6.length() - 1)) && (str6.contains("e") || str6.contains("E"))) {
                                    int iMax = Math.max(str6.indexOf(101), str6.indexOf(69));
                                    this.f23002r = androidx.lifecycle.s.t(0, str6.substring(1, iMax));
                                    String strSubstring2 = str6.substring(iMax + 1);
                                    if (strSubstring2.contains("/")) {
                                        strSubstring2 = strSubstring2.substring(0, strSubstring2.indexOf(47));
                                    }
                                    this.f23001q = androidx.lifecycle.s.t(0, strSubstring2);
                                    treeMap.put(Integer.valueOf(i22), 1);
                                }
                            }
                        }
                        if (z14) {
                            hashSet.add(Integer.valueOf(i22));
                        }
                        i22++;
                        z17 = z15;
                        str = str2;
                        i16 = 1;
                    } else {
                        z14 = z12;
                    }
                    z15 = z17;
                    str2 = str;
                    if (!z14) {
                        androidx.lifecycle.s.f(strTrim2, arrayList5, z13);
                        if (arrayList5.size() >= 2) {
                            this.f22998n = this.f22999o;
                            this.f23002r = androidx.lifecycle.s.t(0, (String) arrayList5.get(1));
                            if (arrayList5.size() == 2) {
                                z16 = true;
                            } else {
                                z16 = false;
                            }
                            z14 = z16;
                        }
                        z13 = true;
                    }
                    if (!z14) {
                        androidx.lifecycle.s.f(strTrim2, arrayList5, z13);
                        if (arrayList5.size() == 2) {
                            z13 = true;
                        } else {
                            z13 = true;
                        }
                    }
                    if (!z14) {
                        androidx.lifecycle.s.f(strTrim2, arrayList5, z13);
                        if (arrayList5.size() != 2) {
                            if (arrayList5.size() != 3) {
                            }
                            z13 = true;
                        } else {
                            if (arrayList5.size() != 3) {
                            }
                            z13 = true;
                        }
                    }
                    if (!z14) {
                        androidx.lifecycle.s.f(strTrim2, arrayList5, z13);
                        while (i10 < arrayList5.size()) {
                            String str8 = (String) arrayList5.get(i10);
                            if (i10 > 0) {
                                i11 = i10 - 1;
                                if (androidx.lifecycle.s.l((String) arrayList5.get(i11))) {
                                    this.f22998n = this.f22999o;
                                    this.f23002r = androidx.lifecycle.s.t(0, (String) arrayList5.get(i11));
                                }
                            }
                            if (i10 != arrayList5.size() - 1) {
                            }
                        }
                        z13 = true;
                    }
                    if (!z14) {
                        if (!strTrim2.startsWith("- \"")) {
                            if (!strTrim2.startsWith("- «")) {
                                if (strTrim2.length() != 1) {
                                    if (!strTrim2.startsWith("\"")) {
                                        if (strTrim2.startsWith("«")) {
                                            strTrim = strTrim2.substring(1, strTrim2.length() - 1).trim();
                                            if (!strTrim.isEmpty()) {
                                                this.f22998n = this.f22999o;
                                                this.f23000p = strTrim;
                                                z14 = true;
                                            }
                                        }
                                    } else if (strTrim2.startsWith("«")) {
                                        strTrim = strTrim2.substring(1, strTrim2.length() - 1).trim();
                                        if (!strTrim.isEmpty()) {
                                            this.f22998n = this.f22999o;
                                            this.f23000p = strTrim;
                                            z14 = true;
                                        }
                                    }
                                } else if (!strTrim2.startsWith("\"")) {
                                    if (strTrim2.startsWith("«")) {
                                        strTrim = strTrim2.substring(1, strTrim2.length() - 1).trim();
                                        if (!strTrim.isEmpty()) {
                                            this.f22998n = this.f22999o;
                                            this.f23000p = strTrim;
                                            z14 = true;
                                        }
                                    }
                                } else if (strTrim2.startsWith("«")) {
                                    strTrim = strTrim2.substring(1, strTrim2.length() - 1).trim();
                                    if (!strTrim.isEmpty()) {
                                        this.f22998n = this.f22999o;
                                        this.f23000p = strTrim;
                                        z14 = true;
                                    }
                                }
                            } else if (strTrim2.length() != 1) {
                                if (!strTrim2.startsWith("\"")) {
                                    if (strTrim2.startsWith("«")) {
                                        strTrim = strTrim2.substring(1, strTrim2.length() - 1).trim();
                                        if (!strTrim.isEmpty()) {
                                            this.f22998n = this.f22999o;
                                            this.f23000p = strTrim;
                                            z14 = true;
                                        }
                                    }
                                } else if (strTrim2.startsWith("«")) {
                                    strTrim = strTrim2.substring(1, strTrim2.length() - 1).trim();
                                    if (!strTrim.isEmpty()) {
                                        this.f22998n = this.f22999o;
                                        this.f23000p = strTrim;
                                        z14 = true;
                                    }
                                }
                            } else if (!strTrim2.startsWith("\"")) {
                                if (strTrim2.startsWith("«")) {
                                    strTrim = strTrim2.substring(1, strTrim2.length() - 1).trim();
                                    if (!strTrim.isEmpty()) {
                                        this.f22998n = this.f22999o;
                                        this.f23000p = strTrim;
                                        z14 = true;
                                    }
                                }
                            } else if (strTrim2.startsWith("«")) {
                                strTrim = strTrim2.substring(1, strTrim2.length() - 1).trim();
                                if (!strTrim.isEmpty()) {
                                    this.f22998n = this.f22999o;
                                    this.f23000p = strTrim;
                                    z14 = true;
                                }
                            }
                        } else if (!strTrim2.startsWith("- «")) {
                            if (strTrim2.length() != 1) {
                                if (!strTrim2.startsWith("\"")) {
                                    if (strTrim2.startsWith("«")) {
                                        strTrim = strTrim2.substring(1, strTrim2.length() - 1).trim();
                                        if (!strTrim.isEmpty()) {
                                            this.f22998n = this.f22999o;
                                            this.f23000p = strTrim;
                                            z14 = true;
                                        }
                                    }
                                } else if (strTrim2.startsWith("«")) {
                                    strTrim = strTrim2.substring(1, strTrim2.length() - 1).trim();
                                    if (!strTrim.isEmpty()) {
                                        this.f22998n = this.f22999o;
                                        this.f23000p = strTrim;
                                        z14 = true;
                                    }
                                }
                            } else if (!strTrim2.startsWith("\"")) {
                                if (strTrim2.startsWith("«")) {
                                    strTrim = strTrim2.substring(1, strTrim2.length() - 1).trim();
                                    if (!strTrim.isEmpty()) {
                                        this.f22998n = this.f22999o;
                                        this.f23000p = strTrim;
                                        z14 = true;
                                    }
                                }
                            } else if (strTrim2.startsWith("«")) {
                                strTrim = strTrim2.substring(1, strTrim2.length() - 1).trim();
                                if (!strTrim.isEmpty()) {
                                    this.f22998n = this.f22999o;
                                    this.f23000p = strTrim;
                                    z14 = true;
                                }
                            }
                        } else if (strTrim2.length() != 1) {
                            if (!strTrim2.startsWith("\"")) {
                                if (strTrim2.startsWith("«")) {
                                    strTrim = strTrim2.substring(1, strTrim2.length() - 1).trim();
                                    if (!strTrim.isEmpty()) {
                                        this.f22998n = this.f22999o;
                                        this.f23000p = strTrim;
                                        z14 = true;
                                    }
                                }
                            } else if (strTrim2.startsWith("«")) {
                                strTrim = strTrim2.substring(1, strTrim2.length() - 1).trim();
                                if (!strTrim.isEmpty()) {
                                    this.f22998n = this.f22999o;
                                    this.f23000p = strTrim;
                                    z14 = true;
                                }
                            }
                        } else if (!strTrim2.startsWith("\"")) {
                            if (strTrim2.startsWith("«")) {
                                strTrim = strTrim2.substring(1, strTrim2.length() - 1).trim();
                                if (!strTrim.isEmpty()) {
                                    this.f22998n = this.f22999o;
                                    this.f23000p = strTrim;
                                    z14 = true;
                                }
                            }
                        } else if (strTrim2.startsWith("«")) {
                            strTrim = strTrim2.substring(1, strTrim2.length() - 1).trim();
                            if (!strTrim.isEmpty()) {
                                this.f22998n = this.f22999o;
                                this.f23000p = strTrim;
                                z14 = true;
                            }
                        }
                    }
                    if (z14) {
                    }
                    if (z14) {
                        hashSet.add(Integer.valueOf(i22));
                    }
                    i22++;
                    z17 = z15;
                    str = str2;
                    i16 = 1;
                } else {
                    z11 = z10;
                }
                z12 = z11;
                z13 = true;
                if (!z12) {
                    androidx.lifecycle.s.f(strTrim2, arrayList5, z13);
                    size2 = arrayList5.size();
                    i14 = size2 - 1;
                    if (i14 > 0) {
                        i15 = size2 - 2;
                        if (androidx.lifecycle.s.l((String) arrayList5.get(i15))) {
                            if (i14 == 1) {
                                z12 = true;
                            } else {
                                hashSet2.add(Integer.valueOf(i22));
                            }
                            this.f22998n = this.f22999o;
                            this.f23001q = androidx.lifecycle.s.t(0, (String) arrayList5.get(i15));
                        }
                    }
                    z13 = true;
                }
                if (!z12) {
                    androidx.lifecycle.s.f(strTrim2, arrayList5, z13);
                    size = arrayList5.size();
                    i12 = size - 1;
                    if (i12 > 0) {
                        i13 = size - 2;
                        if (androidx.lifecycle.s.l((String) arrayList5.get(i13))) {
                            if (i12 == 1) {
                                z12 = true;
                            } else {
                                hashSet2.add(Integer.valueOf(i22));
                            }
                            this.f22998n = this.f22999o;
                            this.f23002r = androidx.lifecycle.s.t(0, (String) arrayList5.get(i13));
                        }
                    }
                    z13 = true;
                }
                if (z12) {
                    z14 = z12;
                    z15 = z17;
                    str2 = str;
                } else {
                    z14 = z12;
                    z15 = z17;
                    str2 = str;
                }
                if (!z14) {
                    androidx.lifecycle.s.f(strTrim2, arrayList5, z13);
                    if (arrayList5.size() >= 2) {
                        this.f22998n = this.f22999o;
                        this.f23002r = androidx.lifecycle.s.t(0, (String) arrayList5.get(1));
                        if (arrayList5.size() == 2) {
                            z16 = true;
                        } else {
                            z16 = false;
                        }
                        z14 = z16;
                    }
                    z13 = true;
                }
                if (!z14) {
                    androidx.lifecycle.s.f(strTrim2, arrayList5, z13);
                    if (arrayList5.size() == 2) {
                        z13 = true;
                    } else {
                        z13 = true;
                    }
                }
                if (!z14) {
                    androidx.lifecycle.s.f(strTrim2, arrayList5, z13);
                    if (arrayList5.size() != 2) {
                        if (arrayList5.size() != 3) {
                        }
                        z13 = true;
                    } else {
                        if (arrayList5.size() != 3) {
                        }
                        z13 = true;
                    }
                }
                if (!z14) {
                    androidx.lifecycle.s.f(strTrim2, arrayList5, z13);
                    while (i10 < arrayList5.size()) {
                        String str9 = (String) arrayList5.get(i10);
                        if (i10 > 0) {
                            i11 = i10 - 1;
                            if (androidx.lifecycle.s.l((String) arrayList5.get(i11))) {
                                this.f22998n = this.f22999o;
                                this.f23002r = androidx.lifecycle.s.t(0, (String) arrayList5.get(i11));
                            }
                        }
                        if (i10 != arrayList5.size() - 1) {
                        }
                    }
                    z13 = true;
                }
                if (!z14) {
                    if (!strTrim2.startsWith("- \"")) {
                        if (!strTrim2.startsWith("- «")) {
                            if (strTrim2.length() != 1) {
                                if (!strTrim2.startsWith("\"")) {
                                    if (strTrim2.startsWith("«")) {
                                        strTrim = strTrim2.substring(1, strTrim2.length() - 1).trim();
                                        if (!strTrim.isEmpty()) {
                                            this.f22998n = this.f22999o;
                                            this.f23000p = strTrim;
                                            z14 = true;
                                        }
                                    }
                                } else if (strTrim2.startsWith("«")) {
                                    strTrim = strTrim2.substring(1, strTrim2.length() - 1).trim();
                                    if (!strTrim.isEmpty()) {
                                        this.f22998n = this.f22999o;
                                        this.f23000p = strTrim;
                                        z14 = true;
                                    }
                                }
                            } else if (!strTrim2.startsWith("\"")) {
                                if (strTrim2.startsWith("«")) {
                                    strTrim = strTrim2.substring(1, strTrim2.length() - 1).trim();
                                    if (!strTrim.isEmpty()) {
                                        this.f22998n = this.f22999o;
                                        this.f23000p = strTrim;
                                        z14 = true;
                                    }
                                }
                            } else if (strTrim2.startsWith("«")) {
                                strTrim = strTrim2.substring(1, strTrim2.length() - 1).trim();
                                if (!strTrim.isEmpty()) {
                                    this.f22998n = this.f22999o;
                                    this.f23000p = strTrim;
                                    z14 = true;
                                }
                            }
                        } else if (strTrim2.length() != 1) {
                            if (!strTrim2.startsWith("\"")) {
                                if (strTrim2.startsWith("«")) {
                                    strTrim = strTrim2.substring(1, strTrim2.length() - 1).trim();
                                    if (!strTrim.isEmpty()) {
                                        this.f22998n = this.f22999o;
                                        this.f23000p = strTrim;
                                        z14 = true;
                                    }
                                }
                            } else if (strTrim2.startsWith("«")) {
                                strTrim = strTrim2.substring(1, strTrim2.length() - 1).trim();
                                if (!strTrim.isEmpty()) {
                                    this.f22998n = this.f22999o;
                                    this.f23000p = strTrim;
                                    z14 = true;
                                }
                            }
                        } else if (!strTrim2.startsWith("\"")) {
                            if (strTrim2.startsWith("«")) {
                                strTrim = strTrim2.substring(1, strTrim2.length() - 1).trim();
                                if (!strTrim.isEmpty()) {
                                    this.f22998n = this.f22999o;
                                    this.f23000p = strTrim;
                                    z14 = true;
                                }
                            }
                        } else if (strTrim2.startsWith("«")) {
                            strTrim = strTrim2.substring(1, strTrim2.length() - 1).trim();
                            if (!strTrim.isEmpty()) {
                                this.f22998n = this.f22999o;
                                this.f23000p = strTrim;
                                z14 = true;
                            }
                        }
                    } else if (!strTrim2.startsWith("- «")) {
                        if (strTrim2.length() != 1) {
                            if (!strTrim2.startsWith("\"")) {
                                if (strTrim2.startsWith("«")) {
                                    strTrim = strTrim2.substring(1, strTrim2.length() - 1).trim();
                                    if (!strTrim.isEmpty()) {
                                        this.f22998n = this.f22999o;
                                        this.f23000p = strTrim;
                                        z14 = true;
                                    }
                                }
                            } else if (strTrim2.startsWith("«")) {
                                strTrim = strTrim2.substring(1, strTrim2.length() - 1).trim();
                                if (!strTrim.isEmpty()) {
                                    this.f22998n = this.f22999o;
                                    this.f23000p = strTrim;
                                    z14 = true;
                                }
                            }
                        } else if (!strTrim2.startsWith("\"")) {
                            if (strTrim2.startsWith("«")) {
                                strTrim = strTrim2.substring(1, strTrim2.length() - 1).trim();
                                if (!strTrim.isEmpty()) {
                                    this.f22998n = this.f22999o;
                                    this.f23000p = strTrim;
                                    z14 = true;
                                }
                            }
                        } else if (strTrim2.startsWith("«")) {
                            strTrim = strTrim2.substring(1, strTrim2.length() - 1).trim();
                            if (!strTrim.isEmpty()) {
                                this.f22998n = this.f22999o;
                                this.f23000p = strTrim;
                                z14 = true;
                            }
                        }
                    } else if (strTrim2.length() != 1) {
                        if (!strTrim2.startsWith("\"")) {
                            if (strTrim2.startsWith("«")) {
                                strTrim = strTrim2.substring(1, strTrim2.length() - 1).trim();
                                if (!strTrim.isEmpty()) {
                                    this.f22998n = this.f22999o;
                                    this.f23000p = strTrim;
                                    z14 = true;
                                }
                            }
                        } else if (strTrim2.startsWith("«")) {
                            strTrim = strTrim2.substring(1, strTrim2.length() - 1).trim();
                            if (!strTrim.isEmpty()) {
                                this.f22998n = this.f22999o;
                                this.f23000p = strTrim;
                                z14 = true;
                            }
                        }
                    } else if (!strTrim2.startsWith("\"")) {
                        if (strTrim2.startsWith("«")) {
                            strTrim = strTrim2.substring(1, strTrim2.length() - 1).trim();
                            if (!strTrim.isEmpty()) {
                                this.f22998n = this.f22999o;
                                this.f23000p = strTrim;
                                z14 = true;
                            }
                        }
                    } else if (strTrim2.startsWith("«")) {
                        strTrim = strTrim2.substring(1, strTrim2.length() - 1).trim();
                        if (!strTrim.isEmpty()) {
                            this.f22998n = this.f22999o;
                            this.f23000p = strTrim;
                            z14 = true;
                        }
                    }
                }
                if (z14) {
                }
                if (z14) {
                    hashSet.add(Integer.valueOf(i22));
                }
                i22++;
                z17 = z15;
                str = str2;
                i16 = 1;
            } else {
                z11 = z10;
            }
            z12 = z11;
            z13 = false;
            if (!z12) {
                androidx.lifecycle.s.f(strTrim2, arrayList5, z13);
                size2 = arrayList5.size();
                i14 = size2 - 1;
                if (i14 > 0) {
                    i15 = size2 - 2;
                    if (androidx.lifecycle.s.l((String) arrayList5.get(i15))) {
                        if (i14 == 1) {
                            z12 = true;
                        } else {
                            hashSet2.add(Integer.valueOf(i22));
                        }
                        this.f22998n = this.f22999o;
                        this.f23001q = androidx.lifecycle.s.t(0, (String) arrayList5.get(i15));
                    }
                }
                z13 = true;
            }
            if (!z12) {
                androidx.lifecycle.s.f(strTrim2, arrayList5, z13);
                size = arrayList5.size();
                i12 = size - 1;
                if (i12 > 0) {
                    i13 = size - 2;
                    if (androidx.lifecycle.s.l((String) arrayList5.get(i13))) {
                        if (i12 == 1) {
                            z12 = true;
                        } else {
                            hashSet2.add(Integer.valueOf(i22));
                        }
                        this.f22998n = this.f22999o;
                        this.f23002r = androidx.lifecycle.s.t(0, (String) arrayList5.get(i13));
                    }
                }
                z13 = true;
            }
            if (z12) {
                z14 = z12;
                z15 = z17;
                str2 = str;
            } else {
                z14 = z12;
                z15 = z17;
                str2 = str;
            }
            if (!z14) {
                androidx.lifecycle.s.f(strTrim2, arrayList5, z13);
                if (arrayList5.size() >= 2) {
                    this.f22998n = this.f22999o;
                    this.f23002r = androidx.lifecycle.s.t(0, (String) arrayList5.get(1));
                    if (arrayList5.size() == 2) {
                        z16 = true;
                    } else {
                        z16 = false;
                    }
                    z14 = z16;
                }
                z13 = true;
            }
            if (!z14) {
                androidx.lifecycle.s.f(strTrim2, arrayList5, z13);
                if (arrayList5.size() == 2) {
                    z13 = true;
                } else {
                    z13 = true;
                }
            }
            if (!z14) {
                androidx.lifecycle.s.f(strTrim2, arrayList5, z13);
                if (arrayList5.size() != 2) {
                    if (arrayList5.size() != 3) {
                    }
                    z13 = true;
                } else {
                    if (arrayList5.size() != 3) {
                    }
                    z13 = true;
                }
            }
            if (!z14) {
                androidx.lifecycle.s.f(strTrim2, arrayList5, z13);
                while (i10 < arrayList5.size()) {
                    String str10 = (String) arrayList5.get(i10);
                    if (i10 > 0) {
                        i11 = i10 - 1;
                        if (androidx.lifecycle.s.l((String) arrayList5.get(i11))) {
                            this.f22998n = this.f22999o;
                            this.f23002r = androidx.lifecycle.s.t(0, (String) arrayList5.get(i11));
                        }
                    }
                    if (i10 != arrayList5.size() - 1) {
                    }
                }
                z13 = true;
            }
            if (!z14) {
                if (!strTrim2.startsWith("- \"")) {
                    if (!strTrim2.startsWith("- «")) {
                        if (strTrim2.length() != 1) {
                            if (!strTrim2.startsWith("\"")) {
                                if (strTrim2.startsWith("«")) {
                                    strTrim = strTrim2.substring(1, strTrim2.length() - 1).trim();
                                    if (!strTrim.isEmpty()) {
                                        this.f22998n = this.f22999o;
                                        this.f23000p = strTrim;
                                        z14 = true;
                                    }
                                }
                            } else if (strTrim2.startsWith("«")) {
                                strTrim = strTrim2.substring(1, strTrim2.length() - 1).trim();
                                if (!strTrim.isEmpty()) {
                                    this.f22998n = this.f22999o;
                                    this.f23000p = strTrim;
                                    z14 = true;
                                }
                            }
                        } else if (!strTrim2.startsWith("\"")) {
                            if (strTrim2.startsWith("«")) {
                                strTrim = strTrim2.substring(1, strTrim2.length() - 1).trim();
                                if (!strTrim.isEmpty()) {
                                    this.f22998n = this.f22999o;
                                    this.f23000p = strTrim;
                                    z14 = true;
                                }
                            }
                        } else if (strTrim2.startsWith("«")) {
                            strTrim = strTrim2.substring(1, strTrim2.length() - 1).trim();
                            if (!strTrim.isEmpty()) {
                                this.f22998n = this.f22999o;
                                this.f23000p = strTrim;
                                z14 = true;
                            }
                        }
                    } else if (strTrim2.length() != 1) {
                        if (!strTrim2.startsWith("\"")) {
                            if (strTrim2.startsWith("«")) {
                                strTrim = strTrim2.substring(1, strTrim2.length() - 1).trim();
                                if (!strTrim.isEmpty()) {
                                    this.f22998n = this.f22999o;
                                    this.f23000p = strTrim;
                                    z14 = true;
                                }
                            }
                        } else if (strTrim2.startsWith("«")) {
                            strTrim = strTrim2.substring(1, strTrim2.length() - 1).trim();
                            if (!strTrim.isEmpty()) {
                                this.f22998n = this.f22999o;
                                this.f23000p = strTrim;
                                z14 = true;
                            }
                        }
                    } else if (!strTrim2.startsWith("\"")) {
                        if (strTrim2.startsWith("«")) {
                            strTrim = strTrim2.substring(1, strTrim2.length() - 1).trim();
                            if (!strTrim.isEmpty()) {
                                this.f22998n = this.f22999o;
                                this.f23000p = strTrim;
                                z14 = true;
                            }
                        }
                    } else if (strTrim2.startsWith("«")) {
                        strTrim = strTrim2.substring(1, strTrim2.length() - 1).trim();
                        if (!strTrim.isEmpty()) {
                            this.f22998n = this.f22999o;
                            this.f23000p = strTrim;
                            z14 = true;
                        }
                    }
                } else if (!strTrim2.startsWith("- «")) {
                    if (strTrim2.length() != 1) {
                        if (!strTrim2.startsWith("\"")) {
                            if (strTrim2.startsWith("«")) {
                                strTrim = strTrim2.substring(1, strTrim2.length() - 1).trim();
                                if (!strTrim.isEmpty()) {
                                    this.f22998n = this.f22999o;
                                    this.f23000p = strTrim;
                                    z14 = true;
                                }
                            }
                        } else if (strTrim2.startsWith("«")) {
                            strTrim = strTrim2.substring(1, strTrim2.length() - 1).trim();
                            if (!strTrim.isEmpty()) {
                                this.f22998n = this.f22999o;
                                this.f23000p = strTrim;
                                z14 = true;
                            }
                        }
                    } else if (!strTrim2.startsWith("\"")) {
                        if (strTrim2.startsWith("«")) {
                            strTrim = strTrim2.substring(1, strTrim2.length() - 1).trim();
                            if (!strTrim.isEmpty()) {
                                this.f22998n = this.f22999o;
                                this.f23000p = strTrim;
                                z14 = true;
                            }
                        }
                    } else if (strTrim2.startsWith("«")) {
                        strTrim = strTrim2.substring(1, strTrim2.length() - 1).trim();
                        if (!strTrim.isEmpty()) {
                            this.f22998n = this.f22999o;
                            this.f23000p = strTrim;
                            z14 = true;
                        }
                    }
                } else if (strTrim2.length() != 1) {
                    if (!strTrim2.startsWith("\"")) {
                        if (strTrim2.startsWith("«")) {
                            strTrim = strTrim2.substring(1, strTrim2.length() - 1).trim();
                            if (!strTrim.isEmpty()) {
                                this.f22998n = this.f22999o;
                                this.f23000p = strTrim;
                                z14 = true;
                            }
                        }
                    } else if (strTrim2.startsWith("«")) {
                        strTrim = strTrim2.substring(1, strTrim2.length() - 1).trim();
                        if (!strTrim.isEmpty()) {
                            this.f22998n = this.f22999o;
                            this.f23000p = strTrim;
                            z14 = true;
                        }
                    }
                } else if (!strTrim2.startsWith("\"")) {
                    if (strTrim2.startsWith("«")) {
                        strTrim = strTrim2.substring(1, strTrim2.length() - 1).trim();
                        if (!strTrim.isEmpty()) {
                            this.f22998n = this.f22999o;
                            this.f23000p = strTrim;
                            z14 = true;
                        }
                    }
                } else if (strTrim2.startsWith("«")) {
                    strTrim = strTrim2.substring(1, strTrim2.length() - 1).trim();
                    if (!strTrim.isEmpty()) {
                        this.f22998n = this.f22999o;
                        this.f23000p = strTrim;
                        z14 = true;
                    }
                }
            }
            if (z14) {
            }
            if (z14) {
                hashSet.add(Integer.valueOf(i22));
            }
            i22++;
            z17 = z15;
            str = str2;
            i16 = 1;
        }
        if (!hashSet2.isEmpty()) {
            for (Integer num2 : hashSet2) {
                String str11 = (String) arrayList3.get(num2.intValue());
                int iLastIndexOf3 = str11.lastIndexOf(44);
                if (iLastIndexOf3 != -1) {
                    arrayList3.set(num2.intValue(), str11.substring(0, iLastIndexOf3).trim());
                }
            }
        }
        for (Map.Entry entry : treeMap.entrySet()) {
            int iIntValue = ((Integer) entry.getKey()).intValue();
            int iIntValue2 = ((Integer) entry.getValue()).intValue();
            for (int i31 = 0; i31 < iIntValue2; i31++) {
                String str12 = (String) arrayList3.get(iIntValue);
                int iLastIndexOf4 = str12.lastIndexOf(32);
                if (iLastIndexOf4 != -1) {
                    arrayList3.set(iIntValue, str12.substring(0, iLastIndexOf4).trim());
                }
            }
        }
        StringBuilder sb3 = this.f22991f;
        if (sb3 == null) {
            sb3 = new StringBuilder(arrayList3.size() * 10);
        } else {
            sb3.delete(0, sb3.length());
        }
        for (int i32 = 0; i32 < arrayList3.size(); i32++) {
            if (hashSet == null || !hashSet.contains(Integer.valueOf(i32))) {
                if (sb3.length() != 0) {
                    sb3.append(". ");
                }
                sb3.append((String) arrayList3.get(i32));
            }
        }
        String string2 = sb3.toString();
        this.f22997m = string2;
        if (!string2.isEmpty()) {
            char c10 = '\"';
            if (this.f22997m.charAt(0) == '\"') {
                String str13 = this.f22997m;
                int i33 = 0;
                int i34 = 0;
                while (i33 < str13.length()) {
                    if (str13.charAt(i33) == c10) {
                        i34++;
                    }
                    i33++;
                    c10 = '\"';
                }
                if (i34 == 2) {
                    String str14 = this.f22997m;
                    if (str14.charAt(str14.length() - 1) == '\"') {
                        String str15 = this.f22997m;
                        this.f22997m = str15.substring(1, str15.length() - 1).trim();
                    } else {
                        int iIndexOf6 = this.f22997m.indexOf(34, 1);
                        if (iIndexOf6 != -1) {
                            String strTrim6 = this.f22997m.substring(1, iIndexOf6).trim();
                            String strSubstring3 = this.f22997m.substring(iIndexOf6 + 1);
                            if (strSubstring3.startsWith(" ")) {
                                StringBuilder sbF = androidx.appcompat.app.t.f(strTrim6, " ");
                                sbF.append(strSubstring3.trim());
                                this.f22997m = sbF.toString().trim();
                            } else {
                                StringBuilder sbD = androidx.appcompat.app.q.d(strTrim6);
                                sbD.append(strSubstring3.trim());
                                this.f22997m = sbD.toString().trim();
                            }
                        }
                    }
                }
            }
        }
        if (!this.f22997m.isEmpty() && this.f22997m.charAt(0) == 171) {
            String str16 = this.f22997m;
            int i35 = 0;
            for (int i36 = 0; i36 < str16.length(); i36++) {
                if (str16.charAt(i36) == 171) {
                    i35++;
                }
            }
            if (i35 == 1) {
                String str17 = this.f22997m;
                if (str17.charAt(str17.length() - 1) == 187) {
                    String str18 = this.f22997m;
                    this.f22997m = str18.substring(1, str18.length() - 1).trim();
                } else {
                    int iIndexOf7 = this.f22997m.indexOf(187, 1);
                    if (iIndexOf7 != -1) {
                        String strTrim7 = this.f22997m.substring(1, iIndexOf7).trim();
                        String strSubstring4 = this.f22997m.substring(iIndexOf7 + 1);
                        if (strSubstring4.startsWith(" ")) {
                            StringBuilder sbF2 = androidx.appcompat.app.t.f(strTrim7, " ");
                            sbF2.append(strSubstring4.trim());
                            this.f22997m = sbF2.toString().trim();
                        } else {
                            StringBuilder sbD2 = androidx.appcompat.app.q.d(strTrim7);
                            sbD2.append(strSubstring4.trim());
                            this.f22997m = sbD2.toString().trim();
                        }
                    }
                }
            }
        }
        if (this.f22997m.length() > 0) {
            String str19 = this.f22997m;
            if (str19.charAt(str19.length() - 1) == '-') {
                String str20 = this.f22997m;
                this.f22997m = str20.substring(0, str20.length() - 1).trim();
            }
        }
        while (!this.f22997m.isEmpty()) {
            String str21 = this.f22997m;
            if (str21.charAt(str21.length() - 1) != '.') {
                break;
            }
            String str22 = this.f22997m;
            this.f22997m = str22.substring(0, str22.length() - 1).trim();
        }
        if (this.f22997m.equalsIgnoreCase(this.f23000p)) {
            this.f23000p = null;
        }
    }

    public final void b(String str) {
        int iIndexOf = str.indexOf(34);
        int iLastIndexOf = str.lastIndexOf(34);
        if (iIndexOf == -1 || iLastIndexOf == -1 || iIndexOf >= iLastIndexOf) {
            char cCharAt = str.charAt(0);
            if (cCharAt < '0' || cCharAt > '9') {
                this.f23000p = str;
            }
        } else {
            this.f22998n = this.f22999o;
            this.f23000p = str.substring(iIndexOf + 1, iLastIndexOf);
        }
        if (this.f22995k) {
            String strSubstring = str.substring(0, str.indexOf(" серия"));
            if (strSubstring.endsWith("-я")) {
                strSubstring = androidx.appcompat.widget.z.d(2, 0, strSubstring);
            } else if (strSubstring.length() > 2 && strSubstring.charAt(strSubstring.length() - 1) == 1103 && androidx.lifecycle.s.m(strSubstring.charAt(strSubstring.length() - 2))) {
                strSubstring = androidx.appcompat.widget.z.d(1, 0, strSubstring);
            }
            if (!strSubstring.isEmpty() && androidx.lifecycle.s.m(strSubstring.charAt(strSubstring.length() - 1))) {
                int length = strSubstring.length() - 1;
                while (length >= 0) {
                    char cCharAt2 = strSubstring.charAt(length);
                    if (cCharAt2 < '0' || cCharAt2 > '9') {
                        break;
                    } else {
                        length--;
                    }
                }
                this.f22998n = this.f22999o;
                this.f23001q = androidx.lifecycle.s.t(0, strSubstring.substring(length + 1));
            }
        }
        if (this.f23000p != null || str.indexOf(45) <= 0) {
            return;
        }
        ArrayList arrayList = this.j;
        androidx.lifecycle.s.p(str, '-', arrayList);
        if (arrayList.size() >= 1) {
            String str2 = (String) a9.b.b(1, arrayList);
            if (str2.startsWith(" ")) {
                this.f23000p = str2.trim();
            }
        }
    }

    public final void c(fg.c cVar, int i10) {
        int i11 = 0;
        this.f22998n = 0;
        int i12 = 2;
        if (i10 != 1 && i10 != 2) {
            i12 = 4;
            if (i10 != 4) {
                i12 = 5;
                if (i10 != 5) {
                    i12 = 3;
                }
            }
        }
        this.f22999o = i12;
        this.f23003s = 0;
        this.u = 0;
        if (androidx.mediarouter.media.x.e(cVar)) {
            this.f22997m = cVar.f22868a;
            this.f23000p = cVar.f22878l;
            this.f23001q = cVar.f22877k;
            this.f23002r = cVar.j;
            this.f23003s = cVar.f22881o;
            this.u = cVar.f22873f;
        }
        ArrayList arrayList = this.f23004t;
        arrayList.clear();
        try {
            a();
        } catch (Exception e10) {
            og.b0.b(e10);
        }
        boolean z10 = this.f22996l;
        if (androidx.mediarouter.media.x.e(cVar)) {
            if (z10) {
                cVar.f22868a = this.f22997m.isEmpty() ? cVar.f22868a : this.f22997m;
            }
            cVar.j = this.f23002r;
            cVar.f22877k = this.f23001q;
            cVar.f22878l = this.f23000p;
            cVar.f22881o = this.f23003s;
            int i13 = this.u;
            if (i13 != 0) {
                cVar.f22873f = i13;
            }
            int i14 = this.f22998n;
            if (i14 != 0) {
                cc.n nVar = og.k.f30046a;
                String str = vh.z.c() ? (String) ((Map) og.k.f30048c.getValue()).get(Integer.valueOf(i14)) : (String) ((Map) og.k.f30047b.getValue()).get(Integer.valueOf(i14));
                if (str != null && !arrayList.contains(str)) {
                    arrayList.add(str);
                }
            }
            if (arrayList.isEmpty()) {
                return;
            }
            List<String> listG = cVar.g();
            int size = arrayList.size();
            while (i11 < size) {
                Object obj = arrayList.get(i11);
                i11++;
                listG = fg.c.a((String) obj, listG);
            }
            cVar.f22870c = listG;
        }
    }
}
