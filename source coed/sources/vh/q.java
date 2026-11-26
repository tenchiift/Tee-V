package vh;

import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.util.UUID;

/* JADX INFO: loaded from: classes4.dex */
public final class q {
    public static String a(String str) {
        String strS0 = xc.o.s0(32, str);
        if (strS0.length() != 32) {
            strS0 = null;
        }
        if (strS0 == null) {
            return null;
        }
        String strSubstring = strS0.substring(0, 8);
        String strSubstring2 = strS0.substring(8, 12);
        String strSubstring3 = strS0.substring(12, 16);
        String strSubstring4 = strS0.substring(16, 20);
        String strSubstring5 = strS0.substring(20);
        StringBuilder sb2 = new StringBuilder();
        sb2.append(strSubstring);
        sb2.append(aw.ky);
        sb2.append(strSubstring2);
        sb2.append(aw.ky);
        sb2.append(strSubstring3);
        String strG = androidx.transition.j.g(sb2, aw.ky, strSubstring4, aw.ky, strSubstring5);
        try {
            UUID.fromString(strG);
            return strG;
        } catch (Exception unused) {
            cc.n nVar = ag.g0.f588c;
            return null;
        }
    }
}
