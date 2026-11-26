package gg;

import androidx.appcompat.widget.q;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f23529a;

    public final boolean equals(Object obj) {
        if (obj instanceof a) {
            return this.f23529a == ((a) obj).f23529a;
        }
        return false;
    }

    public final int hashCode() {
        return this.f23529a;
    }

    public final String toString() {
        return q.d(this.f23529a, "Icon(id=", ")");
    }
}
