package k0;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.graphics.Typeface;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.util.SparseArray;
import android.util.TypedValue;
import j$.util.Objects;
import java.io.IOException;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.WeakHashMap;
import org.xmlpull.v1.XmlPullParserException;

/* JADX INFO: loaded from: classes.dex */
public final class h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final ThreadLocal<TypedValue> f26118a = new ThreadLocal<>();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final WeakHashMap<c, SparseArray<b>> f26119b = new WeakHashMap<>(0);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final Object f26120c = new Object();

    public static class a {
        public static ColorStateList a(Resources resources, int i10, Resources.Theme theme) {
            return resources.getColorStateList(i10, theme);
        }
    }

    public static class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final ColorStateList f26121a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final Configuration f26122b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f26123c;

        public b(ColorStateList colorStateList, Configuration configuration, Resources.Theme theme) {
            this.f26121a = colorStateList;
            this.f26122b = configuration;
            this.f26123c = theme == null ? 0 : theme.hashCode();
        }
    }

    public static final class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Resources f26124a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final Resources.Theme f26125b;

        public c(Resources resources, Resources.Theme theme) {
            this.f26124a = resources;
            this.f26125b = theme;
        }

        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj != null && c.class == obj.getClass()) {
                c cVar = (c) obj;
                if (this.f26124a.equals(cVar.f26124a) && Objects.equals(this.f26125b, cVar.f26125b)) {
                    return true;
                }
            }
            return false;
        }

        public final int hashCode() {
            return Objects.hash(this.f26124a, this.f26125b);
        }
    }

    public static abstract class d {
        public final void a(final int i10) {
            new Handler(Looper.getMainLooper()).post(new Runnable() { // from class: k0.i
                @Override // java.lang.Runnable
                public final void run() {
                    this.f26129a.b(i10);
                }
            });
        }

        public abstract void b(int i10);

        public abstract void c(Typeface typeface);
    }

    public static final class e {

        public static class a {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public static final Object f26126a = new Object();

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public static Method f26127b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public static boolean f26128c;
        }

        public static class b {
            public static void a(Resources.Theme theme) {
                theme.rebase();
            }
        }

        /* JADX WARN: Code duplicated, block: B:38:0x0035 A[EXC_TOP_SPLITTER, SYNTHETIC] */
        public static void a(Resources.Theme theme) {
            Method method;
            int i10 = Build.VERSION.SDK_INT;
            if (i10 >= 29) {
                b.a(theme);
                return;
            }
            if (i10 >= 23) {
                synchronized (a.f26126a) {
                    if (a.f26128c) {
                        method = a.f26127b;
                        if (method != null) {
                            method.invoke(theme, null);
                        }
                    } else {
                        try {
                            Method declaredMethod = Resources.Theme.class.getDeclaredMethod("rebase", null);
                            a.f26127b = declaredMethod;
                            declaredMethod.setAccessible(true);
                        } catch (NoSuchMethodException e10) {
                            Log.i("ResourcesCompat", "Failed to retrieve rebase() method", e10);
                        }
                        a.f26128c = true;
                        method = a.f26127b;
                        if (method != null) {
                            try {
                                method.invoke(theme, null);
                            } catch (IllegalAccessException | InvocationTargetException e11) {
                                Log.i("ResourcesCompat", "Failed to invoke rebase() method via reflection", e11);
                                a.f26127b = null;
                            }
                        }
                    }
                    throw th;
                }
            }
        }
    }

    public static void a(c cVar, int i10, ColorStateList colorStateList, Resources.Theme theme) {
        synchronized (f26120c) {
            try {
                WeakHashMap<c, SparseArray<b>> weakHashMap = f26119b;
                SparseArray<b> sparseArray = weakHashMap.get(cVar);
                if (sparseArray == null) {
                    sparseArray = new SparseArray<>();
                    weakHashMap.put(cVar, sparseArray);
                }
                sparseArray.append(i10, new b(colorStateList, cVar.f26124a.getConfiguration(), theme));
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public static Typeface b(int i10, Context context) throws Resources.NotFoundException {
        if (context.isRestricted()) {
            return null;
        }
        return c(context, i10, new TypedValue(), 0, null, false, false);
    }

    /* JADX WARN: Code duplicated, block: B:39:0x00c9  */
    public static Typeface c(Context context, int i10, TypedValue typedValue, int i11, d dVar, boolean z10, boolean z11) throws Exception {
        Resources resources = context.getResources();
        resources.getValue(i10, typedValue, true);
        CharSequence charSequence = typedValue.string;
        if (charSequence == null) {
            throw new Resources.NotFoundException("Resource \"" + resources.getResourceName(i10) + "\" (" + Integer.toHexString(i10) + ") is not a Font: " + typedValue);
        }
        String string = charSequence.toString();
        Typeface typefaceA = null;
        if (string.startsWith("res/")) {
            int i12 = typedValue.assetCookie;
            v.f<String, Typeface> fVar = l0.f.f27044b;
            Typeface typeface = (Typeface) fVar.b(l0.f.b(resources, i10, string, i12, i11));
            if (typeface != null) {
                if (dVar != null) {
                    new Handler(Looper.getMainLooper()).post(new com.applovin.impl.mediation.ads.f(2, dVar, typeface));
                }
                typefaceA = typeface;
            } else if (!z11) {
                try {
                    if (string.toLowerCase().endsWith(".xml")) {
                        f.a aVarA = f.a(resources.getXml(i10), resources);
                        if (aVarA == null) {
                            Log.e("ResourcesCompat", "Failed to find font-family tag");
                            if (dVar != null) {
                                dVar.a(-3);
                            }
                        } else {
                            typefaceA = l0.f.a(context, aVarA, resources, i10, string, typedValue.assetCookie, i11, dVar, z10);
                        }
                    } else {
                        int i13 = typedValue.assetCookie;
                        Typeface typefaceE = l0.f.f27043a.e(context, resources, i10, string, i11);
                        if (typefaceE != null) {
                            fVar.c(l0.f.b(resources, i10, string, i13, i11), typefaceE);
                        }
                        if (dVar != null) {
                            if (typefaceE != null) {
                                new Handler(Looper.getMainLooper()).post(new com.applovin.impl.mediation.ads.f(2, dVar, typefaceE));
                            } else {
                                dVar.a(-3);
                            }
                        }
                        typefaceA = typefaceE;
                    }
                } catch (IOException e10) {
                    Log.e("ResourcesCompat", "Failed to read xml resource ".concat(string), e10);
                    if (dVar != null) {
                        dVar.a(-3);
                    }
                } catch (XmlPullParserException e11) {
                    Log.e("ResourcesCompat", "Failed to parse xml resource ".concat(string), e11);
                    if (dVar != null) {
                        dVar.a(-3);
                    }
                }
            }
        } else if (dVar != null) {
            dVar.a(-3);
        }
        if (typefaceA != null || dVar != null || z11) {
            return typefaceA;
        }
        throw new Resources.NotFoundException("Font resource ID #0x" + Integer.toHexString(i10) + " could not be retrieved.");
    }
}
