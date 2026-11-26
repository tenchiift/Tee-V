package androidx.slidingpanelayout.widget;

import android.R;
import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.os.Parcel;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.util.Log;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import androidx.customview.view.AbsSavedState;
import java.util.WeakHashMap;
import t0.i0;
import t0.p0;
import t0.x0;

/* JADX INFO: loaded from: classes.dex */
public class SlidingPaneLayout extends ViewGroup {

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final boolean f4081o;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f4082a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f4083b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Drawable f4084c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public Drawable f4085d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f4086e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public View f4087f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public float f4088g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public float f4089h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f4090i;
    public float j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public float f4091k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f4092l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f4093m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f4094n;

    public static class SavedState extends AbsSavedState {
        public static final Parcelable.Creator<SavedState> CREATOR = new a();

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public boolean f4095c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f4096d;

        public class a implements Parcelable.ClassLoaderCreator<SavedState> {
            @Override // android.os.Parcelable.Creator
            public final Object createFromParcel(Parcel parcel) {
                return new SavedState(parcel);
            }

            @Override // android.os.Parcelable.ClassLoaderCreator
            public final SavedState createFromParcel(Parcel parcel, ClassLoader classLoader) {
                return new SavedState(parcel);
            }

            @Override // android.os.Parcelable.Creator
            public final Object[] newArray(int i10) {
                return new SavedState[i10];
            }
        }

        public SavedState(Parcel parcel) {
            super(parcel, null);
            this.f4095c = parcel.readInt() != 0;
            this.f4096d = parcel.readInt();
        }

        @Override // androidx.customview.view.AbsSavedState, android.os.Parcelable
        public final void writeToParcel(Parcel parcel, int i10) {
            super.writeToParcel(parcel, i10);
            parcel.writeInt(this.f4095c ? 1 : 0);
            parcel.writeInt(this.f4096d);
        }
    }

    public static class TouchBlocker extends FrameLayout {
        @Override // android.view.View
        public final boolean onGenericMotionEvent(MotionEvent motionEvent) {
            return true;
        }

        @Override // android.view.View
        public final boolean onTouchEvent(MotionEvent motionEvent) {
            return true;
        }
    }

    public static class a extends ViewGroup.MarginLayoutParams {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final int[] f4097c = {R.attr.layout_weight};

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public float f4098a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public boolean f4099b;

        public a() {
            super(-1, -1);
            this.f4098a = 0.0f;
        }
    }

    public interface b {
    }

    static {
        f4081o = Build.VERSION.SDK_INT >= 29;
    }

    private l0.b getSystemGestureInsets() {
        x0 x0VarI;
        if (!f4081o || (x0VarI = i0.i(this)) == null) {
            return null;
        }
        return x0VarI.f33986a.j();
    }

    private void setFoldingFeatureObserver(androidx.slidingpanelayout.widget.a aVar) {
        throw null;
    }

    public final boolean a() {
        WeakHashMap<View, p0> weakHashMap = i0.f33904a;
        return getLayoutDirection() == 1;
    }

    @Override // android.view.ViewGroup
    public final void addView(View view, int i10, ViewGroup.LayoutParams layoutParams) {
        if (getChildCount() != 1) {
            super.addView(view, i10, layoutParams);
            return;
        }
        TouchBlocker touchBlocker = new TouchBlocker(view.getContext());
        touchBlocker.addView(view);
        super.addView(touchBlocker, i10, layoutParams);
    }

    public final void b() {
        if (this.f4086e) {
            boolean zA = a();
            a aVar = (a) this.f4087f.getLayoutParams();
            if (zA) {
                getPaddingRight();
                int i10 = ((ViewGroup.MarginLayoutParams) aVar).rightMargin;
                this.f4087f.getWidth();
                getWidth();
            } else {
                getPaddingLeft();
                int i11 = ((ViewGroup.MarginLayoutParams) aVar).leftMargin;
            }
            this.f4087f.getTop();
            throw null;
        }
    }

