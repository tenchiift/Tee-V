package h3;

import dc.v;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class q {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final q f23813b = new q(v.f21756a);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Map<Class<?>, Object> f23814a;

    public q(Map<Class<?>, ? extends Object> map) {
        this.f23814a = map;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof q) {
            return kotlin.jvm.internal.l.a(this.f23814a, ((q) obj).f23814a);
        }
        return false;
    }

    public final int hashCode() {
        return this.f23814a.hashCode();
    }

    public final String toString() {
        return "Tags(tags=" + this.f23814a + ')';
    }
}
