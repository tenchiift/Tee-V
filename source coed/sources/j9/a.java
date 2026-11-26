package j9;

import android.R;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Color;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.InsetDrawable;
import android.graphics.drawable.RippleDrawable;
import android.os.Build;
import android.util.Log;
import android.util.StateSet;
import android.util.TypedValue;
import i9.b;
import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final int[] f25622a = {R.attr.state_pressed};

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final int[] f25623b = {R.attr.state_focused};

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final int[] f25624c = {R.attr.state_selected, R.attr.state_pressed};

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final int[] f25625d = {R.attr.state_selected};

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final int[] f25626e = {R.attr.state_enabled, R.attr.state_pressed};

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final String f25627f = a.class.getSimpleName();

    /* JADX INFO: renamed from: j9.a$a, reason: collision with other inner class name */
    public static class C0256a {
        /* JADX INFO: Access modifiers changed from: private */
        public static Drawable b(Context context, int i10) {
            ColorStateList colorStateListC;
            GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setColor(-1);
            gradientDrawable.setShape(1);
            InsetDrawable insetDrawable = new InsetDrawable((Drawable) gradientDrawable, i10, i10, i10, i10);
            ColorStateList colorStateListValueOf = ColorStateList.valueOf(0);
            TypedValue typedValueA = b.a(studio.scillarium.ottnavigator.R.attr.colorControlHighlight, context);
            if (typedValueA != null) {
                int i11 = typedValueA.resourceId;
                colorStateListC = i11 != 0 ? j0.a.c(i11, context) : ColorStateList.valueOf(typedValueA.data);
            } else {
                colorStateListC = null;
            }
            if (colorStateListC != null) {
                colorStateListValueOf = colorStateListC;
            }
            return new RippleDrawable(colorStateListValueOf, null, insetDrawable);
        }
    }

    public static ColorStateList a(ColorStateList colorStateList) {
        int[] iArr = f25623b;
        return new ColorStateList(new int[][]{f25625d, iArr, StateSet.NOTHING}, new int[]{b(colorStateList, f25624c), b(colorStateList, iArr), b(colorStateList, f25622a)});
    }

    public static int b(ColorStateList colorStateList, int[] iArr) {
        int colorForState = colorStateList != null ? colorStateList.getColorForState(iArr, colorStateList.getDefaultColor()) : 0;
        return l0.a.i(colorForState, Math.min(Color.alpha(colorForState) * 2, SnappyFramed.STREAM_IDENTIFIER_FLAG));
    }

    public static ColorStateList c(ColorStateList colorStateList) {
        if (colorStateList == null) {
            return ColorStateList.valueOf(0);
        }
        int i10 = Build.VERSION.SDK_INT;
        if (i10 >= 22 && i10 <= 27 && Color.alpha(colorStateList.getDefaultColor()) == 0 && Color.alpha(colorStateList.getColorForState(f25626e, 0)) != 0) {
            Log.w(f25627f, "Use a non-transparent color for the default color as it will be used to finish ripple animations.");
        }
        return colorStateList;
    }
}
