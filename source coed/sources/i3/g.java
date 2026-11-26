package i3;

import kotlin.jvm.internal.l;

/* JADX INFO: loaded from: classes.dex */
public final class g {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final g f24197c;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final a f24198a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final a f24199b;

    static {
        a.b bVar = a.b.f24188a;
        f24197c = new g(bVar, bVar);
    }

    public g(a aVar, a aVar2) {
        this.f24198a = aVar;
        this.f24199b = aVar2;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof g)) {
            return false;
        }
        g gVar = (g) obj;
        return l.a(this.f24198a, gVar.f24198a) && l.a(this.f24199b, gVar.f24199b);
    }

    public final int hashCode() {
        return this.f24199b.hashCode() + (this.f24198a.hashCode() * 31);
    }

    public final String toString() {
        return "Size(width=" + this.f24198a + ", height=" + this.f24199b + ')';
    }
}
