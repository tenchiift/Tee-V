package ed;

import java.io.IOException;
import java.io.OutputStream;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.List;
import kg.g3;

/* JADX INFO: loaded from: classes3.dex */
public class j {
    public static final void a(OutputStream outputStream, String str) throws IOException {
        for (int i10 = 0; i10 < str.length(); i10++) {
            outputStream.write(str.charAt(i10));
        }
    }

    public static final LinkedHashMap b() {
        List listAsList = Arrays.asList(g3.Y1, g3.Z1, g3.f26648a2, g3.f26653b2, g3.f26658c2, g3.f26663d2, g3.f26668e2, g3.f26673f2, g3.f26678g2, g3.f26683h2, g3.f26689i2, g3.f26694j2, g3.f26700k2, g3.f26706l2, g3.f26712m2, g3.f26718n2, g3.f26723o2, g3.f26729p2, g3.f26735q2, g3.f26741r2, g3.f26747s2, g3.f26753t2, g3.f26758u2, g3.f26764v2, g3.f26769w2, g3.x2, g3.f26780y2, g3.f26786z2, g3.A2, g3.B2, g3.C2, g3.D2, g3.E2, g3.F2, g3.G2, g3.H2, g3.I2, g3.J2, g3.K2, g3.L2, g3.M2, g3.N2, g3.O2);
        int iC = dc.a0.c(dc.m.O(listAsList));
        LinkedHashMap linkedHashMap = new LinkedHashMap(iC >= 16 ? iC : 16);
        for (Object obj : listAsList) {
            linkedHashMap.put(obj, null);
        }
        return new LinkedHashMap(linkedHashMap);
    }

    public static final Object c(Object obj, Object obj2) {
        if (obj == null) {
            return obj2;
        }
        if (obj instanceof ArrayList) {
            ((ArrayList) obj).add(obj2);
            return obj;
        }
        ArrayList arrayList = new ArrayList(4);
        arrayList.add(obj);
        arrayList.add(obj2);
        return arrayList;
    }

    public void d(boolean z10) {
    }

    public void e(boolean z10) {
    }
}
