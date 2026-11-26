package xc;

import com.huawei.openalliance.ad.ppskit.constant.aw;
import dc.s;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class h extends h3.k {
    public static String i(String str) {
        List listM = n.M(str);
        List list = listM;
        ArrayList arrayList = new ArrayList();
        for (Object obj : list) {
            if (!n.J((String) obj)) {
                arrayList.add(obj);
            }
        }
        ArrayList arrayList2 = new ArrayList(dc.m.O(arrayList));
        int size = arrayList.size();
        int i10 = 0;
        int i11 = 0;
        while (i11 < size) {
            Object obj2 = arrayList.get(i11);
            i11++;
            String str2 = (String) obj2;
            int length = str2.length();
            int length2 = 0;
            while (true) {
                if (length2 >= length) {
                    length2 = -1;
                    break;
                }
                if (!a4.c.l(str2.charAt(length2))) {
                    break;
                }
                length2++;
            }
            if (length2 == -1) {
                length2 = str2.length();
            }
            arrayList2.add(Integer.valueOf(length2));
        }
        Integer num = (Integer) s.k0(arrayList2);
        int iIntValue = num != null ? num.intValue() : 0;
        int length3 = str.length();
        listM.size();
        int size2 = listM.size() - 1;
        ArrayList arrayList3 = new ArrayList();
        for (Object obj3 : list) {
            int i12 = i10 + 1;
            if (i10 < 0) {
                dc.l.N();
                throw null;
            }
            String str3 = (String) obj3;
            String strN0 = ((i10 == 0 || i10 == size2) && n.J(str3)) ? null : o.n0(iIntValue, str3);
            if (strN0 != null) {
                arrayList3.add(strN0);
            }
            i10 = i12;
        }
        StringBuilder sb2 = new StringBuilder(length3);
        s.g0(arrayList3, sb2, "\n", "", "", null);
        return sb2.toString();
    }

    public static String j(String str) {
        if (n.J(aw.aI)) {
            throw new IllegalArgumentException("marginPrefix must be non-blank string.");
        }
        List listM = n.M(str);
        int length = str.length();
        listM.size();
        int size = listM.size() - 1;
        ArrayList arrayList = new ArrayList();
        int i10 = 0;
        for (Object obj : listM) {
            int i11 = i10 + 1;
            String strSubstring = null;
            if (i10 < 0) {
                dc.l.N();
                throw null;
            }
            String str2 = (String) obj;
            if ((i10 != 0 && i10 != size) || !n.J(str2)) {
                int length2 = str2.length();
                int i12 = 0;
                while (true) {
                    if (i12 >= length2) {
                        i12 = -1;
                        break;
                    }
                    if (!a4.c.l(str2.charAt(i12))) {
                        break;
                    }
                    i12++;
                }
                if (i12 != -1 && l.v(str2, i12, aw.aI, false)) {
                    strSubstring = str2.substring(aw.aI.length() + i12);
                }
                if (strSubstring == null) {
                    strSubstring = str2;
                }
            }
            if (strSubstring != null) {
                arrayList.add(strSubstring);
            }
            i10 = i11;
        }
        StringBuilder sb2 = new StringBuilder(length);
        s.g0(arrayList, sb2, "\n", "", "", null);
        return sb2.toString();
    }
}
