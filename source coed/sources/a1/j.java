package a1;

import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class j {
    public static r a(n nVar, b1.b bVar, List list, ed.e eVar, pc.a aVar, int i10) {
        b aVar2 = bVar;
        if ((i10 & 2) != 0) {
            aVar2 = null;
        }
        if ((i10 & 4) != 0) {
            list = dc.u.f21755a;
        }
        if (aVar2 == null) {
            aVar2 = new b1.a();
        }
        return new r(aVar, nVar, Collections.singletonList(new e(list, null)), aVar2, eVar);
    }
}
