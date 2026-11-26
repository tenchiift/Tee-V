package androidx.viewpager.widget;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.text.method.SingleLineTransformationMethod;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.TextView;
import java.lang.ref.WeakReference;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public class PagerTitleStrip extends ViewGroup {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public ViewPager f4202a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f4203b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public WeakReference<g2.a> f4204c;

    public static class a extends SingleLineTransformationMethod {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public Locale f4205a;

        @Override // android.text.method.ReplacementTransformationMethod, android.text.method.TransformationMethod
        public final CharSequence getTransformation(CharSequence charSequence, View view) {
            CharSequence transformation = super.getTransformation(charSequence, view);
            if (transformation != null) {
                return transformation.toString().toUpperCase(this.f4205a);
            }
            return null;
        }
    }

    private static void setSingleLineAllCaps(TextView textView) {
        Context context = textView.getContext();
        a aVar = new a();
        aVar.f4205a = context.getResources().getConfiguration().locale;
        textView.setTransformationMethod(aVar);
    }

    public void a(float f10) {
        throw null;
    }

    public int getMinHeight() {
        Drawable background = getBackground();
        if (background != null) {
            return background.getIntrinsicHeight();
        }
        return 0;
    }

    public int getTextSpacing() {
        return this.f4203b;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        ViewParent parent = getParent();
        if (!(parent instanceof ViewPager)) {
            throw new IllegalStateException("PagerTitleStrip must be a direct child of a ViewPager.");
        }
        ((ViewPager) parent).getAdapter();
        throw null;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        ViewPager viewPager = this.f4202a;
        if (viewPager == null) {
            return;
        }
        g2.a adapter = viewPager.getAdapter();
        if (adapter != null) {
            adapter.f23088a.unregisterObserver(null);
            this.f4204c = null;
        }
        ViewPager viewPager2 = this.f4202a;
        if (viewPager2 != null) {
            viewPager2.getCurrentItem();
            throw null;
        }
        this.f4202a.getClass();
        throw null;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z10, int i10, int i11, int i12, int i13) {
        if (this.f4202a != null) {
            a(0.0f);
        }
    }

    @Override // android.view.View
    public final void onMeasure(int i10, int i11) {
        if (View.MeasureSpec.getMode(i10) != 1073741824) {
            throw new IllegalStateException("Must measure with an exact width");
        }
        ViewGroup.getChildMeasureSpec(i11, getPaddingBottom() + getPaddingTop(), -2);
        ViewGroup.getChildMeasureSpec(i10, (int) (View.MeasureSpec.getSize(i10) * 0.2f), -2);
        throw null;
    }

    @Override // android.view.View, android.view.ViewParent
    public final void requestLayout() {
    }

    public void setGravity(int i10) {
    }

    public void setNonPrimaryAlpha(float f10) {
        throw null;
    }

    public void setTextColor(int i10) {
        throw null;
    }

    public void setTextSpacing(int i10) {
        this.f4203b = i10;
    }
}
