package ph;

import ah.e2;
import ah.x2;
import android.app.Activity;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import jh.w;
import kg.b0;
import ng.e;
import sh.h;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.b;

/* JADX INFO: loaded from: classes4.dex */
public final class a {
    /* JADX WARN: Type inference failed for: r4v9, types: [java.lang.Iterable, java.lang.Object] */
    public static void a(Activity activity, e eVar, ng.a aVar) {
        int i10;
        b bVar = b.f33462g;
        h hVar = new h(b.a.a().getString(R.string.select_tags), (pc.a) null, 6);
        List<String> listB = eVar.q().b();
        h.h(hVar, eVar.displayName(), null, 2);
        Iterator<T> it = listB.iterator();
        while (true) {
            i10 = 5;
            if (!it.hasNext()) {
                break;
            }
            String str = (String) it.next();
            h.d(hVar, str, null, null, false, false, null, null, null, null, null, Boolean.TRUE, false, null, null, false, new w((Object) eVar, (pc.a) aVar, str, i10), 64510);
            listB = listB;
        }
        List<String> list = listB;
        e2.f761a.getClass();
        ?? r10 = e2.f765e.f824b.f834e;
        ArrayList arrayList = new ArrayList();
        for (Object obj : r10) {
            if (!list.contains((String) obj)) {
                arrayList.add(obj);
            }
        }
        int size = arrayList.size();
        int i11 = 0;
        while (i11 < size) {
            int i12 = i11 + 1;
            String str2 = (String) arrayList.get(i11);
            h.d(hVar, str2, null, null, false, false, null, null, null, null, null, Boolean.FALSE, false, null, null, false, new x2(eVar, aVar, str2, i10), 64510);
            i11 = i12;
            arrayList = arrayList;
            size = size;
            i10 = 5;
        }
        b bVar2 = b.f33462g;
        h.d(hVar, b.a.a().getString(R.string.add_new_item), null, null, false, false, new gg.a(86), null, null, null, null, null, false, null, null, false, new b0(activity, eVar, aVar, 5), 65502);
        hVar.g(activity);
    }
}
