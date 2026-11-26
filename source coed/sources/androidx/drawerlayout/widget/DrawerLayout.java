package androidx.drawerlayout.widget;

import android.R;
import android.annotation.SuppressLint;
import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.os.Parcel;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowInsets;
import androidx.customview.view.AbsSavedState;
import java.util.ArrayList;
import java.util.WeakHashMap;
import t0.i0;
import t0.p0;
import t0.x0;

/* JADX INFO: loaded from: classes.dex */
public class DrawerLayout extends ViewGroup {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final int[] f2623k = {R.attr.layout_gravity};

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final boolean f2624l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final boolean f2625m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final boolean f2626n;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public float f2627a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public float f2628b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f2629c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f2630d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f2631e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f2632f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f2633g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f2634h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public a f2635i;
    public Drawable j;

    public static class SavedState extends AbsSavedState {
        public static final Parcelable.Creator<SavedState> CREATOR = new a();

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f2636c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f2637d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f2638e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public int f2639f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public int f2640g;

        public class a implements Parcelable.ClassLoaderCreator<SavedState> {
            @Override // android.os.Parcelable.Creator
            public final Object createFromParcel(Parcel parcel) {
                return new SavedState(parcel, null);
            }

            @Override // android.os.Parcelable.ClassLoaderCreator
            public final SavedState createFromParcel(Parcel parcel, ClassLoader classLoader) {
                return new SavedState(parcel, classLoader);
            }

            @Override // android.os.Parcelable.Creator
            public final Object[] newArray(int i10) {
                return new SavedState[i10];
            }
        }

        public SavedState(Parcel parcel, ClassLoader classLoader) {
            super(parcel, classLoader);
            this.f2636c = 0;
            this.f2636c = parcel.readInt();
            this.f2637d = parcel.readInt();
            this.f2638e = parcel.readInt();
            this.f2639f = parcel.readInt();
            this.f2640g = parcel.readInt();
        }

        @Override // androidx.customview.view.AbsSavedState, android.os.Parcelable
        public final void writeToParcel(Parcel parcel, int i10) {
            super.writeToParcel(parcel, i10);
            parcel.writeInt(this.f2636c);
            parcel.writeInt(this.f2637d);
            parcel.writeInt(this.f2638e);
            parcel.writeInt(this.f2639f);
            parcel.writeInt(this.f2640g);
        }
    }

    public interface a {
        void a();
    }

    public static class b extends ViewGroup.MarginLayoutParams {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f2641a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public float f2642b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f2643c;
    }

    static {
        int i10 = Build.VERSION.SDK_INT;
        f2624l = true;
        f2625m = true;
        f2626n = i10 >= 29;
    }

    public static boolean f(View view) {
        return ((b) view.getLayoutParams()).f2641a == 0;
    }

    public static boolean g(View view) {
        if (h(view)) {
            return (((b) view.getLayoutParams()).f2643c & 1) == 1;
        }
        throw new IllegalArgumentException("View " + view + " is not a drawer");
    }

    public static boolean h(View view) {
        int i10 = ((b) view.getLayoutParams()).f2641a;
        WeakHashMap<View, p0> weakHashMap = i0.f33904a;
        int absoluteGravity = Gravity.getAbsoluteGravity(i10, view.getLayoutDirection());
        return ((absoluteGravity & 3) == 0 && (absoluteGravity & 5) == 0) ? false : true;
    }

