package uc;

import kotlin.jvm.internal.l;

/* JADX INFO: loaded from: classes3.dex */
public final class c extends a {
    static {
        new c((char) 1, (char) 0);
    }

    public final boolean equals(Object obj) {
        if (!(obj instanceof c)) {
            return false;
        }
        char c10 = this.f34749a;
        char c11 = this.f34750b;
        if (l.b(c10, c11) > 0) {
            c cVar = (c) obj;
            if (l.b(cVar.f34749a, cVar.f34750b) > 0) {
                return true;
            }
        }
        c cVar2 = (c) obj;
        return c10 == cVar2.f34749a && c11 == cVar2.f34750b;
    }

    public final int hashCode() {
        char c10 = this.f34749a;
        char c11 = this.f34750b;
        if (l.b(c10, c11) > 0) {
            return -1;
        }
        return (c10 * 31) + c11;
    }

    public final String toString() {
        return this.f34749a + ".." + this.f34750b;
    }
}
