package w0;

import android.os.Build;
import android.util.Log;
import android.widget.PopupWindow;
import androidx.appcompat.widget.k;
import java.lang.reflect.Field;
import java.lang.reflect.Method;

/* JADX INFO: loaded from: classes.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static Method f36068a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static boolean f36069b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static Field f36070c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static boolean f36071d;

    public static class a {
        public static void a(PopupWindow popupWindow, boolean z10) {
            popupWindow.setOverlapAnchor(z10);
        }

        public static void b(PopupWindow popupWindow, int i10) {
            popupWindow.setWindowLayoutType(i10);
        }
    }

    public static void a(k kVar, boolean z10) {
        if (Build.VERSION.SDK_INT >= 23) {
            a.a(kVar, z10);
            return;
        }
        if (!f36071d) {
            try {
                Field declaredField = PopupWindow.class.getDeclaredField("mOverlapAnchor");
                f36070c = declaredField;
                declaredField.setAccessible(true);
            } catch (NoSuchFieldException e10) {
                Log.i("PopupWindowCompatApi21", "Could not fetch mOverlapAnchor field from PopupWindow", e10);
            }
            f36071d = true;
        }
        Field field = f36070c;
        if (field != null) {
            try {
                field.set(kVar, Boolean.valueOf(z10));
            } catch (IllegalAccessException e11) {
                Log.i("PopupWindowCompatApi21", "Could not set overlap anchor field in PopupWindow", e11);
            }
        }
    }

    public static void b(PopupWindow popupWindow, int i10) {
        if (Build.VERSION.SDK_INT >= 23) {
            a.b(popupWindow, i10);
            return;
        }
        if (!f36069b) {
            try {
                Method declaredMethod = PopupWindow.class.getDeclaredMethod("setWindowLayoutType", Integer.TYPE);
                f36068a = declaredMethod;
                declaredMethod.setAccessible(true);
            } catch (Exception unused) {
            }
            f36069b = true;
        }
        Method method = f36068a;
        if (method != null) {
            try {
                method.invoke(popupWindow, Integer.valueOf(i10));
            } catch (Exception unused2) {
            }
        }
    }
}