    public final boolean a(View view) {
        int i10 = ((b) view.getLayoutParams()).f2641a;
        WeakHashMap<View, p0> weakHashMap = i0.f33904a;
        return (Gravity.getAbsoluteGravity(i10, getLayoutDirection()) & 3) == 3;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void addFocusables(ArrayList<View> arrayList, int i10, int i11) {
        if (getDescendantFocusability() == 393216) {
            return;
        }
        int childCount = getChildCount();
        boolean z10 = false;
        for (int i12 = 0; i12 < childCount; i12++) {
            View childAt = getChildAt(i12);
            if (!h(childAt)) {
                throw null;
            }
            if (g(childAt)) {
                childAt.addFocusables(arrayList, i10, i11);
                z10 = true;
            }
        }
        if (!z10) {
            throw null;
        }
        throw null;
    }

    @Override // android.view.ViewGroup
    public final void addView(View view, int i10, ViewGroup.LayoutParams layoutParams) {
        View childAt;
        super.addView(view, i10, layoutParams);
        int childCount = getChildCount();
        int i11 = 0;
        while (true) {
            if (i11 >= childCount) {
                childAt = null;
                break;
            }
            childAt = getChildAt(i11);
            if ((((b) childAt.getLayoutParams()).f2643c & 1) == 1) {
                break;
            } else {
                i11++;
            }
        }
        if (childAt != null || h(view)) {
            WeakHashMap<View, p0> weakHashMap = i0.f33904a;
            view.setImportantForAccessibility(4);
        } else {
            WeakHashMap<View, p0> weakHashMap2 = i0.f33904a;
            view.setImportantForAccessibility(1);
        }
        if (f2624l) {
            return;
        }
        i0.q(view, null);
    }

    public final void b(boolean z10) {
        int childCount = getChildCount();
        for (int i10 = 0; i10 < childCount; i10++) {
            View childAt = getChildAt(i10);
            b bVar = (b) childAt.getLayoutParams();
            if (h(childAt)) {
                if (!z10) {
                    childAt.getWidth();
                    if (a(childAt)) {
                        childAt.getTop();
                        throw null;
                    }
                    getWidth();
                    childAt.getTop();
                    throw null;
                }
                bVar.getClass();
            }
        }
        throw null;
    }

    public final View c(int i10) {
        WeakHashMap<View, p0> weakHashMap = i0.f33904a;
        int absoluteGravity = Gravity.getAbsoluteGravity(i10, getLayoutDirection()) & 7;
        int childCount = getChildCount();
        for (int i11 = 0; i11 < childCount; i11++) {
            View childAt = getChildAt(i11);
            int i12 = ((b) childAt.getLayoutParams()).f2641a;
            WeakHashMap<View, p0> weakHashMap2 = i0.f33904a;
            if ((Gravity.getAbsoluteGravity(i12, getLayoutDirection()) & 7) == absoluteGravity) {
                return childAt;
            }
        }
        return null;
    }

    @Override // android.view.ViewGroup
    public final boolean checkLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return (layoutParams instanceof b) && super.checkLayoutParams(layoutParams);
    }

    @Override // android.view.View
    public final void computeScroll() {
        int childCount = getChildCount();
        float fMax = 0.0f;
        for (int i10 = 0; i10 < childCount; i10++) {
            fMax = Math.max(fMax, ((b) getChildAt(i10).getLayoutParams()).f2642b);
        }
        this.f2628b = fMax;
        throw null;
    }

    public final View d() {
        int childCount = getChildCount();
        for (int i10 = 0; i10 < childCount; i10++) {
            View childAt = getChildAt(i10);
            if (h(childAt)) {
                if (!h(childAt)) {
                    throw new IllegalArgumentException("View " + childAt + " is not a drawer");
                }
                if (((b) childAt.getLayoutParams()).f2642b > 0.0f) {
                    return childAt;
                }
            }
        }
        return null;
    }

    @Override // android.view.View
    public final boolean dispatchGenericMotionEvent(MotionEvent motionEvent) {
        if ((motionEvent.getSource() & 2) == 0 || motionEvent.getAction() == 10 || this.f2628b <= 0.0f) {
            return super.dispatchGenericMotionEvent(motionEvent);
        }
        int childCount = getChildCount();
        if (childCount == 0) {
            return false;
        }
        motionEvent.getX();
        motionEvent.getY();
        int i10 = childCount - 1;
        if (i10 < 0) {
            return false;
        }
        getChildAt(i10).getHitRect(null);
        throw null;
    }

    @Override // android.view.ViewGroup
    public final boolean drawChild(Canvas canvas, View view, long j) {
        Drawable background;
        int height = getHeight();
        boolean zF = f(view);
        int width = getWidth();
        int iSave = canvas.save();
        if (zF) {
            int childCount = getChildCount();
            int i10 = 0;
            for (int i11 = 0; i11 < childCount; i11++) {
                View childAt = getChildAt(i11);
                if (childAt != view && childAt.getVisibility() == 0 && (background = childAt.getBackground()) != null && background.getOpacity() == -1 && h(childAt) && childAt.getHeight() >= height) {
                    if (a(childAt)) {
                        int right = childAt.getRight();
                        if (right > i10) {
                            i10 = right;
                        }
                    } else {
                        int left = childAt.getLeft();
                        if (left < width) {
                            width = left;
                        }
                    }
                }
            }
            canvas.clipRect(i10, 0, width, getHeight());
        }
        boolean zDrawChild = super.drawChild(canvas, view, j);
        canvas.restoreToCount(iSave);
        if (this.f2628b <= 0.0f || !zF) {
            return zDrawChild;
        }
        throw null;
    }

