package i3;

import kotlin.jvm.internal.l;

/* JADX INFO: loaded from: classes.dex */
public final class d implements h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final g f24192a;

    public d(g gVar) {
        this.f24192a = gVar;
    }

    @Override // i3.h
    public final Object a(y2.i iVar) {
        return this.f24192a;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof d) {
            return l.a(this.f24192a, ((d) obj).f24192a);
        }
        return false;
    }

    public final int hashCode() {
        return this.f24192a.hashCode();
    }
}
