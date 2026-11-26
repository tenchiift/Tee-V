package m3;

import dc.u;
import dc.v;
import j$.util.DesugarCollections;
import java.util.ArrayList;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class b {
    public static final <T> List<T> a(List<? extends T> list) {
        int size = list.size();
        if (size != 0) {
            return size != 1 ? DesugarCollections.unmodifiableList(new ArrayList(list)) : Collections.singletonList(dc.s.b0(list));
        }
        return u.f21755a;
    }

    public static final <K, V> Map<K, V> b(Map<K, ? extends V> map) {
        int size = map.size();
        if (size == 0) {
            return v.f21756a;
        }
        if (size != 1) {
            return DesugarCollections.unmodifiableMap(new LinkedHashMap(map));
        }
        Map.Entry entry = (Map.Entry) dc.s.a0(map.entrySet());
        return Collections.singletonMap(entry.getKey(), entry.getValue());
    }
}
