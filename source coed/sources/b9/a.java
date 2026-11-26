package b9;

import android.content.Context;
import i9.b;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final int f4566f = (int) Math.round(5.1000000000000005d);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final boolean f4567a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f4568b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f4569c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f4570d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final float f4571e;

    public a(Context context) {
        boolean zB = b.b(context, false, R.attr.elevationOverlayEnabled);
        int iE = ah.a.e(context, R.attr.elevationOverlayColor, 0);
        int iE2 = ah.a.e(context, R.attr.elevationOverlayAccentColor, 0);
        int iE3 = ah.a.e(context, R.attr.colorSurface, 0);
        float f10 = context.getResources().getDisplayMetrics().density;
        this.f4567a = zB;
        this.f4568b = iE;
        this.f4569c = iE2;
        this.f4570d = iE3;
        this.f4571e = f10;
    }
}