    @Override // android.view.ViewGroup
    public final boolean checkLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return (layoutParams instanceof a) && super.checkLayoutParams(layoutParams);
    }

    @Override // android.view.View
    public final void computeScroll() {
        throw null;
    }

    @Override // android.view.View
    public final void draw(Canvas canvas) {
        int i10;
        int right;
        super.draw(canvas);
        Drawable drawable = a() ? this.f4085d : this.f4084c;
        View childAt = getChildCount() > 1 ? getChildAt(1) : null;
        if (childAt == null || drawable == null) {
            return;
        }
        int top = childAt.getTop();
        int bottom = childAt.getBottom();
        int intrinsicWidth = drawable.getIntrinsicWidth();
        if (a()) {
            right = childAt.getRight();
            i10 = intrinsicWidth + right;
        } else {
            int left = childAt.getLeft();
            int i11 = left - intrinsicWidth;
            i10 = left;
            right = i11;
        }
        drawable.setBounds(right, top, i10, bottom);
        drawable.draw(canvas);
    }

    @Override // android.view.ViewGroup
    public final boolean drawChild(Canvas canvas, View view, long j) {
        if (a() ^ (!this.f4086e || this.f4088g == 0.0f)) {
            throw null;
        }
        throw null;
    }

    @Override // android.view.ViewGroup
    public final ViewGroup.LayoutParams generateDefaultLayoutParams() {
        return new a();
    }

    @Override // android.view.ViewGroup
    public final ViewGroup.LayoutParams generateLayoutParams(AttributeSet attributeSet) {
        Context context = getContext();
        a aVar = new a(context, attributeSet);
        aVar.f4098a = 0.0f;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, a.f4097c);
        aVar.f4098a = typedArrayObtainStyledAttributes.getFloat(0, 0.0f);
        typedArrayObtainStyledAttributes.recycle();
        return aVar;
    }

    @Override // android.view.ViewGroup
    public final ViewGroup.LayoutParams generateLayoutParams(ViewGroup.LayoutParams layoutParams) {
        if (layoutParams instanceof ViewGroup.MarginLayoutParams) {
            a aVar = new a((ViewGroup.MarginLayoutParams) layoutParams);
            aVar.f4098a = 0.0f;
            return aVar;
        }
        a aVar2 = new a(layoutParams);
        aVar2.f4098a = 0.0f;
        return aVar2;
    }

    @Deprecated
    public int getCoveredFadeColor() {
        return this.f4083b;
    }

    public final int getLockMode() {
        return this.f4094n;
    }

    public int getParallaxDistance() {
        return this.f4090i;
    }

    @Deprecated
    public int getSliderFadeColor() {
        return this.f4082a;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        this.f4093m = true;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        this.f4093m = true;
        Object obj = null;
        obj.getClass();
        throw null;
    }

    @Override // android.view.ViewGroup
    public final boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        if (!this.f4086e && actionMasked == 0 && getChildCount() > 1 && getChildAt(1) != null) {
            motionEvent.getX();
            motionEvent.getY();
            throw null;
        }
        if (!this.f4086e || actionMasked == 3 || actionMasked == 1) {
            throw null;
        }
        if (actionMasked == 0) {
            float x2 = motionEvent.getX();
            float y8 = motionEvent.getY();
            this.j = x2;
            this.f4091k = y8;
            throw null;
        }
        if (actionMasked != 2) {
            throw null;
        }
        float x10 = motionEvent.getX();
        float y9 = motionEvent.getY();
        Math.abs(x10 - this.j);
        Math.abs(y9 - this.f4091k);
        throw null;
    }

    /* JADX WARN: Code duplicated, block: B:39:0x0092  */
    /* JADX WARN: Code duplicated, block: B:40:0x0098  */
    @Override // android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z10, int i10, int i11, int i12, int i13) {
        int i14;
        int left;
        int right;
        int top;
        int bottom;
        int i15;
        int i16;
        int i17;
        int i18;
        int i19;
        boolean zA = a();
        int i20 = i12 - i10;
        int paddingRight = zA ? getPaddingRight() : getPaddingLeft();
        int paddingLeft = zA ? getPaddingLeft() : getPaddingRight();
        int paddingTop = getPaddingTop();
        int childCount = getChildCount();
        if (this.f4093m) {
            this.f4088g = (this.f4086e && this.f4092l) ? 0.0f : 1.0f;
        }
        int i21 = paddingRight;
        int i22 = 0;
        while (true) {
            i14 = 8;
            if (i22 >= childCount) {
                break;
            }
            View childAt = getChildAt(i22);
            if (childAt.getVisibility() != 8) {
                a aVar = (a) childAt.getLayoutParams();
                int measuredWidth = childAt.getMeasuredWidth();
                if (aVar.f4099b) {
                    int iMin = (Math.min(paddingRight, i20 - paddingLeft) - i21) - (((ViewGroup.MarginLayoutParams) aVar).leftMargin + ((ViewGroup.MarginLayoutParams) aVar).rightMargin);
                    int i23 = zA ? ((ViewGroup.MarginLayoutParams) aVar).rightMargin : ((ViewGroup.MarginLayoutParams) aVar).leftMargin;
                    float f10 = iMin;
                    int i24 = (int) (this.f4088g * f10);
                    i15 = i23 + i24 + i21;
                    this.f4088g = i24 / f10;
                } else {
                    if (!this.f4086e || (i16 = this.f4090i) == 0) {
                        i15 = paddingRight;
                    } else {
                        i17 = (int) ((1.0f - this.f4088g) * i16);
                        i15 = paddingRight;
                    }
                    if (zA) {
                        i19 = (i20 - i15) + i17;
                        i18 = i19 - measuredWidth;
                    } else {
                        i18 = i15 - i17;
                        i19 = i18 + measuredWidth;
                    }
                    childAt.layout(i18, paddingTop, i19, childAt.getMeasuredHeight() + paddingTop);
                    i21 = i15;
                    paddingRight = Math.abs(0) + childAt.getWidth() + paddingRight;
                }
                i17 = 0;
                if (zA) {
                    i19 = (i20 - i15) + i17;
                    i18 = i19 - measuredWidth;
                } else {
                    i18 = i15 - i17;
                    i19 = i18 + measuredWidth;
                }
                childAt.layout(i18, paddingTop, i19, childAt.getMeasuredHeight() + paddingTop);
                i21 = i15;
                paddingRight = Math.abs(0) + childAt.getWidth() + paddingRight;
            }
            i22++;
        }
        if (this.f4093m) {
            if (this.f4086e && this.f4090i != 0) {
                float f11 = this.f4088g;
                boolean zA2 = a();
                int childCount2 = getChildCount();
                for (int i25 = 0; i25 < childCount2; i25++) {
                    View childAt2 = getChildAt(i25);
                    if (childAt2 != this.f4087f) {
                        float f12 = 1.0f - this.f4089h;
                        float f13 = this.f4090i;
                        this.f4089h = f11;
                        int i26 = ((int) (f12 * f13)) - ((int) ((1.0f - f11) * f13));
                        if (zA2) {
                            i26 = -i26;
                        }
                        childAt2.offsetLeftAndRight(i26);
                    }
                }
            }
            View view = this.f4087f;
            boolean zA3 = a();
            int width = zA3 ? getWidth() - getPaddingRight() : getPaddingLeft();
            int paddingLeft2 = zA3 ? getPaddingLeft() : getWidth() - getPaddingRight();
            int paddingTop2 = getPaddingTop();
            int height = getHeight() - getPaddingBottom();
            if (view == null || !view.isOpaque()) {
                left = 0;
                right = 0;
                top = 0;
                bottom = 0;
            } else {
                left = view.getLeft();
                right = view.getRight();
                top = view.getTop();
                bottom = view.getBottom();
            }
            int childCount3 = getChildCount();
            int i27 = 0;
            while (i27 < childCount3) {
                View childAt3 = getChildAt(i27);
                if (childAt3 == view) {
                    break;
                }
                if (childAt3.getVisibility() != i14) {
                    childAt3.setVisibility((Math.max(zA3 ? paddingLeft2 : width, childAt3.getLeft()) < left || Math.max(paddingTop2, childAt3.getTop()) < top || Math.min(zA3 ? width : paddingLeft2, childAt3.getRight()) > right || Math.min(height, childAt3.getBottom()) > bottom) ? 0 : 4);
                }
                i27++;
                view = view;
                zA3 = zA3;
                i14 = 8;
            }
        }
        this.f4093m = false;
    }

    @Override // android.view.View
    public final void onMeasure(int i10, int i11) {
        int paddingTop;
        int iMin;
        int i12;
        int iMax;
        int iMakeMeasureSpec;
        int i13;
        int i14;
        int iMakeMeasureSpec2;
        int mode = View.MeasureSpec.getMode(i10);
        int size = View.MeasureSpec.getSize(i10);
        int mode2 = View.MeasureSpec.getMode(i11);
        int size2 = View.MeasureSpec.getSize(i11);
        if (mode2 == Integer.MIN_VALUE) {
            paddingTop = (size2 - getPaddingTop()) - getPaddingBottom();
            iMin = 0;
        } else if (mode2 != 1073741824) {
            iMin = 0;
            paddingTop = 0;
        } else {
            iMin = (size2 - getPaddingTop()) - getPaddingBottom();
            paddingTop = iMin;
        }
        int iMax2 = Math.max((size - getPaddingLeft()) - getPaddingRight(), 0);
        int childCount = getChildCount();
        if (childCount > 2) {
            Log.e("SlidingPaneLayout", "onMeasure: More than two child views are not supported.");
        }
        this.f4087f = null;
        int i15 = 0;
        boolean z10 = false;
        float f10 = 0.0f;
        int i16 = iMax2;
        while (true) {
            i12 = 8;
            if (i15 >= childCount) {
                break;
            }
            View childAt = getChildAt(i15);
            a aVar = (a) childAt.getLayoutParams();
            if (childAt.getVisibility() == 8) {
                aVar.getClass();
            } else {
                float f11 = aVar.f4098a;
                if (f11 > 0.0f) {
                    f10 += f11;
                    if (((ViewGroup.MarginLayoutParams) aVar).width == 0) {
                    }
                    i15++;
                    iMax2 = i14;
                }
                int iMax3 = Math.max(iMax2 - (((ViewGroup.MarginLayoutParams) aVar).leftMargin + ((ViewGroup.MarginLayoutParams) aVar).rightMargin), 0);
                int i17 = ((ViewGroup.MarginLayoutParams) aVar).width;
                i14 = iMax2;
                if (i17 == -2) {
                    iMakeMeasureSpec2 = View.MeasureSpec.makeMeasureSpec(iMax3, mode == 0 ? mode : Integer.MIN_VALUE);
                } else {
                    iMakeMeasureSpec2 = i17 == -1 ? View.MeasureSpec.makeMeasureSpec(iMax3, mode) : View.MeasureSpec.makeMeasureSpec(i17, 1073741824);
                }
                childAt.measure(iMakeMeasureSpec2, ViewGroup.getChildMeasureSpec(i11, getPaddingBottom() + getPaddingTop(), ((ViewGroup.MarginLayoutParams) aVar).height));
                int measuredWidth = childAt.getMeasuredWidth();
                int measuredHeight = childAt.getMeasuredHeight();
                if (measuredHeight > iMin) {
                    if (mode2 == Integer.MIN_VALUE) {
                        iMin = Math.min(measuredHeight, paddingTop);
                    } else if (mode2 == 0) {
                        iMin = measuredHeight;
                    }
                }
                i16 -= measuredWidth;
                if (i15 != 0) {
                    boolean z11 = i16 < 0;
                    aVar.f4099b = z11;
                    z10 |= z11;
                    if (z11) {
                        this.f4087f = childAt;
                    }
                }
                i15++;
                iMax2 = i14;
            }
            i14 = iMax2;
            i15++;
            iMax2 = i14;
        }
        int i18 = iMax2;
        if (z10 || f10 > 0.0f) {
            int i19 = 0;
            while (i19 < childCount) {
                View childAt2 = getChildAt(i19);
                if (childAt2.getVisibility() == i12) {
                    i13 = i19;
                } else {
                    a aVar2 = (a) childAt2.getLayoutParams();
                    int i20 = ((ViewGroup.MarginLayoutParams) aVar2).width;
                    float f12 = aVar2.f4098a;
                    int measuredWidth2 = (i20 != 0 || f12 <= 0.0f) ? childAt2.getMeasuredWidth() : 0;
                    if (z10) {
                        iMax = i18 - (((ViewGroup.MarginLayoutParams) aVar2).leftMargin + ((ViewGroup.MarginLayoutParams) aVar2).rightMargin);
                        iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(iMax, 1073741824);
                    } else if (f12 > 0.0f) {
                        iMax = ((int) ((f12 * Math.max(0, i16)) / f10)) + measuredWidth2;
                        iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(iMax, 1073741824);
                    } else {
                        iMax = measuredWidth2;
                        iMakeMeasureSpec = 0;
                    }
                    int paddingBottom = getPaddingBottom() + getPaddingTop();
                    a aVar3 = (a) childAt2.getLayoutParams();
                    i13 = i19;
                    int iMakeMeasureSpec3 = (((ViewGroup.MarginLayoutParams) aVar3).width != 0 || aVar3.f4098a <= 0.0f) ? View.MeasureSpec.makeMeasureSpec(childAt2.getMeasuredHeight(), 1073741824) : ViewGroup.getChildMeasureSpec(i11, paddingBottom, ((ViewGroup.MarginLayoutParams) aVar3).height);
                    if (measuredWidth2 != iMax) {
                        childAt2.measure(iMakeMeasureSpec, iMakeMeasureSpec3);
                        int measuredHeight2 = childAt2.getMeasuredHeight();
                        if (measuredHeight2 > iMin) {
                            if (mode2 == Integer.MIN_VALUE) {
                                measuredHeight2 = Math.min(measuredHeight2, paddingTop);
                            } else if (mode2 == 0) {
                            }
                            iMin = measuredHeight2;
                        }
                    }
                    i19 = i13 + 1;
                    i12 = 8;
                }
                i19 = i13 + 1;
                i12 = 8;
            }
        }
        setMeasuredDimension(size, getPaddingBottom() + getPaddingTop() + iMin);
        this.f4086e = z10;
        throw null;
    }

    @Override // android.view.View
    public final void onRestoreInstanceState(Parcelable parcelable) {
        if (!(parcelable instanceof SavedState)) {
            super.onRestoreInstanceState(parcelable);
            return;
        }
        SavedState savedState = (SavedState) parcelable;
        super.onRestoreInstanceState(savedState.f2622a);
        if (savedState.f4095c) {
            if (!this.f4086e) {
                this.f4092l = true;
            }
            if (this.f4093m) {
                this.f4092l = true;
            } else {
                b();
            }
        } else {
            if (!this.f4086e) {
                this.f4092l = false;
            }
            if (this.f4093m) {
                this.f4092l = false;
            } else {
                b();
            }
        }
        this.f4092l = savedState.f4095c;
        setLockMode(savedState.f4096d);
    }

    @Override // android.view.View
    public final Parcelable onSaveInstanceState() {
        boolean z10;
        SavedState savedState = new SavedState(super.onSaveInstanceState());
        boolean z11 = this.f4086e;
        if (z11) {
            z10 = !z11 || this.f4088g == 0.0f;
        } else {
            z10 = this.f4092l;
        }
        savedState.f4095c = z10;
        savedState.f4096d = this.f4094n;
        return savedState;
    }

    @Override // android.view.View
    public final void onSizeChanged(int i10, int i11, int i12, int i13) {
        super.onSizeChanged(i10, i11, i12, i13);
        if (i10 != i12) {
            this.f4093m = true;
        }
    }

    @Override // android.view.View
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        if (this.f4086e) {
            throw null;
        }
        return super.onTouchEvent(motionEvent);
    }

    @Override // android.view.ViewGroup, android.view.ViewManager
    public final void removeView(View view) {
        if (view.getParent() instanceof TouchBlocker) {
            super.removeView((View) view.getParent());
        } else {
            super.removeView(view);
        }
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final void requestChildFocus(View view, View view2) {
        super.requestChildFocus(view, view2);
        if (isInTouchMode() || this.f4086e) {
            return;
        }
        this.f4092l = view == this.f4087f;
    }

    @Deprecated
    public void setCoveredFadeColor(int i10) {
        this.f4083b = i10;
    }

    public final void setLockMode(int i10) {
        this.f4094n = i10;
    }

    @Deprecated
    public void setPanelSlideListener(b bVar) {
        if (bVar != null) {
            throw null;
        }
    }

    public void setParallaxDistance(int i10) {
        this.f4090i = i10;
        requestLayout();
    }

    @Deprecated
    public void setShadowDrawable(Drawable drawable) {
        setShadowDrawableLeft(drawable);
    }

    public void setShadowDrawableLeft(Drawable drawable) {
        this.f4084c = drawable;
    }

    public void setShadowDrawableRight(Drawable drawable) {
        this.f4085d = drawable;
    }

    @Deprecated
    public void setShadowResource(int i10) {
        setShadowDrawableLeft(getResources().getDrawable(i10));
    }

    public void setShadowResourceLeft(int i10) {
        setShadowDrawableLeft(getContext().getDrawable(i10));
    }

    public void setShadowResourceRight(int i10) {
        setShadowDrawableRight(getContext().getDrawable(i10));
    }

    @Deprecated
    public void setSliderFadeColor(int i10) {
        this.f4082a = i10;
    }
}
