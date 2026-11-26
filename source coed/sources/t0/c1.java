package t0;

import android.view.View;
import android.view.Window;

/* JADX INFO: loaded from: classes.dex */
public final class c1 extends b1 {
    @Override // ed.j
    public final void d(boolean z10) {
        if (!z10) {
            f(16);
            return;
        }
        Window window = this.f33867a;
        window.clearFlags(134217728);
        window.addFlags(Integer.MIN_VALUE);
        View decorView = window.getDecorView();
        decorView.setSystemUiVisibility(16 | decorView.getSystemUiVisibility());
    }
}
