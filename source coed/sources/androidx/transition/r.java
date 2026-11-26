package androidx.transition;

import android.graphics.Rect;
import android.os.Build;
import android.util.Property;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class r {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final t f4168a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final a f4169b;

    public class a extends Property<View, Float> {
        @Override // android.util.Property
        public final Float get(View view) {
            return Float.valueOf(r.f4168a.a(view));
        }

        @Override // android.util.Property
        public final void set(View view, Float f10) {
            float fFloatValue = f10.floatValue();
            r.f4168a.c(view, fFloatValue);
        }
    }

    public class b extends Property<View, Rect> {
        @Override // android.util.Property
        public final Rect get(View view) {
            return view.getClipBounds();
        }

        @Override // android.util.Property
        public final void set(View view, Rect rect) {
            view.setClipBounds(rect);
        }
    }

    static {
        int i10 = Build.VERSION.SDK_INT;
        if (i10 >= 29) {
            f4168a = new w();
        } else if (i10 >= 23) {
            f4168a = new v();
        } else if (i10 >= 22) {
            f4168a = new u();
        } else {
            f4168a = new t();
        }
        f4169b = new a(Float.class, "translationAlpha");
        new b(Rect.class, "clipBounds");
    }

    public static void a(View view, int i10, int i11, int i12, int i13) {
        f4168a.b(view, i10, i11, i12, i13);
    }

    public static void b(View view, int i10) {
        f4168a.d(view, i10);
    }
}
