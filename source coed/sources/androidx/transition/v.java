package androidx.transition;

import android.annotation.SuppressLint;
import android.os.Build;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public class v extends u {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static boolean f4178i = true;

    public static class a {
        public static void a(View view, int i10) {
            view.setTransitionVisibility(i10);
        }
    }

    @Override // androidx.transition.s
    @SuppressLint({"NewApi"})
    public void d(View view, int i10) {
        if (Build.VERSION.SDK_INT == 28) {
            super.d(view, i10);
        } else if (f4178i) {
            try {
                a.a(view, i10);
            } catch (NoSuchMethodError unused) {
                f4178i = false;
            }
        }
    }
}
