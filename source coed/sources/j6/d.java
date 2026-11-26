package j6;

import android.net.Uri;
import c7.l;
import d7.h0;
import java.util.Collections;
import java.util.Map;
import k6.i;
import k6.j;

/* JADX INFO: loaded from: classes.dex */
public final class d {
    public static l a(j jVar, String str, i iVar, int i10) {
        Map map = Collections.EMPTY_MAP;
        Uri uriD = h0.d(str, iVar.f26286c);
        long j = iVar.f26284a;
        long j10 = iVar.f26285b;
        String strG = jVar.g();
        if (strG == null) {
            strG = h0.d(jVar.f26289b.get(0).f26241a, iVar.f26286c).toString();
        }
        String str2 = strG;
        d7.a.f(uriD, "The uri must be set.");
        return new l(uriD, 1, null, map, j, j10, str2, i10);
    }
}
