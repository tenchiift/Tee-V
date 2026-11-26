package d9;

import android.content.Context;
import android.graphics.PorterDuff;
import android.util.TypedValue;

/* JADX INFO: loaded from: classes.dex */
public final class m {

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f21656a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f21657b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f21658c;
    }

    public static float a(int i10, Context context) {
        return TypedValue.applyDimension(1, i10, context.getResources().getDisplayMetrics());
    }

    public static PorterDuff.Mode b(int i10, PorterDuff.Mode mode) {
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
