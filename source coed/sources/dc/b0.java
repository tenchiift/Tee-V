package dc;

import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.NoSuchElementException;

/* JADX INFO: loaded from: classes3.dex */
public class b0 extends a0 {
    public static Object d(String str, Map map) {
        if (map instanceof z) {
            return ((z) map).u();
        }
        Object obj = map.get(str);
        if (obj != null || map.containsKey(str)) {
            return obj;
        }
        throw new NoSuchElementException("Key " + ((Object) str) + " is missing in the map.");
    }

    public static <K, V> HashMap<K, V> e(cc.j<? extends K, ? extends V>... jVarArr) {
        HashMap<K, V> map = new HashMap<>(a0.c(jVarArr.length));
        l(map, jVarArr);
        return map;
    }

    public static <K, V> LinkedHashMap<K, V> f(cc.j<? extends K, ? extends V>... jVarArr) {
        LinkedHashMap<K, V> linkedHashMap = new LinkedHashMap<>(a0.c(jVarArr.length));
        l(linkedHashMap, jVarArr);
        return linkedHashMap;
    }

    public static <K, V> Map<K, V> g(cc.j<? extends K, ? extends V>... jVarArr) {
        if (jVarArr.length <= 0) {
            return v.f21756a;
        }
        LinkedHashMap linkedHashMap = new LinkedHashMap(a0.c(jVarArr.length));
        l(linkedHashMap, jVarArr);
        return linkedHashMap;
    }

    public static LinkedHashMap h(cc.j... jVarArr) {
        LinkedHashMap linkedHashMap = new LinkedHashMap(a0.c(jVarArr.length));
        l(linkedHashMap, jVarArr);
        return linkedHashMap;
    }

    public static LinkedHashMap i(Map map, Map map2) {
        LinkedHashMap linkedHashMap = new LinkedHashMap(map);
        linkedHashMap.putAll(map2);
        return linkedHashMap;
    }

    public static <K, V> Map<K, V> j(Map<? extends K, ? extends V> map, cc.j<? extends K, ? extends V> jVar) {
        B b10 = jVar.f5589b;
        A a10 = jVar.f5588a;
        if (map.isEmpty()) {
            return Collections.singletonMap(a10, b10);
        }
        LinkedHashMap linkedHashMap = new LinkedHashMap(map);
        linkedHashMap.put(a10, b10);
        return linkedHashMap;
    }

    public static Map k(Map map, ArrayList arrayList) {
        if (map.isEmpty()) {
            return n(arrayList);
        }
        LinkedHashMap linkedHashMap = new LinkedHashMap(map);
        m(linkedHashMap, arrayList);
        return linkedHashMap;
    }

    public static final void l(HashMap map, cc.j[] jVarArr) {
        for (cc.j jVar : jVarArr) {
            map.put(jVar.f5588a, jVar.f5589b);
        }
    }

    public static final void m(LinkedHashMap linkedHashMap, Iterable iterable) {
        Iterator it = iterable.iterator();
        while (it.hasNext()) {
            cc.j jVar = (cc.j) it.next();
            linkedHashMap.put(jVar.f5588a, jVar.f5589b);
        }
    }

    public static <K, V> Map<K, V> n(Iterable<? extends cc.j<? extends K, ? extends V>> iterable) {
        boolean z10 = iterable instanceof Collection;
        v vVar = v.f21756a;
        if (!z10) {
            LinkedHashMap linkedHashMap = new LinkedHashMap();
            m(linkedHashMap, iterable);
            int size = linkedHashMap.size();
            if (size == 0) {
                return vVar;
            }
            if (size != 1) {
                return linkedHashMap;
            }
            Map.Entry<K, V> next = linkedHashMap.entrySet().iterator().next();
            return Collections.singletonMap(next.getKey(), next.getValue());
        }
        Collection collection = (Collection) iterable;
        int size2 = collection.size();
        if (size2 == 0) {
            return vVar;
        }
        if (size2 == 1) {
            cc.j jVar = (cc.j) (iterable instanceof List ? ((List) iterable).get(0) : collection.iterator().next());
            return Collections.singletonMap(jVar.f5588a, jVar.f5589b);
        }
        LinkedHashMap linkedHashMap2 = new LinkedHashMap(a0.c(collection.size()));
        m(linkedHashMap2, iterable);
        return linkedHashMap2;
    }

    public static <K, V> Map<K, V> o(Map<? extends K, ? extends V> map) {
        int size = map.size();
        if (size == 0) {
            return v.f21756a;
        }
        if (size != 1) {
            return new LinkedHashMap(map);
        }
        Map.Entry<? extends K, ? extends V> next = map.entrySet().iterator().next();
        return Collections.singletonMap(next.getKey(), next.getValue());
    }
}
