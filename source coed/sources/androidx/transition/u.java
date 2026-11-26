package androidx.transition;

import android.annotation.SuppressLint;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public class u extends t {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static boolean f4177h = true;

    public static class a {
        public static void a(View view, int i10, int i11, int i12, int i13) {
            view.setLeftTopRightBottom(i10, i11, i12, i13);
        }
    }

    @Override // androidx.transition.s
    @SuppressLint({"NewApi"})
    public void b(View view, int i10, int i11, int i12, int i13) {
        if (f4177h) {
            try {
                a.a(view, i10, i11, i12, i13);
            } catch (NoSuchMethodError unused) {
                f4177h = false;
            }
        }
    }
}
