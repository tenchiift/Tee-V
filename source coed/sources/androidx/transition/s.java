package androidx.transition;

import android.annotation.SuppressLint;
import android.util.Log;
import android.view.View;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;

/* JADX INFO: loaded from: classes.dex */
public class s {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static boolean f4170a = true;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static Method f4171b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static boolean f4172c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static Field f4173d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static boolean f4174e;

    public static class a {
        public static float a(View view) {
            return view.getTransitionAlpha();
        }

        public static void b(View view, float f10) {
            view.setTransitionAlpha(f10);
        }
    }

    @SuppressLint({"NewApi"})
    public float a(View view) {
        if (f4170a) {
            try {
                return a.a(view);
            } catch (NoSuchMethodError unused) {
                f4170a = false;
            }
        }
        return view.getAlpha();
    }

    @SuppressLint({"BanUncheckedReflection"})
    public void b(View view, int i10, int i11, int i12, int i13) {
        if (!f4172c) {
            try {
                Class cls = Integer.TYPE;
                Method declaredMethod = View.class.getDeclaredMethod("setFrame", cls, cls, cls, cls);
                f4171b = declaredMethod;
                declaredMethod.setAccessible(true);
            } catch (NoSuchMethodException e10) {
                Log.i("ViewUtilsApi19", "Failed to retrieve setFrame method", e10);
            }
            f4172c = true;
        }
        Method method = f4171b;
        if (method != null) {
            try {
                method.invoke(view, Integer.valueOf(i10), Integer.valueOf(i11), Integer.valueOf(i12), Integer.valueOf(i13));
            } catch (IllegalAccessException unused) {
            } catch (InvocationTargetException e11) {
                throw new RuntimeException(e11.getCause());
            }
        }
    }

    @SuppressLint({"NewApi"})
    public void c(View view, float f10) {
        if (f4170a) {
            try {
                a.b(view, f10);
                return;
            } catch (NoSuchMethodError unused) {
                f4170a = false;
            }
        }
        view.setAlpha(f10);
    }

    @SuppressLint({"SoonBlockedPrivateApi"})
    public void d(View view, int i10) {
        if (!f4174e) {
            try {
                Field declaredField = View.class.getDeclaredField("mViewFlags");
                f4173d = declaredField;
                declaredField.setAccessible(true);
            } catch (NoSuchFieldException unused) {
                Log.i("ViewUtilsApi19", "fetchViewFlagsField: ");
            }
            f4174e = true;
        }
        Field field = f4173d;
        if (field != null) {
            try {
                f4173d.setInt(view, i10 | (field.getInt(view) & (-13)));
            } catch (IllegalAccessException unused2) {
            }
        }
    }
}
