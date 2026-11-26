package studio.scillarium.ottnavigator.ui.views;

import ah.v2;
import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import cc.n;
import cc.r;
import kotlin.jvm.internal.l;
import net.steamcrafted.materialiconlib.MaterialIconView;
import oh.s1;
import rh.v;
import vh.m1;

/* JADX INFO: loaded from: classes4.dex */
public final class StackedIconView extends LinearLayout {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final /* synthetic */ int f33841e = 0;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f33842a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f33843b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f33844c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final n f33845d;

    public StackedIconView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 4);
    }

    public StackedIconView(Context context, AttributeSet attributeSet, int i10) {
        super(context, (i10 & 2) != 0 ? null : attributeSet, 0);
        boolean z10 = m1.f35931a;
        this.f33842a = m1.m(46);
        this.f33845d = new n(new v(context, 0));
        if (isInEditMode()) {
            MaterialIconView materialIconView = new MaterialIconView(context);
            materialIconView.setIcon(2016);
            materialIconView.setColor(-1);
            materialIconView.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
            addView(materialIconView, new LinearLayout.LayoutParams(-1, -1));
        }
    }

    public static View a(StackedIconView stackedIconView, String str, int i10, Integer num, v2 v2Var, int i11) {
        int i12 = (i11 & 4) != 0 ? 0 : 8;
        View view = null;
        if ((i11 & 8) != 0) {
            num = null;
        }
        if ((i11 & 16) != 0) {
            v2Var = null;
        }
        stackedIconView.getClass();
        int i13 = 0;
        while (i13 < stackedIconView.getChildCount()) {
            int i14 = i13 + 1;
            View childAt = stackedIconView.getChildAt(i13);
            if (childAt == null) {
                throw new IndexOutOfBoundsException();
            }
            if (l.a(childAt.getTag(), str)) {
                view = childAt;
                break;
            }
            i13 = i14;
        }
        if (view != null) {
            view.setVisibility(i12);
            return view;
        }
        MaterialIconView materialIconView = new MaterialIconView(stackedIconView.getContext());
        materialIconView.setVisibility(i12);
        materialIconView.setTag(str);
        materialIconView.setIcon(Integer.valueOf(i10));
        materialIconView.setColor(num != null ? num.intValue() : stackedIconView.getItemColor());
        materialIconView.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
        if (v2Var != null) {
            materialIconView.setClickable(true);
            materialIconView.setFocusable(false);
            materialIconView.setOnClickListener(new s1(v2Var, 1));
        }
        int i15 = stackedIconView.f33844c;
        materialIconView.setPadding(i15, i15, i15, i15);
        int i16 = stackedIconView.f33842a;
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(i16, i16);
        int i17 = stackedIconView.f33843b;
        layoutParams.setMargins(i17, i17, i17, i17);
        r rVar = r.f5602a;
        stackedIconView.addView(materialIconView, layoutParams);
        return materialIconView;
    }

    private final int getItemColor() {
        return ((Number) this.f33845d.getValue()).intValue();
    }

    public final void b(String str) {
        View childAt;
        int i10 = 0;
        while (true) {
            if (!(i10 < getChildCount())) {
                childAt = null;
                break;
            }
            int i11 = i10 + 1;
            childAt = getChildAt(i10);
            if (childAt == null) {
                throw new IndexOutOfBoundsException();
            }
            if (l.a(childAt.getTag(), str)) {
                break;
            } else {
                i10 = i11;
            }
        }
        if (childAt != null) {
            removeView(childAt);
        }
    }

    public final void c(int i10, String str) {
        View childAt;
        int i11 = 0;
        while (true) {
            if (!(i11 < getChildCount())) {
                childAt = null;
                break;
            }
            int i12 = i11 + 1;
            childAt = getChildAt(i11);
            if (childAt == null) {
                throw new IndexOutOfBoundsException();
            }
            if (l.a(childAt.getTag(), str)) {
                break;
            } else {
                i11 = i12;
            }
        }
        if (childAt != null) {
            childAt.setVisibility(i10);
        }
    }

    public final int getItemMarginPx() {
        return this.f33843b;
    }

    public final int getItemPaddingPx() {
        return this.f33844c;
    }

    public final int getItemSizePx() {
        return this.f33842a;
    }

    public final void setItemMarginPx(int i10) {
        this.f33843b = i10;
    }

    public final void setItemPaddingPx(int i10) {
        this.f33844c = i10;
    }

    public final void setItemSizePx(int i10) {
        this.f33842a = i10;
    }
}
