package hh;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;

/* JADX INFO: loaded from: classes4.dex */
public final class y {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final List f24137m = Arrays.asList("cinema", "film", "group", "pictures", "productions", "series", "studio");

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ArrayList f24138a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final StringBuilder f24139b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final LinkedHashSet f24140c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final LinkedHashSet f24141d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final LinkedHashSet f24142e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final LinkedHashSet f24143f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final ArrayList f24144g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ArrayList f24145h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f24146i;
    public double j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ArrayList f24147k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final boolean f24148l;

    public y() {
        boolean zC = vh.z.c();
        this.f24138a = new ArrayList();
        this.f24139b = new StringBuilder(500);
        this.f24140c = new LinkedHashSet();
        this.f24141d = new LinkedHashSet();
        this.f24142e = new LinkedHashSet();
        this.f24143f = new LinkedHashSet();
        this.f24144g = new ArrayList();
        this.f24145h = new ArrayList();
        this.f24147k = new ArrayList();
        this.f24148l = zC;
    }

    public final boolean a(String str, String str2, Set<String> set) {
        if (set == null || !str.startsWith(str2)) {
            return false;
        }
        if (str.endsWith("…")) {
            str = androidx.appcompat.widget.z.d(1, 0, str);
        }
        Iterator it = androidx.lifecycle.s.p(str.substring(str2.length()), ',', this.f24147k).iterator();
        while (it.hasNext()) {
            String strTrim = ((String) it.next()).trim();
            if (strTrim.endsWith(" и др")) {
                strTrim = androidx.appcompat.widget.z.d(5, 0, strTrim);
            }
            if (strTrim.endsWith(" и другие")) {
                strTrim = androidx.appcompat.widget.z.d(9, 0, strTrim);
            }
            if (!strTrim.isEmpty()) {
                set.add(strTrim);
            }
        }
        return true;
    }

