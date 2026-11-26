package nd;

import cc.j;
import dc.b0;
import dc.m;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import kotlin.jvm.internal.l;

/* JADX INFO: loaded from: classes3.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final LinkedHashMap f28979a;

    public static final class a {
        public static final String a(String str) {
            Locale locale = Locale.US;
            if (str != null) {
                return str.toLowerCase(locale);
            }
            throw new NullPointerException("null cannot be cast to non-null type java.lang.String");
        }
    }

    /* JADX INFO: renamed from: nd.b$b, reason: collision with other inner class name */
    public static final class C0289b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public String f28980a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public String f28981b;

        public C0289b(String str, String str2) {
            this.f28980a = str;
            this.f28981b = str2;
        }

        public final boolean equals(Object obj) {
            if (obj == null) {
                return false;
            }
            if (obj == this) {
                return true;
            }
            if (!(obj instanceof C0289b)) {
                return false;
            }
            C0289b c0289b = (C0289b) obj;
            return l.a(this.f28980a, c0289b.f28980a) && l.a(this.f28981b, c0289b.f28981b);
        }

        public final int hashCode() {
            return this.f28981b.hashCode() + this.f28980a.hashCode();
        }

        public final String toString() {
            return this.f28980a + ": " + this.f28981b;
        }
    }

    public b() {
        this.f28979a = new LinkedHashMap();
    }

    public b(b bVar) {
        Set<Map.Entry> setEntrySet = bVar.f28979a.entrySet();
        ArrayList arrayList = new ArrayList(m.O(setEntrySet));
        for (Map.Entry entry : setEntrySet) {
            Object key = entry.getKey();
            C0289b c0289b = (C0289b) entry.getValue();
            arrayList.add(new j(key, new C0289b(c0289b.f28980a, c0289b.f28981b)));
        }
        this.f28979a = new LinkedHashMap(b0.n(arrayList));
    }

    public final String a(String str) {
        C0289b c0289b = (C0289b) this.f28979a.get(a.a(str));
        if (c0289b != null) {
            return c0289b.f28981b;
        }
        return null;
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder();
        for (C0289b c0289b : this.f28979a.values()) {
            sb2.append(c0289b.f28980a);
            sb2.append(": ");
            sb2.append(c0289b.f28981b);
            sb2.append("\r\n");
        }
        return sb2.toString();
    }
}
