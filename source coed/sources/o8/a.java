package o8;

import android.view.animation.DecelerateInterpolator;
import android.view.animation.LinearInterpolator;
import androidx.appcompat.view.menu.r;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final LinearInterpolator f29732a = new LinearInterpolator();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final l1.b f29733b = new l1.b(l1.b.f27063c);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final l1.a f29734c = new l1.a();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final l1.c f29735d = new l1.c(l1.c.f27064c);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final DecelerateInterpolator f29736e = new DecelerateInterpolator();

    public static float a(float f10, float f11, float f12) {
        return r.d(f11, f10, f12, f10);
    }

    public static float b(float f10, float f11, float f12, float f13, float f14) {
        if (f14 <= f12) {
            return f10;
        }
        return f14 >= f13 ? f11 : a(f10, f11, (f14 - f12) / (f13 - f12));
    }

    public static int c(int i10, float f10, int i11) {
        return Math.round(f10 * (i11 - i10)) + i10;
    }
}
