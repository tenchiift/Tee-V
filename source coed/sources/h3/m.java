package h3;

import dc.v;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class m implements Iterable<cc.j<? extends String, ? extends b>>, qc.a {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final m f23800b = new m(v.f21756a);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Map<String, b> f23801a;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final LinkedHashMap f23802a;

        public a(m mVar) {
            this.f23802a = new LinkedHashMap(mVar.f23801a);
        }
    }

    public static final class b {
        public final boolean equals(Object obj) {
            return this == obj || (obj instanceof b);
        }

        public final int hashCode() {
            return 0;
        }

        public final String toString() {
            return "Entry(value=null, memoryCacheKey=null)";
        }
    }

    public m(Map<String, b> map) {
        this.f23801a = map;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof m) {
            return kotlin.jvm.internal.l.a(this.f23801a, ((m) obj).f23801a);
        }
        return false;
    }

    public final int hashCode() {
        return this.f23801a.hashCode();
    }

    @Override // java.lang.Iterable
    public final Iterator<cc.j<? extends String, ? extends b>> iterator() {
        Map<String, b> map = this.f23801a;
        ArrayList arrayList = new ArrayList(map.size());
        for (Map.Entry<String, b> entry : map.entrySet()) {
            arrayList.add(new cc.j(entry.getKey(), entry.getValue()));
        }
        return arrayList.iterator();
    }

    public final String toString() {
        return "Parameters(entries=" + this.f23801a + ')';
    }
}
