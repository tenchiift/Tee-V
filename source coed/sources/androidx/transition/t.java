package androidx.transition;

import android.annotation.SuppressLint;
import android.graphics.Matrix;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public class t extends s {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static boolean f4175f = true;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static boolean f4176g = true;

    public static class a {
        public static void a(View view, Matrix matrix) {
            view.setAnimationMatrix(matrix);
        }

        public static void b(View view, Matrix matrix) {
            view.transformMatrixToGlobal(matrix);
        }

        public static void c(View view, Matrix matrix) {
            view.transformMatrixToLocal(matrix);
        }
    }

    @SuppressLint({"NewApi"})
    public void e(View view, Matrix matrix) {
        if (f4175f) {
            try {
                a.b(view, matrix);
            } catch (NoSuchMethodError unused) {
                f4175f = false;
            }
        }
    }

    @SuppressLint({"NewApi"})
    public void f(View view, Matrix matrix) {
        if (f4176g) {
            try {
                a.c(view, matrix);
            } catch (NoSuchMethodError unused) {
                f4176g = false;
            }
        }
    }
}
