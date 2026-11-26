package o8;

import a0.g;
import android.animation.TimeInterpolator;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public long f29739a;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public TimeInterpolator f29741c = null;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f29742d = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f29743e = 1;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public long f29740b = 150;

    public c(long j) {
        this.f29739a = j;
    }

    public final TimeInterpolator a() {
        TimeInterpolator timeInterpolator = this.f29741c;
        return timeInterpolator != null ? timeInterpolator : a.f29733b;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof c)) {
            return false;
        }
        c cVar = (c) obj;
        if (this.f29739a == cVar.f29739a && this.f29740b == cVar.f29740b && this.f29742d == cVar.f29742d && this.f29743e == cVar.f29743e) {
            return a().getClass().equals(cVar.a().getClass());
        }
        return false;
    }

    public final int hashCode() {
        long j = this.f29739a;
        long j10 = this.f29740b;
        return ((((a().getClass().hashCode() + (((((int) (j ^ (j >>> 32))) * 31) + ((int) (j10 ^ (j10 >>> 32)))) * 31)) * 31) + this.f29742d) * 31) + this.f29743e;
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("\n");
        sb2.append(c.class.getName());
        sb2.append('{');
        sb2.append(Integer.toHexString(System.identityHashCode(this)));
        sb2.append(" delay: ");
        sb2.append(this.f29739a);
        sb2.append(" duration: ");
        sb2.append(this.f29740b);
        sb2.append(" interpolator: ");
        sb2.append(a().getClass());
        sb2.append(" repeatCount: ");
        sb2.append(this.f29742d);
        sb2.append(" repeatMode: ");
        return g.c(sb2, this.f29743e, "}\n");
    }
}
