package t0;

import android.text.TextUtils;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class g0 extends i0.b {
    @Override // t0.i0.b
    public final Object a(View view) {
        return i0.j.b(view);
    }

    @Override // t0.i0.b
    public final void b(View view, Object obj) {
        i0.j.c(view, (CharSequence) obj);
    }

    @Override // t0.i0.b
    public final boolean d(Object obj, Object obj2) {
        return !TextUtils.equals((CharSequence) obj, (CharSequence) obj2);
    }
}
