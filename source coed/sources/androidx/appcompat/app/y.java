package androidx.appcompat.app;

import android.util.Log;
import android.util.LongSparseArray;
import java.lang.reflect.Field;

/* JADX INFO: loaded from: classes.dex */
public final class y {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static Field f1464a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static boolean f1465b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static Class<?> f1466c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static boolean f1467d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static Field f1468e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static boolean f1469f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static Field f1470g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static boolean f1471h;

    public static void a(Object obj) {
        LongSparseArray longSparseArray;
        if (!f1467d) {
            try {
                f1466c = Class.forName("android.content.res.ThemedResourceCache");
            } catch (ClassNotFoundException e10) {
                Log.e("ResourcesFlusher", "Could not find ThemedResourceCache class", e10);
            }
            f1467d = true;
        }
        Class<?> cls = f1466c;
        if (cls == null) {
            return;
        }
        if (!f1469f) {
            try {
                Field declaredField = cls.getDeclaredField("mUnthemedEntries");
                f1468e = declaredField;
                declaredField.setAccessible(true);
            } catch (NoSuchFieldException e11) {
                Log.e("ResourcesFlusher", "Could not retrieve ThemedResourceCache#mUnthemedEntries field", e11);
            }
            f1469f = true;
        }
        Field field = f1468e;
        if (field == null) {
            return;
        }
        try {
            longSparseArray = (LongSparseArray) field.get(obj);
        } catch (IllegalAccessException e12) {
            Log.e("ResourcesFlusher", "Could not retrieve value from ThemedResourceCache#mUnthemedEntries", e12);
            longSparseArray = null;
        }
        if (longSparseArray != null) {
            longSparseArray.clear();
        }
    }
}
