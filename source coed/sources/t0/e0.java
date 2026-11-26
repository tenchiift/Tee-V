package t0;

import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class e0 extends i0.b {
    @Override // t0.i0.b
    public final Object a(View view) {
        return Boolean.valueOf(i0.h.c(view));
    }

    @Override // t0.i0.b
    public final void b(View view, Object obj) {
        i0.h.f(view, ((Boolean) obj).booleanValue());
    }

    @Override // t0.i0.b
    public final boolean d(Object obj, Object obj2) {
        Boolean bool = (Boolean) obj;
        Boolean bool2 = (Boolean) obj2;
        return !((bool != null && bool.booleanValue()) == (bool2 != null && bool2.booleanValue()));
    }
}
