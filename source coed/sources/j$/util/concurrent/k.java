package j$.util.concurrent;

import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public final class k implements Map.Entry {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f24883a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Object f24884b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final ConcurrentHashMap f24885c;

    public k(Object obj, Object obj2, ConcurrentHashMap concurrentHashMap) {
        this.f24883a = obj;
        this.f24884b = obj2;
        this.f24885c = concurrentHashMap;
    }

    @Override // java.util.Map.Entry
    public final boolean equals(Object obj) {
        Map.Entry entry;
        Object key;
        Object value;
        if (!(obj instanceof Map.Entry) || (key = (entry = (Map.Entry) obj).getKey()) == null || (value = entry.getValue()) == null) {
            return false;
        }
        Object obj2 = this.f24883a;
        if (key != obj2 && !key.equals(obj2)) {
            return false;
        }
        Object obj3 = this.f24884b;
        return value == obj3 || value.equals(obj3);
    }

    @Override // java.util.Map.Entry
    public final Object getKey() {
        return this.f24883a;
    }

    @Override // java.util.Map.Entry
    public final Object getValue() {
        return this.f24884b;
    }

    @Override // java.util.Map.Entry
    public final int hashCode() {
        return this.f24883a.hashCode() ^ this.f24884b.hashCode();
    }

    @Override // java.util.Map.Entry
    public final Object setValue(Object obj) {
        obj.getClass();
        Object obj2 = this.f24884b;
        this.f24884b = obj;
        this.f24885c.put(this.f24883a, obj);
        return obj2;
    }

    public final String toString() {
        return j$.com.android.tools.r8.a.C(this.f24883a, this.f24884b);
    }
}