    /* JADX WARN: Code duplicated, block: B:104:0x01e7  */
    /* JADX WARN: Code duplicated, block: B:132:0x027f A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:138:0x0294  */
    /* JADX WARN: Code duplicated, block: B:140:0x0297  */
    /* JADX WARN: Code duplicated, block: B:143:0x029f  */
    /* JADX WARN: Code duplicated, block: B:145:0x02a9  */
    /* JADX WARN: Code duplicated, block: B:149:0x02be  */
    /* JADX WARN: Code duplicated, block: B:150:0x02c0  */
    /* JADX WARN: Code duplicated, block: B:152:0x02c3  */
    /* JADX WARN: Code duplicated, block: B:155:0x02ce  */
    /* JADX WARN: Code duplicated, block: B:157:0x02d6  */
    /* JADX WARN: Code duplicated, block: B:159:0x02df  */
    /* JADX WARN: Code duplicated, block: B:163:0x02f1  */
    /* JADX WARN: Code duplicated, block: B:165:0x02f7  */
    /* JADX WARN: Code duplicated, block: B:168:0x0302 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:174:0x0310  */
    /* JADX WARN: Code duplicated, block: B:221:0x01a7 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:234:0x02ad A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:71:0x012e  */
    /* JADX WARN: Code duplicated, block: B:86:0x0195  */
    public final void b(fg.c cVar) {
        ArrayList arrayList;
        int i10;
        boolean z10;
        boolean z11;
        int i11;
        boolean z12;
        String str;
        int i12;
        int i13;
        int i14;
        int i15;
        int iIndexOf;
        int i16;
        int size;
        int i17;
        Object obj;
        String strI = cVar.i();
        if (strI == null || strI.isEmpty()) {
            return;
        }
        if (!this.f24148l) {
            cVar.f22869b = strI.trim();
            return;
        }
        LinkedHashSet linkedHashSet = this.f24140c;
        linkedHashSet.clear();
        LinkedHashSet linkedHashSet2 = this.f24141d;
        linkedHashSet2.clear();
        LinkedHashSet linkedHashSet3 = this.f24142e;
        linkedHashSet3.clear();
        LinkedHashSet linkedHashSet4 = this.f24143f;
        linkedHashSet4.clear();
        StringBuilder sb2 = this.f24139b;
        sb2.delete(0, sb2.length());
        this.f24146i = 0;
        this.j = 0.0d;
        ArrayList arrayList2 = this.f24138a;
        arrayList2.clear();
        String strI2 = cVar.i();
        if (strI2 != null) {
            if (strI2.contains("\\n")) {
                strI2 = strI2.replace("\\n", "\n");
            }
            if (strI2.contains("\n")) {
                androidx.lifecycle.s.r(strI2.replace('\n', '.'), arrayList2);
            } else {
                androidx.lifecycle.s.r(strI2, arrayList2);
            }
            int size2 = arrayList2.size();
            int i18 = 0;
            int i19 = 0;
            while (i19 < size2) {
                Object obj2 = arrayList2.get(i19);
                i19++;
                if (!((String) obj2).isEmpty()) {
                    i18++;
                }
            }
            int size3 = arrayList2.size();
            int i20 = 0;
            int i21 = 0;
            while (i21 < size3) {
                Object obj3 = arrayList2.get(i21);
                i21++;
                String str2 = (String) obj3;
                if (!str2.isEmpty()) {
                    i20++;
                    int iIndexOf2 = str2.indexOf(58);
                    ArrayList arrayList3 = this.f24144g;
                    if (iIndexOf2 <= 0) {
                        arrayList = arrayList2;
                        if (str2.length() != 6 && str2.endsWith(" г") && androidx.lifecycle.s.m(str2.charAt(0))) {
                            this.f24146i = androidx.lifecycle.s.t(0, str2.substring(0, 4));
                            i10 = size3;
                        } else if (i20 < 5 || ((iIndexOf = str2.indexOf(44)) <= 0 && str2.contains(" "))) {
                            i10 = size3;
                            if (linkedHashSet3.isEmpty() || i20 != i18 || str2.indexOf(44) == -1 || str2.indexOf(58) != -1) {
                                z10 = false;
                            } else {
                                z10 = true;
                            }
                            if (z10) {
                                i13 = 0;
                                i14 = 0;
                                while (i14 < str2.length()) {
                                    i15 = i13;
                                    if (str2.charAt(i14) == ',') {
                                        i15++;
                                    }
                                    i14++;
                                    i13 = i15;
                                }
                                if (str2.length() / i13 >= 17) {
                                    z11 = false;
                                } else {
                                    z11 = z10;
                                }
                            } else {
                                z11 = z10;
                            }
                            if (z11) {
                                androidx.lifecycle.s.s(str2, arrayList3);
                                z12 = false;
                                for (i11 = 0; i11 < arrayList3.size(); i11 = i12 + 1) {
                                    str = (String) arrayList3.get(i11);
                                    if (z12) {
                                        i12 = i11;
                                    } else {
                                        i12 = i11;
                                        if (str.length() != 4 && androidx.lifecycle.s.l(str)) {
                                            this.f24146i = androidx.lifecycle.s.t(0, str);
                                            z12 = true;
                                        }
                                    }
                                    if (!z12 && str.length() >= 3) {
                                        linkedHashSet3.add(str);
                                    }
                                }
                                if (z12) {
                                }
                            }
                            if (sb2.length() > 0) {
                                sb2.append(' ');
                            }
                            sb2.append(str2);
                            sb2.append('.');
                        } else {
                            ArrayList arrayList4 = this.f24147k;
                            if (iIndexOf > 0) {
                                androidx.lifecycle.s.p(str2, ',', arrayList4);
                                if (str2.length() / arrayList4.size() > 10) {
                                    i10 = size3;
                                }
                                if (linkedHashSet3.isEmpty()) {
                                    z10 = false;
                                } else {
                                    z10 = false;
                                }
                                if (z10) {
                                    i13 = 0;
                                    i14 = 0;
                                    while (i14 < str2.length()) {
                                        i15 = i13;
                                        if (str2.charAt(i14) == ',') {
                                            i15++;
                                        }
                                        i14++;
                                        i13 = i15;
                                    }
                                    if (str2.length() / i13 >= 17) {
                                        z11 = false;
                                    } else {
                                        z11 = z10;
                                    }
                                } else {
                                    z11 = z10;
                                }
                                if (z11) {
                                    androidx.lifecycle.s.s(str2, arrayList3);
                                    z12 = false;
                                    while (i11 < arrayList3.size()) {
                                        str = (String) arrayList3.get(i11);
                                        if (z12) {
                                            i12 = i11;
                                            if (str.length() != 4) {
                                            }
                                        } else {
                                            i12 = i11;
                                        }
                                        if (!z12) {
                                            linkedHashSet3.add(str);
                                        }
                                    }
                                    if (z12) {
                                    }
                                }
                                if (sb2.length() > 0) {
                                    sb2.append(' ');
                                }
                                sb2.append(str2);
                                sb2.append('.');
                            } else {
                                arrayList4.clear();
                                arrayList4.add(str2);
                            }
                            int size4 = arrayList4.size();
                            int i22 = 0;
                            boolean z13 = false;
                            while (i22 < size4) {
                                Object obj4 = arrayList4.get(i22);
                                i22++;
                                int i23 = size4;
                                String strTrim = ((String) obj4).trim();
                                ArrayList arrayList5 = arrayList4;
                                int i24 = size3;
                                if (strTrim.length() >= 4 && strTrim.length() < 6 && androidx.lifecycle.s.m(strTrim.charAt(0)) && androidx.lifecycle.s.m(strTrim.charAt(1)) && androidx.lifecycle.s.m(strTrim.charAt(2)) && androidx.lifecycle.s.m(strTrim.charAt(3))) {
                                    this.f24146i = androidx.lifecycle.s.t(0, strTrim.substring(0, 4));
                                    z13 = true;
                                }
                                arrayList4 = arrayList5;
                                size4 = i23;
                                size3 = i24;
                            }
                            i10 = size3;
                            if (!z13) {
                                if (linkedHashSet3.isEmpty()) {
                                    z10 = false;
                                } else {
                                    z10 = false;
                                }
                                if (z10) {
                                    i13 = 0;
                                    i14 = 0;
                                    while (i14 < str2.length()) {
                                        i15 = i13;
                                        if (str2.charAt(i14) == ',') {
                                            i15++;
                                        }
                                        i14++;
                                        i13 = i15;
                                    }
                                    if (str2.length() / i13 >= 17) {
                                        z11 = false;
                                    } else {
                                        z11 = z10;
                                    }
                                } else {
                                    z11 = z10;
                                }
                                if (z11) {
                                    androidx.lifecycle.s.s(str2, arrayList3);
                                    z12 = false;
                                    while (i11 < arrayList3.size()) {
                                        str = (String) arrayList3.get(i11);
                                        if (z12) {
                                            i12 = i11;
                                            if (str.length() != 4) {
                                            }
                                        } else {
                                            i12 = i11;
                                        }
                                        if (!z12) {
                                            linkedHashSet3.add(str);
                                        }
                                    }
                                    if (z12) {
                                    }
                                }
                                if (sb2.length() > 0) {
                                    sb2.append(' ');
                                }
                                sb2.append(str2);
                                sb2.append('.');
                            }
                        }
                    } else {
                        if (a(str2, "Режиссер: ", linkedHashSet) || a(str2, "Режиссер(ы): ", linkedHashSet) || a(str2, "Реж.: ", linkedHashSet) || a(str2, "В ролях: ", linkedHashSet2) || a(str2, "Вед.: ", linkedHashSet2) || a(str2, "Жанр: ", linkedHashSet3) || str2.startsWith("Название: ") || str2.startsWith("Оригинальное название: ")) {
                            arrayList = arrayList2;
                        } else {
                            if (str2.startsWith("Производство: ") || str2.startsWith("Пр-во: ")) {
                                String strTrim2 = ((String) androidx.lifecycle.s.p(str2, ':', null).get(1)).trim();
                                ArrayList arrayList6 = this.f24145h;
                                androidx.lifecycle.s.q(strTrim2, arrayList6);
                                if (arrayList6.size() > 1) {
                                    androidx.lifecycle.s.s((String) arrayList6.get(1), arrayList3);
                                    if (!arrayList3.isEmpty()) {
                                        String str3 = (String) arrayList3.get(0);
                                        arrayList = arrayList2;
                                        if (str3.length() == 4 && androidx.lifecycle.s.l(str3)) {
                                            i16 = 0;
                                            this.f24146i = androidx.lifecycle.s.t(0, str3);
                                        }
                                        androidx.lifecycle.s.s(((String) arrayList6.get(i16)).trim(), arrayList3);
                                        size = arrayList3.size();
                                        i17 = 0;
                                        do {
                                            if (i17 < size) {
                                                linkedHashSet4.addAll(arrayList3);
                                                break;
                                            } else {
                                                obj = arrayList3.get(i17);
                                                i17++;
                                            }
                                        } while (!f24137m.contains((String) obj));
                                    }
                                } else {
                                    arrayList = arrayList2;
                                }
                                i16 = 0;
                                androidx.lifecycle.s.s(((String) arrayList6.get(i16)).trim(), arrayList3);
                                size = arrayList3.size();
                                i17 = 0;
                                do {
                                    if (i17 < size) {
                                        linkedHashSet4.addAll(arrayList3);
                                        break;
                                    } else {
                                        obj = arrayList3.get(i17);
                                        i17++;
                                    }
                                } while (!f24137m.contains((String) obj));
                            } else if (str2.startsWith("Рейтинг кинопоиска:")) {
                                String strTrim3 = str2.substring(19).trim();
                                if (!strTrim3.isEmpty()) {
                                    double d10 = this.j;
                                    try {
                                        d10 = Double.parseDouble(strTrim3);
                                    } catch (NumberFormatException unused) {
                                    }
                                    this.j = d10;
                                }
                            } else {
                                arrayList = arrayList2;
                                if (str2.length() != 6) {
                                }
                                if (i20 < 5) {
                                    i10 = size3;
                                    if (linkedHashSet3.isEmpty()) {
                                        z10 = false;
                                    } else {
                                        z10 = false;
                                    }
                                    if (z10) {
                                        i13 = 0;
                                        i14 = 0;
                                        while (i14 < str2.length()) {
                                            i15 = i13;
                                            if (str2.charAt(i14) == ',') {
                                                i15++;
                                            }
                                            i14++;
                                            i13 = i15;
                                        }
                                        if (str2.length() / i13 >= 17) {
                                            z11 = false;
                                        } else {
                                            z11 = z10;
                                        }
                                    } else {
                                        z11 = z10;
                                    }
                                    if (z11) {
                                        androidx.lifecycle.s.s(str2, arrayList3);
                                        z12 = false;
                                        while (i11 < arrayList3.size()) {
                                            str = (String) arrayList3.get(i11);
                                            if (z12) {
                                                i12 = i11;
                                                if (str.length() != 4) {
                                                }
                                            } else {
                                                i12 = i11;
                                            }
                                            if (!z12) {
                                                linkedHashSet3.add(str);
                                            }
                                        }
                                        if (z12) {
                                        }
                                    }
                                    if (sb2.length() > 0) {
                                        sb2.append(' ');
                                    }
                                    sb2.append(str2);
                                    sb2.append('.');
                                } else {
                                    i10 = size3;
                                    if (linkedHashSet3.isEmpty()) {
                                        z10 = false;
                                    } else {
                                        z10 = false;
                                    }
                                    if (z10) {
                                        i13 = 0;
                                        i14 = 0;
                                        while (i14 < str2.length()) {
                                            i15 = i13;
                                            if (str2.charAt(i14) == ',') {
                                                i15++;
                                            }
                                            i14++;
                                            i13 = i15;
                                        }
                                        if (str2.length() / i13 >= 17) {
                                            z11 = false;
                                        } else {
                                            z11 = z10;
                                        }
                                    } else {
                                        z11 = z10;
                                    }
                                    if (z11) {
                                        androidx.lifecycle.s.s(str2, arrayList3);
                                        z12 = false;
                                        while (i11 < arrayList3.size()) {
                                            str = (String) arrayList3.get(i11);
                                            if (z12) {
                                                i12 = i11;
                                                if (str.length() != 4) {
                                                }
                                            } else {
                                                i12 = i11;
                                            }
                                            if (!z12) {
                                                linkedHashSet3.add(str);
                                            }
                                        }
                                        if (z12) {
                                        }
                                    }
                                    if (sb2.length() > 0) {
                                        sb2.append(' ');
                                    }
                                    sb2.append(str2);
                                    sb2.append('.');
                                }
                            }
                            arrayList = arrayList2;
                        }
                        i10 = size3;
                    }
                    arrayList2 = arrayList;
                    size3 = i10;
                }
            }
        }
        int i25 = this.f24146i;
        if (i25 != 0) {
            cVar.f22873f = i25;
        }
        if (!linkedHashSet2.isEmpty()) {
            if (cVar.f() != null) {
                linkedHashSet2.addAll(cVar.f());
            }
            cVar.f22871d = new ArrayList(linkedHashSet2);
        }
        if (!linkedHashSet.isEmpty()) {
            if (cVar.j() != null) {
                linkedHashSet.addAll(cVar.j());
            }
            cVar.f22872e = new ArrayList(linkedHashSet);
        }
        if (!linkedHashSet3.isEmpty()) {
            if (cVar.g() != null) {
                linkedHashSet3.addAll(cVar.g());
            }
            cVar.f22870c = new ArrayList(linkedHashSet3);
        }
        if (!linkedHashSet4.isEmpty()) {
            if (cVar.h() != null) {
                linkedHashSet4.addAll(cVar.h());
            }
            cVar.f22880n = new ArrayList(linkedHashSet4);
        }
        cVar.f22869b = sb2.toString();
        double d11 = this.j;
        if (d11 >= 1.0d) {
            cVar.f22883q = d11;
        }
    }
}
