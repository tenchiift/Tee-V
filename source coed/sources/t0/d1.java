package t0;

import android.view.View;
import android.view.Window;
import android.view.WindowInsetsController;

/* JADX INFO: loaded from: classes.dex */
public class d1 extends ed.j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final WindowInsetsController f33889a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Window f33890b;

    public d1(Window window, z zVar) {
        WindowInsetsController insetsController = window.getInsetsController();
        new v.g();
        this.f33889a = insetsController;
        this.f33890b = window;
    }

    @Override // ed.j
    public final void d(boolean z10) {
        Window window = this.f33890b;
        if (z10) {
            if (window != null) {
                View decorView = window.getDecorView();
                decorView.setSystemUiVisibility(decorView.getSystemUiVisibility() | 16);
            }
            this.f33889a.setSystemBarsAppearance(16, 16);
            return;
        }
        if (window != null) {
            View decorView2 = window.getDecorView();
            decorView2.setSystemUiVisibility(decorView2.getSystemUiVisibility() & (-17));
        }
        this.f33889a.setSystemBarsAppearance(0, 16);
    }

    @Override // ed.j
    public final void e(boolean z10) {
        Window window = this.f33890b;
        if (z10) {
            if (window != null) {
                View decorView = window.getDecorView();
                decorView.setSystemUiVisibility(decorView.getSystemUiVisibility() | 8192);
            }
            this.f33889a.setSystemBarsAppearance(8, 8);
            return;
        }
        if (window != null) {
            View decorView2 = window.getDecorView();
            decorView2.setSystemUiVisibility(decorView2.getSystemUiVisibility() & (-8193));
        }
        this.f33889a.setSystemBarsAppearance(0, 8);
    }
}
