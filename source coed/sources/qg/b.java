package qg;

import java.util.Arrays;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import kg.g3;
import uc.j;
import xc.n;

/* JADX INFO: loaded from: classes4.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final int[] f31812a = {15000, 30000, 60000, 250000, 1500};

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final int[] f31813b = {1250, 5000, 10000, 45000, 1000};

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final List<String> f31814c = Arrays.asList("4k", "uhd", "2160p", "ultra");

    public static int a(int i10, ng.e eVar, String str) {
        String str2;
        if (eVar != null && (str2 = eVar.f29045c) != null) {
            str = str2;
        }
        if (str == null) {
            return i10;
        }
        String lowerCase = str.toLowerCase(Locale.ROOT);
        List<String> list = f31814c;
        if ((list instanceof Collection) && list.isEmpty()) {
            return i10;
        }
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            if (n.y(lowerCase, (String) it.next(), false)) {
                if (i10 == 0 || i10 == 4) {
                    return 1;
                }
                return i10;
            }
        }
        return i10;
    }

    public static int b(boolean z10) {
        long jT;
        if (z10) {
            int iT = (int) g3.R.t(true);
            Integer numValueOf = Integer.valueOf(iT);
            if (iT < 0) {
                numValueOf = null;
            }
            if (numValueOf != null) {
                return numValueOf.intValue();
            }
            jT = g3.Q.t(true);
        } else {
            jT = g3.Q.t(true);
        }
        return (int) jT;
    }

    public static int c() {
        return f31812a[a(j.q(b(false), 0, 4), null, null)];
    }

    public static String d(int i10) {
        if (i10 >= 4320) {
            return "8k";
        }
        if (i10 >= 2160) {
            return "4k";
        }
        if (i10 >= 1440) {
            return "2k";
        }
        if (i10 >= 1080) {
            return "fhd";
        }
        return i10 >= 720 ? "hd" : "sd";
    }
}
