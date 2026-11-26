package o5;

import d7.x;
import java.io.Serializable;
import java.util.ArrayList;
import java.util.Date;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public final class c extends d {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public long f29634b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public long[] f29635c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public long[] f29636d;

    public static Serializable a(int i10, x xVar) {
        if (i10 == 0) {
            return Double.valueOf(Double.longBitsToDouble(xVar.k()));
        }
        if (i10 == 1) {
            return Boolean.valueOf(xVar.q() == 1);
        }
        if (i10 == 2) {
            return c(xVar);
        }
        if (i10 != 3) {
            if (i10 == 8) {
                return b(xVar);
            }
            if (i10 != 10) {
                if (i10 != 11) {
                    return null;
                }
                Date date = new Date((long) Double.longBitsToDouble(xVar.k()));
                xVar.B(2);
                return date;
            }
            int iT = xVar.t();
            ArrayList arrayList = new ArrayList(iT);
            for (int i11 = 0; i11 < iT; i11++) {
                Serializable serializableA = a(xVar.q(), xVar);
                if (serializableA != null) {
                    arrayList.add(serializableA);
                }
            }
            return arrayList;
        }
        HashMap map = new HashMap();
        while (true) {
            String strC = c(xVar);
            int iQ = xVar.q();
            if (iQ == 9) {
                return map;
            }
            Serializable serializableA2 = a(iQ, xVar);
            if (serializableA2 != null) {
                map.put(strC, serializableA2);
            }
        }
    }

    public static HashMap<String, Object> b(x xVar) {
        int iT = xVar.t();
        HashMap<String, Object> map = new HashMap<>(iT);
        for (int i10 = 0; i10 < iT; i10++) {
            String strC = c(xVar);
            Serializable serializableA = a(xVar.q(), xVar);
            if (serializableA != null) {
                map.put(strC, serializableA);
            }
        }
        return map;
    }

    public static String c(x xVar) {
        int iV = xVar.v();
        int i10 = xVar.f21582b;
        xVar.B(iV);
        return new String(xVar.f21581a, i10, iV);
    }
}
