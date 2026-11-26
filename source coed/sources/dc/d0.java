package dc;

import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class d0 extends c0 {
    public static <K, V> List<cc.j<K, V>> p(Map<? extends K, ? extends V> map) {
        int size = map.size();
        u uVar = u.f21755a;
        if (size == 0) {
            return uVar;
        }
        Iterator<Map.Entry<? extends K, ? extends V>> it = map.entrySet().iterator();
        if (!it.hasNext()) {
            return uVar;
        }
        Map.Entry<? extends K, ? extends V> next = it.next();
        if (!it.hasNext()) {
            return Collections.singletonList(new cc.j(next.getKey(), next.getValue()));
        }
        ArrayList arrayList = new ArrayList(map.size());
        arrayList.add(new cc.j(next.getKey(), next.getValue()));
        do {
            Map.Entry<? extends K, ? extends V> next2 = it.next();
            arrayList.add(new cc.j(next2.getKey(), next2.getValue()));
        } while (it.hasNext());
        return arrayList;
    }
}
