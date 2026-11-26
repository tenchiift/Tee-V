package hh;

import ah.r1;
import ah.s1;
import ah.t1;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;

/* JADX INFO: loaded from: classes4.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final cc.n f24028a = new cc.n(new r1(2));

    /* JADX WARN: Multi-variable type inference failed */
    public static List a(List list) {
        String[] strArr;
        List list2 = list;
        if (list2 == null || list2.isEmpty()) {
            return null;
        }
        int size = list.size();
        cc.n nVar = f24028a;
        String[] strArr2 = xa.k.f36809a;
        int i10 = 0;
        if (size == 1) {
            String lowerCase = (String) list.get(0);
            if (lowerCase.length() != 0) {
                Locale locale = Locale.getDefault();
                ah.a.f(32306744000512L, strArr2);
                lowerCase = lowerCase.toLowerCase(locale);
                ah.a.f(32375463477248L, strArr2);
            }
            if (!xc.n.z(lowerCase, '/') && !xc.n.z(lowerCase, ',')) {
                if (vh.z.c() && (strArr = (String[]) ((Map) nVar.getValue()).get(lowerCase)) != null) {
                    return dc.k.C(strArr);
                }
                return Collections.singletonList(lowerCase);
            }
        }
        List<String> list3 = list;
        ArrayList arrayList = new ArrayList(dc.m.O(list3));
        for (String lowerCase2 : list3) {
            if (lowerCase2.length() != 0) {
                Locale locale2 = Locale.getDefault();
                ah.a.f(32448477921280L, strArr2);
                lowerCase2 = lowerCase2.toLowerCase(locale2);
                ah.a.f(32517197398016L, strArr2);
            }
            arrayList.add(lowerCase2);
        }
        HashSet<String> hashSet = new HashSet(arrayList);
        int size2 = arrayList.size();
        int i11 = 0;
        while (i11 < size2) {
            Object obj = arrayList.get(i11);
            i11++;
            String str = (String) obj;
            if (xc.n.z(str, '/')) {
                hashSet.remove(str);
                dc.p.Q(hashSet, wc.q.D(xc.n.Y(str, new char[]{'/'}), new s1(4)));
            }
            if (xc.n.z(str, ',')) {
                hashSet.remove(str);
                dc.p.Q(hashSet, wc.q.D(xc.n.Y(str, new char[]{','}), new t1(3)));
            }
        }
        if (vh.z.c()) {
            ArrayList arrayList2 = new ArrayList(dc.m.O(hashSet));
            for (String str2 : hashSet) {
                arrayList2.add(new cc.j(str2, ((Map) nVar.getValue()).get(str2)));
            }
            int size3 = arrayList2.size();
            while (i10 < size3) {
                Object obj2 = arrayList2.get(i10);
                i10++;
                cc.j jVar = (cc.j) obj2;
                String str3 = (String) jVar.f5588a;
                String[] strArr3 = (String[]) jVar.f5589b;
                if (strArr3 != null) {
                    hashSet.remove(str3);
                    hashSet.addAll(Arrays.asList(strArr3));
                }
            }
        }
        if (hashSet.isEmpty()) {
            return null;
        }
        return dc.s.x0(hashSet);
    }
}
