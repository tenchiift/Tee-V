package c3;

import android.graphics.drawable.Drawable;

/* JADX INFO: loaded from: classes.dex */
public final class f extends g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Drawable f4717a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f4718b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final z2.d f4719c;

    public f(Drawable drawable, boolean z10, z2.d dVar) {
        this.f4717a = drawable;
        this.f4718b = z10;
        this.f4719c = dVar;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof f)) {
            return false;
        }
        f fVar = (f) obj;
        return kotlin.jvm.internal.l.a(this.f4717a, fVar.f4717a) && this.f4718b == fVar.f4718b && this.f4719c == fVar.f4719c;
    }

    public final int hashCode() {
        return this.f4719c.hashCode() + (((this.f4717a.hashCode() * 31) + (this.f4718b ? 1231 : 1237)) * 31);
    }
}
