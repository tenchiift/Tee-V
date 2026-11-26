package z2;

import android.graphics.drawable.Drawable;

/* JADX INFO: loaded from: classes.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Drawable f37285a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f37286b;

    public e(Drawable drawable, boolean z10) {
        this.f37285a = drawable;
        this.f37286b = z10;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof e)) {
            return false;
        }
        e eVar = (e) obj;
        return kotlin.jvm.internal.l.a(this.f37285a, eVar.f37285a) && this.f37286b == eVar.f37286b;
    }

    public final int hashCode() {
        return (this.f37285a.hashCode() * 31) + (this.f37286b ? 1231 : 1237);
    }
}
