package j$.util.concurrent;

import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public class l implements Map.Entry {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f24886a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object f24887b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public volatile Object f24888c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public volatile l f24889d;

    public l(int i10, Object obj, Object obj2) {
        this.f24886a = i10;
        this.f24887b = obj;
        this.f24888c = obj2;
    }

    public l(int i10, Object obj, Object obj2, l lVar) {
        this(i10, obj, obj2);
        this.f24889d = lVar;
    }

    public l a(int i10, Object obj) {
        Object obj2;
        l lVar = this;
        do {
            if (lVar.f24886a == i10 && ((obj2 = lVar.f24887b) == obj || (obj2 != null && obj.equals(obj2)))) {
                return lVar;
            }
            lVar = lVar.f24889d;
        } while (lVar != null);
        return null;
    }

    @Override // java.util.Map.Entry
    public final boolean equals(Object obj) {
        Map.Entry entry;
        Object key;
        Object value;
        if (!(obj instanceof Map.Entry) || (key = (entry = (Map.Entry) obj).getKey()) == null || (value = entry.getValue()) == null) {
            return false;
        }
        Object obj2 = this.f24887b;
        if (key != obj2 && !key.equals(obj2)) {
            return false;
        }
        Object obj3 = this.f24888c;
        return value == obj3 || value.equals(obj3);
    }

    @Override // java.util.Map.Entry
    public final Object getKey() {
        return this.f24887b;
    }

    @Override // java.util.Map.Entry
    public final Object getValue() {
        return this.f24888c;
    }

    @Override // java.util.Map.Entry
    public final int hashCode() {
        return this.f24887b.hashCode() ^ this.f24888c.hashCode();
    }

    @Override // java.util.Map.Entry
    public final Object setValue(Object obj) {
        throw new UnsupportedOperationException();
    }

    public final String toString() {
        return j$.com.android.tools.r8.a.C(this.f24887b, this.f24888c);
    }
}
