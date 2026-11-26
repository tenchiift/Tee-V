package t0;

import android.view.View;
import android.view.Window;

/* JADX INFO: loaded from: classes.dex */
public class b1 extends a1 {
    @Override // ed.j
    public final void e(boolean z10) {
        if (!z10) {
            f(8192);
            return;
        }
        Window window = this.f33867a;
        window.clearFlags(67108864);
        window.addFlags(Integer.MIN_VALUE);
        View decorView = window.getDecorView();
        decorView.setSystemUiVisibility(8192 | decorView.getSystemUiVisibility());
    }
}
