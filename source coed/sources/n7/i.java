package n7;

import android.R;
import android.content.res.ColorStateList;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import com.google.android.gms.cast.framework.media.widget.ExpandedControllerActivity;

/* JADX INFO: loaded from: classes.dex */
public final class i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final o7.b f28924a = new o7.b("WidgetUtil");

    public static Drawable a(ExpandedControllerActivity expandedControllerActivity, int i10, int i11) {
        ColorStateList colorStateList;
        Drawable drawableG = m0.a.g(expandedControllerActivity.getResources().getDrawable(i11).mutate());
        drawableG.setTintMode(PorterDuff.Mode.SRC_IN);
        if (i10 != 0) {
            colorStateList = j0.a.c(i10, expandedControllerActivity);
        } else {
            int iB = j0.a.b(R.color.white, expandedControllerActivity);
            colorStateList = new ColorStateList(new int[][]{new int[]{R.attr.state_enabled}, new int[]{-16842910}}, new int[]{iB, l0.a.i(iB, 128)});
        }
        drawableG.setTintList(colorStateList);
        return drawableG;
    }
}
