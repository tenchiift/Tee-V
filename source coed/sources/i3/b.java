package i3;

import android.content.Context;
import android.util.DisplayMetrics;
import kotlin.jvm.internal.l;

/* JADX INFO: loaded from: classes.dex */
public final class b implements h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f24189a;

    public b(Context context) {
        this.f24189a = context;
    }

    @Override // i3.h
    public final Object a(y2.i iVar) {
        DisplayMetrics displayMetrics = this.f24189a.getResources().getDisplayMetrics();
        a.C0245a c0245a = new a.C0245a(Math.max(displayMetrics.widthPixels, displayMetrics.heightPixels));
        return new g(c0245a, c0245a);
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof b) {
            return l.a(this.f24189a, ((b) obj).f24189a);
        }
        return false;
    }

    public final int hashCode() {
        return this.f24189a.hashCode();
    }
}
