package androidx.appcompat.widget;

import android.R;
import android.graphics.Insets;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.os.Build;
import com.huawei.hms.ads.jsb.constant.Constant;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;

/* JADX INFO: loaded from: classes.dex */
public final class b0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final int[] f1983a = {R.attr.state_checked};

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final int[] f1984b = new int[0];

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final Rect f1985c = new Rect();

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final boolean f1986a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final Method f1987b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final Field f1988c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public static final Field f1989d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public static final Field f1990e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public static final Field f1991f;

        /* JADX WARN: Code duplicated, block: B:26:0x0056  */
        /* JADX WARN: Code duplicated, block: B:27:0x0063  */
        static {
            Method method;
            Field field;
            Field field2;
            Field field3;
            Field field4;
            boolean z10;
            try {
                Class<?> cls = Class.forName("android.graphics.Insets");
                method = Drawable.class.getMethod("getOpticalInsets", null);
                try {
                    field = cls.getField("left");
                    try {
                        field2 = cls.getField(Constant.MAP_KEY_TOP);
                        try {
                            field3 = cls.getField("right");
                            try {
                                field4 = cls.getField("bottom");
                                z10 = true;
                            } catch (ClassNotFoundException | NoSuchFieldException | NoSuchMethodException unused) {
                                field4 = null;
                                z10 = false;
                            }
                        } catch (ClassNotFoundException | NoSuchFieldException | NoSuchMethodException unused2) {
                            field3 = null;
                        }
                    } catch (ClassNotFoundException unused3) {
                        field2 = null;
                        field3 = field2;
                        field4 = null;
                        z10 = false;
                        if (z10) {
                            f1987b = method;
                            f1988c = field;
                            f1989d = field2;
                            f1990e = field3;
                            f1991f = field4;
                            f1986a = true;
                            return;
                        }
                        f1987b = null;
                        f1988c = null;
                        f1989d = null;
                        f1990e = null;
                        f1991f = null;
                        f1986a = false;
                    } catch (NoSuchFieldException unused4) {
                        field2 = null;
                        field3 = field2;
                        field4 = null;
                        z10 = false;
                        if (z10) {
                            f1987b = method;
                            f1988c = field;
                            f1989d = field2;
                            f1990e = field3;
                            f1991f = field4;
                            f1986a = true;
                            return;
                        }
                        f1987b = null;
                        f1988c = null;
                        f1989d = null;
                        f1990e = null;
                        f1991f = null;
                        f1986a = false;
                    } catch (NoSuchMethodException unused5) {
                        field2 = null;
                        field3 = field2;
                        field4 = null;
                        z10 = false;
                        if (z10) {
                            f1987b = method;
                            f1988c = field;
                            f1989d = field2;
                            f1990e = field3;
                            f1991f = field4;
                            f1986a = true;
                            return;
                        }
                        f1987b = null;
                        f1988c = null;
                        f1989d = null;
                        f1990e = null;
                        f1991f = null;
                        f1986a = false;
                    }
                } catch (ClassNotFoundException unused6) {
                    field = null;
                    field2 = field;
                    field3 = field2;
                    field4 = null;
                    z10 = false;
                    if (z10) {
                        f1987b = method;
                        f1988c = field;
                        f1989d = field2;
                        f1990e = field3;
                        f1991f = field4;
                        f1986a = true;
                        return;
                    }
                    f1987b = null;
                    f1988c = null;
                    f1989d = null;
                    f1990e = null;
                    f1991f = null;
                    f1986a = false;
                } catch (NoSuchFieldException unused7) {
                    field = null;
                    field2 = field;
                    field3 = field2;
                    field4 = null;
                    z10 = false;
                    if (z10) {
                        f1987b = method;
                        f1988c = field;
                        f1989d = field2;
                        f1990e = field3;
                        f1991f = field4;
                        f1986a = true;
                        return;
                    }
                    f1987b = null;
                    f1988c = null;
                    f1989d = null;
                    f1990e = null;
                    f1991f = null;
                    f1986a = false;
                } catch (NoSuchMethodException unused8) {
                    field = null;
                    field2 = field;
                    field3 = field2;
                    field4 = null;
                    z10 = false;
                    if (z10) {
                        f1987b = method;
                        f1988c = field;
                        f1989d = field2;
                        f1990e = field3;
                        f1991f = field4;
                        f1986a = true;
                        return;
                    }
                    f1987b = null;
                    f1988c = null;
                    f1989d = null;
                    f1990e = null;
                    f1991f = null;
                    f1986a = false;
                }
            } catch (ClassNotFoundException unused9) {
                method = null;
                field = null;
            } catch (NoSuchFieldException unused10) {
                method = null;
                field = null;
            } catch (NoSuchMethodException unused11) {
                method = null;
                field = null;
            }
            if (z10) {
                f1987b = method;
                f1988c = field;
                f1989d = field2;
                f1990e = field3;
                f1991f = field4;
                f1986a = true;
                return;
            }
            f1987b = null;
            f1988c = null;
            f1989d = null;
            f1990e = null;
            f1991f = null;
            f1986a = false;
        }
    }

    public static class b {
        public static Insets a(Drawable drawable) {
            return drawable.getOpticalInsets();
        }
    }

    public static void a(Drawable drawable) {
        String name = drawable.getClass().getName();
        int i10 = Build.VERSION.SDK_INT;
        int[] iArr = f1983a;
        int[] iArr2 = f1984b;
        if (i10 == 21 && "android.graphics.drawable.VectorDrawable".equals(name)) {
            int[] state = drawable.getState();
            if (state == null || state.length == 0) {
                drawable.setState(iArr);
            } else {
                drawable.setState(iArr2);
            }
            drawable.setState(state);
            return;
        }
        if (i10 < 29 || i10 >= 31 || !"android.graphics.drawable.ColorStateListDrawable".equals(name)) {
            return;
        }
        int[] state2 = drawable.getState();
        if (state2 == null || state2.length == 0) {
            drawable.setState(iArr);
        } else {
            drawable.setState(iArr2);
        }
        drawable.setState(state2);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static Rect b(Drawable drawable) {
        Object objA;
        int i10 = Build.VERSION.SDK_INT;
        if (i10 >= 29) {
            Insets insetsA = b.a(drawable);
            return new Rect(insetsA.left, insetsA.top, insetsA.right, insetsA.bottom);
        }
        if (drawable instanceof m0.d) {
            objA = drawable;
            objA = ((m0.d) drawable).a();
        }
        if (i10 >= 29) {
            boolean z10 = a.f1986a;
        } else if (a.f1986a) {
            try {
                Object objInvoke = a.f1987b.invoke(objA, null);
                if (objInvoke != null) {
                    return new Rect(a.f1988c.getInt(objInvoke), a.f1989d.getInt(objInvoke), a.f1990e.getInt(objInvoke), a.f1991f.getInt(objInvoke));
                }
            } catch (IllegalAccessException | InvocationTargetException unused) {
            }
        }
        return f1985c;
    }

    public static PorterDuff.Mode c(int i10, PorterDuff.Mode mode) {
        if (i10 == 3) {
            return PorterDuff.Mode.SRC_OVER;
        }
        if (i10 == 5) {
            return PorterDuff.Mode.SRC_IN;
        }
        if (i10 == 9) {
            return PorterDuff.Mode.SRC_ATOP;
        }
        switch (i10) {
            case 14:
                return PorterDuff.Mode.MULTIPLY;
            case 15:
                return PorterDuff.Mode.SCREEN;
            case 16:
                return PorterDuff.Mode.ADD;
            default:
                return mode;
        }
    }
}
