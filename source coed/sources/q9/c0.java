package q9;

import com.google.j2objc.annotations.Weak;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class c0 extends s0.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    @Weak
    public final Map<K, V> f31476a;

    public c0(Map<K, V> map) {
        map.getClass();
        this.f31476a = map;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
    public final boolean contains(Object obj) {
        return this.f31476a.containsKey(obj);
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
    public final boolean isEmpty() {
        return this.f31476a.isEmpty();
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
    public final int size() {
        return this.f31476a.size();
    }
}