    public final int e(View view) {
        if (!h(view)) {
            throw new IllegalArgumentException("View " + view + " is not a drawer");
        }
        int i10 = ((b) view.getLayoutParams()).f2641a;
        WeakHashMap<View, p0> weakHashMap = i0.f33904a;
        int layoutDirection = getLayoutDirection();
        if (i10 == 3) {
            int i11 = this.f2631e;
            if (i11 != 3) {
                return i11;
            }
            int i12 = layoutDirection == 0 ? this.f2633g : this.f2634h;
            if (i12 != 3) {
                return i12;
            }
            return 0;
        }
        if (i10 == 5) {
            int i13 = this.f2632f;
            if (i13 != 3) {
                return i13;
            }
            int i14 = layoutDirection == 0 ? this.f2634h : this.f2633g;
            if (i14 != 3) {
                return i14;
            }
            return 0;
        }
        if (i10 == 8388611) {
            int i15 = this.f2633g;
            if (i15 != 3) {
                return i15;
            }
            int i16 = layoutDirection == 0 ? this.f2631e : this.f2632f;
            if (i16 != 3) {
                return i16;
            }
            return 0;
        }
        if (i10 != 8388613) {
            return 0;
        }
        int i17 = this.f2634h;
        if (i17 != 3) {
            return i17;
        }
        int i18 = layoutDirection == 0 ? this.f2632f : this.f2631e;
        if (i18 != 3) {
            return i18;
        }
        return 0;
    }

    @Override // android.view.ViewGroup
    public final ViewGroup.LayoutParams generateDefaultLayoutParams() {
        b bVar = new b(-1, -1);
        bVar.f2641a = 0;
        return bVar;
    }

