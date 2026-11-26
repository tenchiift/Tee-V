package j4;

import b5.m;
import java.io.Serializable;
import java.util.ArrayList;
import java.util.Date;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public final class c extends d {
    public static Serializable a(int i10, m mVar) {
        if (i10 == 0) {
            return Double.valueOf(Double.longBitsToDouble(mVar.j()));
        }
        if (i10 == 1) {
            return Boolean.valueOf(mVar.n() == 1);
        }
        if (i10 == 2) {
            return c(mVar);
        }
        if (i10 != 3) {
            if (i10 == 8) {
                return b(mVar);
            }
            if (i10 != 10) {
                if (i10 != 11) {
                    return null;
                }
                Date date = new Date((long) Double.longBitsToDouble(mVar.j()));
                mVar.x(2);
                return date;
            }
            int iQ = mVar.q();
            ArrayList arrayList = new ArrayList(iQ);
            for (int i11 = 0; i11 < iQ; i11++) {
                arrayList.add(a(mVar.n(), mVar));
            }
            return arrayList;
        }
        HashMap map = new HashMap();
        while (true) {
            String strC = c(mVar);
            int iN = mVar.n();
            if (iN == 9) {
                return map;
            }
            map.put(strC, a(iN, mVar));
        }
    }

    public static HashMap<String, Object> b(m mVar) {
        int iQ = mVar.q();
        HashMap<String, Object> map = new HashMap<>(iQ);
        for (int i10 = 0; i10 < iQ; i10++) {
            map.put(c(mVar), a(mVar.n(), mVar));
        }
        return map;
    }

    public static String c(m mVar) {
        int iS = mVar.s();
        int i10 = mVar.f4524b;
        mVar.x(iS);
        return new String(mVar.f4523a, i10, iS);
    }
}
