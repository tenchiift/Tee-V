package t0;

import android.view.View;
import android.view.Window;

/* JADX INFO: loaded from: classes.dex */
public class a1 extends ed.j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Window f33867a;

    public a1(Window window, z zVar) {
        this.f33867a = window;
    }

    public final void f(int i10) {
        View decorView = this.f33867a.getDecorView();
        decorView.setSystemUiVisibility((~i10) & decorView.getSystemUiVisibility());
    }
}
