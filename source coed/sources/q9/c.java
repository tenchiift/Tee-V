package q9;

import java.util.Collection;
import java.util.Map;
import java.util.NavigableMap;
import java.util.SortedMap;

/* JADX INFO: loaded from: classes.dex */
public abstract class c extends e {
    @Override // q9.f0
    public final Map<K, Collection<V>> k() {
        e0 gVar;
        Map<K, Collection<V>> map = this.f31514c;
        if (map != 0) {
            return map;
        }
        h0 h0Var = (h0) this;
        Map<K, Collection<V>> map2 = h0Var.f31478d;
        if (map2 instanceof NavigableMap) {
            gVar = new e.d(h0Var, (NavigableMap) map2);
        } else {
            gVar = map2 instanceof SortedMap ? new e.g(h0Var, (SortedMap) map2) : new e.a(h0Var, map2);
        }
        this.f31514c = gVar;
        return gVar;
    }
}
