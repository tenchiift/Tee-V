package u9;

import java.util.Collections;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f34721a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Map<Class<?>, Object> f34722b;

    public c(String str) {
        Map<Class<?>, Object> map = Collections.EMPTY_MAP;
        this.f34721a = str;
        this.f34722b = map;
    }

    public static c a(String str) {
        Map map = Collections.EMPTY_MAP;
        return new c(str);
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof c)) {
            return false;
        }
        c cVar = (c) obj;
        return this.f34721a.equals(cVar.f34721a) && this.f34722b.equals(cVar.f34722b);
    }

    public final int hashCode() {
        return this.f34722b.hashCode() + (this.f34721a.hashCode() * 31);
    }

    public final String toString() {
        return "FieldDescriptor{name=" + this.f34721a + ", properties=" + this.f34722b.values() + "}";
    }
}