    @Override // android.view.ViewGroup
    public final ViewGroup.LayoutParams generateLayoutParams(AttributeSet attributeSet) {
        Context context = getContext();
        b bVar = new b(context, attributeSet);
        bVar.f2641a = 0;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, f2623k);
        bVar.f2641a = typedArrayObtainStyledAttributes.getInt(0, 0);
        typedArrayObtainStyledAttributes.recycle();
        return bVar;
    }

    @Override // android.view.ViewGroup
    public final ViewGroup.LayoutParams generateLayoutParams(ViewGroup.LayoutParams layoutParams) {
        if (layoutParams instanceof b) {
            b bVar = (b) layoutParams;
            b bVar2 = new b(bVar);
            bVar2.f2641a = 0;
            bVar2.f2641a = bVar.f2641a;
            return bVar2;
        }
        if (layoutParams instanceof ViewGroup.MarginLayoutParams) {
            b bVar3 = new b((ViewGroup.MarginLayoutParams) layoutParams);
            bVar3.f2641a = 0;
            return bVar3;
        }
        b bVar4 = new b(layoutParams);
        bVar4.f2641a = 0;
        return bVar4;
    }

    public float getDrawerElevation() {
        if (f2625m) {
            return this.f2627a;
        }
        return 0.0f;
    }

    public Drawable getStatusBarBackgroundDrawable() {
        return this.j;
    }

    public final void i(View view) {
        if (!h(view)) {
            throw new IllegalArgumentException("View " + view + " is not a sliding drawer");
        }
        b bVar = (b) view.getLayoutParams();
        if (!this.f2630d) {
            bVar.f2643c |= 2;
            if (a(view)) {
                view.getTop();
                throw null;
            }
            getWidth();
            view.getWidth();
            view.getTop();
            throw null;
        }
        bVar.f2642b = 1.0f;
        bVar.f2643c = 1;
        int childCount = getChildCount();
        for (int i10 = 0; i10 < childCount; i10++) {
            View childAt = getChildAt(i10);
            if (childAt == view) {
                WeakHashMap<View, p0> weakHashMap = i0.f33904a;
                childAt.setImportantForAccessibility(1);
            } else {
                WeakHashMap<View, p0> weakHashMap2 = i0.f33904a;
                childAt.setImportantForAccessibility(4);
            }
        }
        u0.b.a aVar = u0.b.a.j;
        i0.n(aVar.a(), view);
        i0.j(0, view);
        if (g(view) && e(view) != 2) {
            i0.o(view, aVar, null);
        }
        invalidate();
    }

    public final void j(int i10, int i11) {
        View viewC;
        WeakHashMap<View, p0> weakHashMap = i0.f33904a;
        int absoluteGravity = Gravity.getAbsoluteGravity(i11, getLayoutDirection());
        if (i11 == 3) {
            this.f2631e = i10;
        } else if (i11 == 5) {
            this.f2632f = i10;
        } else if (i11 == 8388611) {
            this.f2633g = i10;
        } else if (i11 == 8388613) {
            this.f2634h = i10;
        }
        if (i10 != 0) {
            throw null;
        }
        if (i10 != 1) {
            if (i10 == 2 && (viewC = c(absoluteGravity)) != null) {
                i(viewC);
                return;
            }
            return;
        }
        View viewC2 = c(absoluteGravity);
        if (viewC2 != null) {
            if (!h(viewC2)) {
                throw new IllegalArgumentException("View " + viewC2 + " is not a sliding drawer");
            }
            b bVar = (b) viewC2.getLayoutParams();
            if (this.f2630d) {
                bVar.f2642b = 0.0f;
                bVar.f2643c = 0;
                invalidate();
                return;
            }
            bVar.f2643c |= 4;
            if (a(viewC2)) {
                viewC2.getWidth();
                viewC2.getTop();
                throw null;
            }
            getWidth();
            viewC2.getTop();
            throw null;
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        this.f2630d = true;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        this.f2630d = true;
    }

    @Override // android.view.View
    public final void onDraw(Canvas canvas) {
        super.onDraw(canvas);
    }

    @Override // android.view.ViewGroup
    public final boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        motionEvent.getActionMasked();
        throw null;
    }

    @Override // android.view.View, android.view.KeyEvent.Callback
    public final boolean onKeyDown(int i10, KeyEvent keyEvent) {
        if (i10 != 4 || d() == null) {
            return super.onKeyDown(i10, keyEvent);
        }
        keyEvent.startTracking();
        return true;
    }

    @Override // android.view.View, android.view.KeyEvent.Callback
    public final boolean onKeyUp(int i10, KeyEvent keyEvent) {
        if (i10 != 4) {
            return super.onKeyUp(i10, keyEvent);
        }
        View viewD = d();
        if (viewD == null || e(viewD) != 0) {
            return viewD != null;
        }
        b(false);
        throw null;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z10, int i10, int i11, int i12, int i13) {
        WindowInsets rootWindowInsets;
        float f10;
        int i14;
        this.f2629c = true;
        int i15 = i12 - i10;
        int childCount = getChildCount();
        for (int i16 = 0; i16 < childCount; i16++) {
            View childAt = getChildAt(i16);
            if (childAt.getVisibility() != 8) {
                b bVar = (b) childAt.getLayoutParams();
                if (f(childAt)) {
                    int i17 = ((ViewGroup.MarginLayoutParams) bVar).leftMargin;
                    childAt.layout(i17, ((ViewGroup.MarginLayoutParams) bVar).topMargin, childAt.getMeasuredWidth() + i17, childAt.getMeasuredHeight() + ((ViewGroup.MarginLayoutParams) bVar).topMargin);
                } else {
                    int measuredWidth = childAt.getMeasuredWidth();
                    int measuredHeight = childAt.getMeasuredHeight();
                    if (a(childAt)) {
                        float f11 = measuredWidth;
                        i14 = (-measuredWidth) + ((int) (bVar.f2642b * f11));
                        f10 = (measuredWidth + i14) / f11;
                    } else {
                        float f12 = measuredWidth;
                        int i18 = i15 - ((int) (bVar.f2642b * f12));
                        f10 = (i15 - i18) / f12;
                        i14 = i18;
                    }
                    boolean z11 = f10 != bVar.f2642b;
                    int i19 = bVar.f2641a & 112;
                    if (i19 == 16) {
                        int i20 = i13 - i11;
                        int i21 = (i20 - measuredHeight) / 2;
                        int i22 = ((ViewGroup.MarginLayoutParams) bVar).topMargin;
                        if (i21 < i22) {
                            i21 = i22;
                        } else {
                            int i23 = i21 + measuredHeight;
                            int i24 = i20 - ((ViewGroup.MarginLayoutParams) bVar).bottomMargin;
                            if (i23 > i24) {
                                i21 = i24 - measuredHeight;
                            }
                        }
                        childAt.layout(i14, i21, measuredWidth + i14, measuredHeight + i21);
                    } else if (i19 != 80) {
                        int i25 = ((ViewGroup.MarginLayoutParams) bVar).topMargin;
                        childAt.layout(i14, i25, measuredWidth + i14, measuredHeight + i25);
                    } else {
                        int i26 = i13 - i11;
                        childAt.layout(i14, (i26 - ((ViewGroup.MarginLayoutParams) bVar).bottomMargin) - childAt.getMeasuredHeight(), measuredWidth + i14, i26 - ((ViewGroup.MarginLayoutParams) bVar).bottomMargin);
                    }
                    if (z11) {
                        b bVar2 = (b) childAt.getLayoutParams();
                        if (f10 != bVar2.f2642b) {
                            bVar2.f2642b = f10;
                            throw null;
                        }
                    }
                    int i27 = bVar.f2642b > 0.0f ? 0 : 4;
                    if (childAt.getVisibility() != i27) {
                        childAt.setVisibility(i27);
                    }
                }
            }
        }
        if (f2626n && (rootWindowInsets = getRootWindowInsets()) != null) {
            x0.g(null, rootWindowInsets).f33986a.j();
            throw null;
        }
        this.f2629c = false;
        this.f2630d = false;
    }

    @Override // android.view.View
    @SuppressLint({"WrongConstant"})
    public final void onMeasure(int i10, int i11) {
        int mode = View.MeasureSpec.getMode(i10);
        int mode2 = View.MeasureSpec.getMode(i11);
        int size = View.MeasureSpec.getSize(i10);
        int size2 = View.MeasureSpec.getSize(i11);
        if (mode != 1073741824 || mode2 != 1073741824) {
            if (!isInEditMode()) {
                throw new IllegalArgumentException("DrawerLayout must be measured with MeasureSpec.EXACTLY.");
            }
            if (mode == 0) {
                size = 300;
            }
            if (mode2 == 0) {
                size2 = 300;
            }
        }
        setMeasuredDimension(size, size2);
        WeakHashMap<View, p0> weakHashMap = i0.f33904a;
        getLayoutDirection();
        int childCount = getChildCount();
        boolean z10 = false;
        boolean z11 = false;
        for (int i12 = 0; i12 < childCount; i12++) {
            View childAt = getChildAt(i12);
            if (childAt.getVisibility() != 8) {
                b bVar = (b) childAt.getLayoutParams();
                if (f(childAt)) {
                    childAt.measure(View.MeasureSpec.makeMeasureSpec((size - ((ViewGroup.MarginLayoutParams) bVar).leftMargin) - ((ViewGroup.MarginLayoutParams) bVar).rightMargin, 1073741824), View.MeasureSpec.makeMeasureSpec((size2 - ((ViewGroup.MarginLayoutParams) bVar).topMargin) - ((ViewGroup.MarginLayoutParams) bVar).bottomMargin, 1073741824));
                } else {
                    if (!h(childAt)) {
                        throw new IllegalStateException("Child " + childAt + " at index " + i12 + " does not have a valid layout_gravity - must be Gravity.LEFT, Gravity.RIGHT or Gravity.NO_GRAVITY");
                    }
                    if (f2625m) {
                        float fE = i0.d.e(childAt);
                        float f10 = this.f2627a;
                        if (fE != f10) {
                            i0.d.k(childAt, f10);
                        }
                    }
                    int i13 = ((b) childAt.getLayoutParams()).f2641a;
                    WeakHashMap<View, p0> weakHashMap2 = i0.f33904a;
                    int absoluteGravity = Gravity.getAbsoluteGravity(i13, getLayoutDirection());
                    int i14 = absoluteGravity & 7;
                    boolean z12 = i14 == 3;
                    if ((z12 && z10) || (!z12 && z11)) {
                        throw new IllegalStateException(a0.a.c(new StringBuilder("Child drawer has absolute gravity "), (absoluteGravity & 3) != 3 ? (absoluteGravity & 5) == 5 ? "RIGHT" : Integer.toHexString(i14) : "LEFT", " but this DrawerLayout already has a drawer view along that edge"));
                    }
                    if (z12) {
                        z10 = true;
                    } else {
                        z11 = true;
                    }
                    childAt.measure(ViewGroup.getChildMeasureSpec(i10, ((ViewGroup.MarginLayoutParams) bVar).leftMargin + ((ViewGroup.MarginLayoutParams) bVar).rightMargin, ((ViewGroup.MarginLayoutParams) bVar).width), ViewGroup.getChildMeasureSpec(i11, ((ViewGroup.MarginLayoutParams) bVar).topMargin + ((ViewGroup.MarginLayoutParams) bVar).bottomMargin, ((ViewGroup.MarginLayoutParams) bVar).height));
                }
            }
        }
    }

    @Override // android.view.View
    public final void onRestoreInstanceState(Parcelable parcelable) {
        View viewC;
        if (!(parcelable instanceof SavedState)) {
            super.onRestoreInstanceState(parcelable);
            return;
        }
        SavedState savedState = (SavedState) parcelable;
        super.onRestoreInstanceState(savedState.f2622a);
        int i10 = savedState.f2636c;
        if (i10 != 0 && (viewC = c(i10)) != null) {
            i(viewC);
        }
        int i11 = savedState.f2637d;
        if (i11 != 3) {
            j(i11, 3);
        }
        int i12 = savedState.f2638e;
        if (i12 != 3) {
            j(i12, 5);
        }
        int i13 = savedState.f2639f;
        if (i13 != 3) {
            j(i13, 8388611);
        }
        int i14 = savedState.f2640g;
        if (i14 != 3) {
            j(i14, 8388613);
        }
    }

    @Override // android.view.View
    public final void onRtlPropertiesChanged(int i10) {
        if (f2625m) {
            return;
        }
        WeakHashMap<View, p0> weakHashMap = i0.f33904a;
        getLayoutDirection();
        getLayoutDirection();
    }

    @Override // android.view.View
    public final Parcelable onSaveInstanceState() {
        SavedState savedState = new SavedState(super.onSaveInstanceState());
        savedState.f2636c = 0;
        int childCount = getChildCount();
        for (int i10 = 0; i10 < childCount; i10++) {
            b bVar = (b) getChildAt(i10).getLayoutParams();
            int i11 = bVar.f2643c;
            boolean z10 = i11 == 1;
            boolean z11 = i11 == 2;
            if (z10 || z11) {
                savedState.f2636c = bVar.f2641a;
                break;
            }
        }
        savedState.f2637d = this.f2631e;
        savedState.f2638e = this.f2632f;
        savedState.f2639f = this.f2633g;
        savedState.f2640g = this.f2634h;
        return savedState;
    }

    @Override // android.view.View
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        throw null;
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final void requestDisallowInterceptTouchEvent(boolean z10) {
        super.requestDisallowInterceptTouchEvent(z10);
        if (z10) {
            b(true);
            throw null;
        }
    }

    @Override // android.view.View, android.view.ViewParent
    public final void requestLayout() {
        if (this.f2629c) {
            return;
        }
        super.requestLayout();
    }

    public void setDrawerElevation(float f10) {
        this.f2627a = f10;
        for (int i10 = 0; i10 < getChildCount(); i10++) {
            View childAt = getChildAt(i10);
            if (h(childAt)) {
                float f11 = this.f2627a;
                WeakHashMap<View, p0> weakHashMap = i0.f33904a;
                i0.d.k(childAt, f11);
            }
        }
    }

    @Deprecated
    public void setDrawerListener(a aVar) {
        if (this.f2635i != null) {
            throw null;
        }
        if (aVar != null) {
            throw null;
        }
        this.f2635i = aVar;
    }

    public void setDrawerLockMode(int i10) {
        j(i10, 3);
        j(i10, 5);
    }

    public void setScrimColor(int i10) {
        invalidate();
    }

    public void setStatusBarBackground(int i10) {
        this.j = i10 != 0 ? getContext().getDrawable(i10) : null;
        invalidate();
    }

    public void setStatusBarBackground(Drawable drawable) {
        this.j = drawable;
        invalidate();
    }

    public void setStatusBarBackgroundColor(int i10) {
        this.j = new ColorDrawable(i10);
        invalidate();
    }
}
