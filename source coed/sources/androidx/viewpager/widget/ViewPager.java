package androidx.viewpager.widget;

import a0.g;
import android.R;
import android.content.Context;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.os.Parcel;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.util.Log;
import android.view.FocusFinder;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.SoundEffectConstants;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.accessibility.AccessibilityEvent;
import androidx.customview.view.AbsSavedState;
import java.lang.annotation.ElementType;
import java.lang.annotation.Inherited;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.annotation.Target;
import java.util.ArrayList;
import java.util.Comparator;
import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes.dex */
public class ViewPager extends ViewGroup {

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public static final int[] f4206y = {R.attr.layout_gravity};

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f4207a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public g2.a f4208b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f4209c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f4210d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Parcelable f4211e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f4212f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public Drawable f4213g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f4214h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f4215i;
    public boolean j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f4216k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f4217l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f4218m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f4219n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f4220o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public float f4221p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public float f4222q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public float f4223r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public float f4224s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public int f4225t;
    public VelocityTracker u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public boolean f4226v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public f f4227w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public int f4228x;

    public static class SavedState extends AbsSavedState {
        public static final Parcelable.Creator<SavedState> CREATOR = new a();

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f4229c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public Parcelable f4230d;

        public static class a implements Parcelable.ClassLoaderCreator<SavedState> {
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
            classLoader = classLoader == null ? getClass().getClassLoader() : classLoader;
            this.f4229c = parcel.readInt();
            this.f4230d = parcel.readParcelable(classLoader);
        }

        public final String toString() {
            StringBuilder sb2 = new StringBuilder("FragmentPager.SavedState{");
            sb2.append(Integer.toHexString(System.identityHashCode(this)));
            sb2.append(" position=");
            return g.c(sb2, this.f4229c, "}");
        }

        @Override // androidx.customview.view.AbsSavedState, android.os.Parcelable
        public final void writeToParcel(Parcel parcel, int i10) {
            super.writeToParcel(parcel, i10);
            parcel.writeInt(this.f4229c);
            parcel.writeParcelable(this.f4230d, i10);
        }
    }

    public static class a implements Comparator<c> {
        @Override // java.util.Comparator
        public final int compare(c cVar, c cVar2) {
            cVar.getClass();
            cVar2.getClass();
            return 0;
        }
    }

    @Inherited
    @Target({ElementType.TYPE})
    @Retention(RetentionPolicy.RUNTIME)
    public @interface b {
    }

    public static class c {
    }

    public static class d extends ViewGroup.LayoutParams {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public boolean f4231a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f4232b;

        public d() {
            super(-1, -1);
        }
    }

    public interface e {
        void a();
    }

    public interface f {
        void a(int i10);

        void b(int i10);
    }

    public static boolean b(View view, boolean z10, int i10, int i11, int i12) {
        int i13;
        if (!(view instanceof ViewGroup)) {
            return z10 ? false : false;
        }
        ViewGroup viewGroup = (ViewGroup) view;
        int scrollX = view.getScrollX();
        int scrollY = view.getScrollY();
        int childCount = viewGroup.getChildCount() - 1;
        while (true) {
            if (childCount < 0) {
                break;
            }
            View childAt = viewGroup.getChildAt(childCount);
            int i14 = i11 + scrollX;
            if (i14 < childAt.getLeft() || i14 >= childAt.getRight() || (i13 = i12 + scrollY) < childAt.getTop() || i13 >= childAt.getBottom() || !b(childAt, true, i10, i14 - childAt.getLeft(), i13 - childAt.getTop())) {
                childCount--;
            }
        }
        if (z10 || !view.canScrollHorizontally(-i10)) {
        }
        return true;
    }

    private int getClientWidth() {
        return (getMeasuredWidth() - getPaddingLeft()) - getPaddingRight();
    }

    private void setScrollingCacheEnabled(boolean z10) {
        if (this.j != z10) {
            this.j = z10;
        }
    }

    /* JADX WARN: Code duplicated, block: B:45:0x00cb  */
    public final boolean a(int i10) {
        boolean zRequestFocus;
        View viewFindFocus = findFocus();
        if (viewFindFocus == this) {
            viewFindFocus = null;
            break;
        }
        if (viewFindFocus != null) {
            ViewParent parent = viewFindFocus.getParent();
            while (true) {
                if (!(parent instanceof ViewGroup)) {
                    StringBuilder sb2 = new StringBuilder();
                    sb2.append(viewFindFocus.getClass().getSimpleName());
                    for (ViewParent parent2 = viewFindFocus.getParent(); parent2 instanceof ViewGroup; parent2 = parent2.getParent()) {
                        sb2.append(" => ");
                        sb2.append(parent2.getClass().getSimpleName());
                    }
                    Log.e("ViewPager", "arrowScroll tried to find focus based on non-child current focused view " + sb2.toString());
                    viewFindFocus = null;
                    break;
                }
                if (parent == this) {
                    break;
                }
                parent = parent.getParent();
            }
        }
        View viewFindNextFocus = FocusFinder.getInstance().findNextFocus(this, viewFindFocus, i10);
        boolean z10 = true;
        boolean zE = false;
        if (viewFindNextFocus != null && viewFindNextFocus != viewFindFocus) {
            if (i10 == 17) {
                int i11 = c(viewFindNextFocus).left;
                int i12 = c(viewFindFocus).left;
                if (viewFindFocus == null || i11 < i12) {
                    zRequestFocus = viewFindNextFocus.requestFocus();
                } else {
                    int i13 = this.f4209c;
                    if (i13 > 0) {
                        this.f4216k = false;
                        g(i13 - 1, false);
                    } else {
                        z10 = false;
                    }
                    zE = z10;
                }
            } else if (i10 == 66) {
                zRequestFocus = (viewFindFocus == null || c(viewFindNextFocus).left > c(viewFindFocus).left) ? viewFindNextFocus.requestFocus() : e();
            }
            zE = zRequestFocus;
        } else if (i10 == 17 || i10 == 1) {
            int i14 = this.f4209c;
            if (i14 > 0) {
                this.f4216k = false;
                g(i14 - 1, false);
            } else {
                z10 = false;
            }
            zE = z10;
        } else if (i10 == 66 || i10 == 2) {
            zE = e();
        }
        if (zE) {
            playSoundEffect(SoundEffectConstants.getContantForFocusDirection(i10));
        }
        return zE;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void addFocusables(ArrayList<View> arrayList, int i10, int i11) {
        int size = arrayList.size();
        int descendantFocusability = getDescendantFocusability();
        if (descendantFocusability != 393216) {
            for (int i12 = 0; i12 < getChildCount(); i12++) {
                if (getChildAt(i12).getVisibility() == 0) {
                    throw null;
                }
            }
        }
        if ((descendantFocusability != 262144 || size == arrayList.size()) && isFocusable()) {
            if ((i11 & 1) == 1 && isInTouchMode() && !isFocusableInTouchMode()) {
                return;
            }
            arrayList.add(this);
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void addTouchables(ArrayList<View> arrayList) {
        for (int i10 = 0; i10 < getChildCount(); i10++) {
            if (getChildAt(i10).getVisibility() == 0) {
                throw null;
            }
        }
    }

    @Override // android.view.ViewGroup
    public final void addView(View view, int i10, ViewGroup.LayoutParams layoutParams) {
        if (!checkLayoutParams(layoutParams)) {
            layoutParams = new d();
        }
        d dVar = (d) layoutParams;
        boolean z10 = dVar.f4231a | (view.getClass().getAnnotation(b.class) != null);
        dVar.f4231a = z10;
        if (!this.f4215i) {
            super.addView(view, i10, layoutParams);
        } else {
            if (z10) {
                throw new IllegalStateException("Cannot add pager decor view during layout");
            }
            addViewInLayout(view, i10, layoutParams);
        }
    }

    public final Rect c(View view) {
        Rect rect = new Rect();
        if (view == null) {
            rect.set(0, 0, 0, 0);
            return rect;
        }
        rect.left = view.getLeft();
        rect.right = view.getRight();
        rect.top = view.getTop();
        rect.bottom = view.getBottom();
        ViewParent parent = view.getParent();
        while ((parent instanceof ViewGroup) && parent != this) {
            ViewGroup viewGroup = (ViewGroup) parent;
            rect.left = viewGroup.getLeft() + rect.left;
            rect.right = viewGroup.getRight() + rect.right;
            rect.top = viewGroup.getTop() + rect.top;
            rect.bottom = viewGroup.getBottom() + rect.bottom;
            parent = viewGroup.getParent();
        }
        return rect;
    }

    @Override // android.view.View
    public final boolean canScrollHorizontally(int i10) {
        if (this.f4208b == null) {
            return false;
        }
        int clientWidth = getClientWidth();
        int scrollX = getScrollX();
        if (i10 < 0) {
            return scrollX > ((int) (((float) clientWidth) * 0.0f));
        }
        return i10 > 0 && scrollX < ((int) (((float) clientWidth) * 0.0f));
    }

    @Override // android.view.ViewGroup
    public final boolean checkLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return (layoutParams instanceof d) && super.checkLayoutParams(layoutParams);
    }

    @Override // android.view.View
    public final void computeScroll() {
        throw null;
    }

    public final void d(MotionEvent motionEvent) {
        int actionIndex = motionEvent.getActionIndex();
        if (motionEvent.getPointerId(actionIndex) == this.f4225t) {
            int i10 = actionIndex == 0 ? 1 : 0;
            this.f4221p = motionEvent.getX(i10);
            this.f4225t = motionEvent.getPointerId(i10);
            VelocityTracker velocityTracker = this.u;
            if (velocityTracker != null) {
                velocityTracker.clear();
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:29:0x0061  */
    @Override // android.view.ViewGroup, android.view.View
    public final boolean dispatchKeyEvent(KeyEvent keyEvent) {
        boolean zA;
        if (!super.dispatchKeyEvent(keyEvent)) {
            if (keyEvent.getAction() != 0) {
                zA = false;
            } else {
                int keyCode = keyEvent.getKeyCode();
                if (keyCode != 21) {
                    if (keyCode == 22) {
                        zA = keyEvent.hasModifiers(2) ? e() : a(66);
                    } else if (keyCode != 61) {
                        zA = false;
                    } else if (keyEvent.hasNoModifiers()) {
                        zA = a(2);
                    } else if (keyEvent.hasModifiers(1)) {
                        zA = a(1);
                    } else {
                        zA = false;
                    }
                } else if (keyEvent.hasModifiers(2)) {
                    int i10 = this.f4209c;
                    if (i10 > 0) {
                        this.f4216k = false;
                        g(i10 - 1, false);
                        zA = true;
                    } else {
                        zA = false;
                    }
                } else {
                    zA = a(17);
                }
            }
            if (!zA) {
                return false;
            }
        }
        return true;
    }

    @Override // android.view.View
    public final boolean dispatchPopulateAccessibilityEvent(AccessibilityEvent accessibilityEvent) {
        if (accessibilityEvent.getEventType() == 4096) {
            return super.dispatchPopulateAccessibilityEvent(accessibilityEvent);
        }
        int childCount = getChildCount();
        for (int i10 = 0; i10 < childCount; i10++) {
            if (getChildAt(i10).getVisibility() == 0) {
                throw null;
            }
        }
        return false;
    }

    @Override // android.view.View
    public final void draw(Canvas canvas) {
        g2.a aVar;
        super.draw(canvas);
        int overScrollMode = getOverScrollMode();
        if (overScrollMode != 0 && overScrollMode == 1 && (aVar = this.f4208b) != null && aVar.a() <= 1) {
            throw null;
        }
        throw null;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void drawableStateChanged() {
        super.drawableStateChanged();
        Drawable drawable = this.f4213g;
        if (drawable == null || !drawable.isStateful()) {
            return;
        }
        drawable.setState(getDrawableState());
    }

    public final boolean e() {
        g2.a aVar = this.f4208b;
        if (aVar == null || this.f4209c >= aVar.a() - 1) {
            return false;
        }
        int i10 = this.f4209c + 1;
        this.f4216k = false;
        g(i10, false);
        return true;
    }

    public final void f(int i10) {
        String hexString;
        if (this.f4209c != i10) {
            throw null;
        }
        if (this.f4208b == null || this.f4216k || getWindowToken() == null) {
            return;
        }
        this.f4208b.getClass();
        int i11 = this.f4217l;
        Math.max(0, this.f4209c - i11);
        int iA = this.f4208b.a();
        Math.min(iA - 1, this.f4209c + i11);
        if (iA == this.f4207a) {
            throw null;
        }
        try {
            hexString = getResources().getResourceName(getId());
        } catch (Resources.NotFoundException unused) {
            hexString = Integer.toHexString(getId());
        }
        throw new IllegalStateException("The application's PagerAdapter changed the adapter's contents without calling PagerAdapter#notifyDataSetChanged! Expected adapter item count: " + this.f4207a + ", found: " + iA + " Pager id: " + hexString + " Pager class: " + getClass() + " Problematic adapter: " + this.f4208b.getClass());
    }

    public final void g(int i10, boolean z10) {
        g2.a aVar = this.f4208b;
        if (aVar == null || aVar.a() <= 0) {
            setScrollingCacheEnabled(false);
            return;
        }
        if (!z10 && this.f4209c == i10) {
            throw null;
        }
        if (i10 < 0) {
            i10 = 0;
        } else if (i10 >= this.f4208b.a()) {
            i10 = this.f4208b.a() - 1;
        }
        int i11 = this.f4217l;
        int i12 = this.f4209c;
        if (i10 > i12 + i11 || i10 < i12 - i11) {
            throw null;
        }
        boolean z11 = i12 != i10;
        if (!this.f4226v) {
            f(i10);
            throw null;
        }
        this.f4209c = i10;
        if (!z11) {
            requestLayout();
            return;
        }
        f fVar = this.f4227w;
        if (fVar != null) {
            fVar.b(i10);
        }
        throw null;
    }

    @Override // android.view.ViewGroup
    public final ViewGroup.LayoutParams generateDefaultLayoutParams() {
        return new d();
    }

    @Override // android.view.ViewGroup
    public final ViewGroup.LayoutParams generateLayoutParams(AttributeSet attributeSet) {
        Context context = getContext();
        d dVar = new d(context, attributeSet);
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, f4206y);
        dVar.f4232b = typedArrayObtainStyledAttributes.getInteger(0, 48);
        typedArrayObtainStyledAttributes.recycle();
        return dVar;
    }

    @Override // android.view.ViewGroup
    public final ViewGroup.LayoutParams generateLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return new d();
    }

    public g2.a getAdapter() {
        return this.f4208b;
    }

    @Override // android.view.ViewGroup
    public final int getChildDrawingOrder(int i10, int i11) {
        throw null;
    }

    public int getCurrentItem() {
        return this.f4209c;
    }

    public int getOffscreenPageLimit() {
        return this.f4217l;
    }

    public int getPageMargin() {
        return this.f4212f;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        this.f4226v = true;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onDetachedFromWindow() {
        removeCallbacks(null);
        super.onDetachedFromWindow();
    }

    @Override // android.view.View
    public final void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        if (this.f4212f > 0 && this.f4213g != null) {
            throw null;
        }
    }

    @Override // android.view.ViewGroup
    public final boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        int action = motionEvent.getAction() & SnappyFramed.STREAM_IDENTIFIER_FLAG;
        if (action == 3 || action == 1) {
            this.f4225t = -1;
            this.f4218m = false;
            this.f4219n = false;
            VelocityTracker velocityTracker = this.u;
            if (velocityTracker == null) {
                throw null;
            }
            velocityTracker.recycle();
            this.u = null;
            throw null;
        }
        if (action != 0) {
            if (this.f4218m) {
                return true;
            }
            if (this.f4219n) {
                return false;
            }
        }
        if (action == 0) {
            float x2 = motionEvent.getX();
            this.f4223r = x2;
            this.f4221p = x2;
            float y8 = motionEvent.getY();
            this.f4224s = y8;
            this.f4222q = y8;
            this.f4225t = motionEvent.getPointerId(0);
            this.f4219n = false;
            throw null;
        }
        if (action == 2) {
            int i10 = this.f4225t;
            if (i10 != -1) {
                int iFindPointerIndex = motionEvent.findPointerIndex(i10);
                float x10 = motionEvent.getX(iFindPointerIndex);
                float f10 = x10 - this.f4221p;
                float fAbs = Math.abs(f10);
                float y9 = motionEvent.getY(iFindPointerIndex);
                float fAbs2 = Math.abs(y9 - this.f4224s);
                if (f10 != 0.0f) {
                    float f11 = this.f4221p;
                    if ((f11 >= this.f4220o || f10 <= 0.0f) && ((f11 <= getWidth() - this.f4220o || f10 >= 0.0f) && b(this, false, (int) f10, (int) x10, (int) y9))) {
                        this.f4221p = x10;
                        this.f4222q = y9;
                        this.f4219n = true;
                        return false;
                    }
                }
                float f12 = 0;
                if (fAbs > f12 && fAbs * 0.5f > fAbs2) {
                    this.f4218m = true;
                    ViewParent parent = getParent();
                    if (parent != null) {
                        parent.requestDisallowInterceptTouchEvent(true);
                    }
                    setScrollState(1);
                    float f13 = this.f4223r;
                    this.f4221p = f10 > 0.0f ? f13 + f12 : f13 - f12;
                    this.f4222q = y9;
                    setScrollingCacheEnabled(true);
                } else if (fAbs2 > f12) {
                    this.f4219n = true;
                }
                if (this.f4218m) {
                    this.f4221p = x10;
                    getScrollX();
                    getClientWidth();
                    throw null;
                }
            }
        } else if (action == 6) {
            d(motionEvent);
        }
        if (this.u == null) {
            this.u = VelocityTracker.obtain();
        }
        this.u.addMovement(motionEvent);
        return this.f4218m;
    }

    /* JADX WARN: Code duplicated, block: B:22:0x0072  */
    /* JADX WARN: Code duplicated, block: B:24:0x0076  */
    /* JADX WARN: Code duplicated, block: B:26:0x007a  */
    /* JADX WARN: Code duplicated, block: B:27:0x007c  */
    /* JADX WARN: Code duplicated, block: B:29:0x008e  */
    /* JADX WARN: Code duplicated, block: B:30:0x0094  */
    @Override // android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z10, int i10, int i11, int i12, int i13) {
        int iMax;
        int measuredWidth;
        int iMax2;
        int measuredHeight;
        int childCount = getChildCount();
        int i14 = i12 - i10;
        int i15 = i13 - i11;
        int paddingLeft = getPaddingLeft();
        int paddingTop = getPaddingTop();
        int paddingRight = getPaddingRight();
        int paddingBottom = getPaddingBottom();
        int scrollX = getScrollX();
        for (int i16 = 0; i16 < childCount; i16++) {
            View childAt = getChildAt(i16);
            if (childAt.getVisibility() != 8) {
                d dVar = (d) childAt.getLayoutParams();
                if (dVar.f4231a) {
                    int i17 = dVar.f4232b;
                    int i18 = i17 & 7;
                    int i19 = i17 & 112;
                    if (i18 != 1) {
                        if (i18 == 3) {
                            measuredWidth = childAt.getMeasuredWidth() + paddingLeft;
                        } else if (i18 != 5) {
                            measuredWidth = paddingLeft;
                        } else {
                            iMax = (i14 - paddingRight) - childAt.getMeasuredWidth();
                            paddingRight += childAt.getMeasuredWidth();
                        }
                        if (i19 != 16) {
                            if (i19 != 48) {
                                measuredHeight = childAt.getMeasuredHeight() + paddingTop;
                            } else if (i19 != 80) {
                                measuredHeight = paddingTop;
                            } else {
                                iMax2 = (i15 - paddingBottom) - childAt.getMeasuredHeight();
                                paddingBottom += childAt.getMeasuredHeight();
                            }
                            int i20 = paddingLeft + scrollX;
                            childAt.layout(i20, paddingTop, childAt.getMeasuredWidth() + i20, childAt.getMeasuredHeight() + paddingTop);
                            paddingTop = measuredHeight;
                            paddingLeft = measuredWidth;
                        } else {
                            iMax2 = Math.max((i15 - childAt.getMeasuredHeight()) / 2, paddingTop);
                        }
                        int i21 = iMax2;
                        measuredHeight = paddingTop;
                        paddingTop = i21;
                        int i22 = paddingLeft + scrollX;
                        childAt.layout(i22, paddingTop, childAt.getMeasuredWidth() + i22, childAt.getMeasuredHeight() + paddingTop);
                        paddingTop = measuredHeight;
                        paddingLeft = measuredWidth;
                    } else {
                        iMax = Math.max((i14 - childAt.getMeasuredWidth()) / 2, paddingLeft);
                    }
                    int i23 = iMax;
                    measuredWidth = paddingLeft;
                    paddingLeft = i23;
                    if (i19 != 16) {
                        if (i19 != 48) {
                            measuredHeight = childAt.getMeasuredHeight() + paddingTop;
                        } else if (i19 != 80) {
                            measuredHeight = paddingTop;
                        } else {
                            iMax2 = (i15 - paddingBottom) - childAt.getMeasuredHeight();
                            paddingBottom += childAt.getMeasuredHeight();
                        }
                        int i24 = paddingLeft + scrollX;
                        childAt.layout(i24, paddingTop, childAt.getMeasuredWidth() + i24, childAt.getMeasuredHeight() + paddingTop);
                        paddingTop = measuredHeight;
                        paddingLeft = measuredWidth;
                    } else {
                        iMax2 = Math.max((i15 - childAt.getMeasuredHeight()) / 2, paddingTop);
                    }
                    int i25 = iMax2;
                    measuredHeight = paddingTop;
                    paddingTop = i25;
                    int i26 = paddingLeft + scrollX;
                    childAt.layout(i26, paddingTop, childAt.getMeasuredWidth() + i26, childAt.getMeasuredHeight() + paddingTop);
                    paddingTop = measuredHeight;
                    paddingLeft = measuredWidth;
                }
            }
        }
        for (int i27 = 0; i27 < childCount; i27++) {
            View childAt2 = getChildAt(i27);
            if (childAt2.getVisibility() != 8 && !((d) childAt2.getLayoutParams()).f4231a) {
                throw null;
            }
        }
        if (this.f4226v) {
            throw null;
        }
        this.f4226v = false;
    }

    /* JADX WARN: Code duplicated, block: B:32:0x007f A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:34:0x0084  */
    /* JADX WARN: Code duplicated, block: B:35:0x0086  */
    /* JADX WARN: Code duplicated, block: B:38:0x008b A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:40:0x008e  */
    /* JADX WARN: Code duplicated, block: B:41:0x0090  */
    /* JADX WARN: Code duplicated, block: B:44:0x009f  */
    /* JADX WARN: Code duplicated, block: B:45:0x00a5 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:46:0x00a7  */
    /* JADX WARN: Code duplicated, block: B:65:0x00ac A[SYNTHETIC] */
    @Override // android.view.View
    public final void onMeasure(int i10, int i11) {
        d dVar;
        d dVar2;
        int i12;
        int i13;
        int i14;
        setMeasuredDimension(View.getDefaultSize(0, i10), View.getDefaultSize(0, i11));
        int measuredWidth = getMeasuredWidth();
        this.f4220o = Math.min(measuredWidth / 10, 0);
        int paddingLeft = (measuredWidth - getPaddingLeft()) - getPaddingRight();
        int measuredHeight = (getMeasuredHeight() - getPaddingTop()) - getPaddingBottom();
        int childCount = getChildCount();
        int i15 = 0;
        while (true) {
            boolean z10 = true;
            int i16 = 1073741824;
            if (i15 >= childCount) {
                break;
            }
            View childAt = getChildAt(i15);
            if (childAt.getVisibility() != 8 && (dVar2 = (d) childAt.getLayoutParams()) != null && dVar2.f4231a) {
                int i17 = dVar2.f4232b;
                int i18 = i17 & 7;
                int i19 = i17 & 112;
                boolean z11 = i19 == 48 || i19 == 80;
                if (i18 != 3 && i18 != 5) {
                    z10 = false;
                }
                int i20 = Integer.MIN_VALUE;
                if (z11) {
                    i20 = 1073741824;
                } else {
                    i12 = z10 ? 1073741824 : Integer.MIN_VALUE;
                    i13 = ((ViewGroup.LayoutParams) dVar2).width;
                    if (i13 != -2) {
                        if (i13 == -1) {
                            i13 = paddingLeft;
                        }
                        i20 = 1073741824;
                    } else {
                        i13 = paddingLeft;
                    }
                    i14 = ((ViewGroup.LayoutParams) dVar2).height;
                    if (i14 != -2) {
                        i14 = measuredHeight;
                        i16 = i12;
                    } else if (i14 == -1) {
                        i14 = measuredHeight;
                    }
                    childAt.measure(View.MeasureSpec.makeMeasureSpec(i13, i20), View.MeasureSpec.makeMeasureSpec(i14, i16));
                    if (z11) {
                        measuredHeight -= childAt.getMeasuredHeight();
                    } else if (z10) {
                        paddingLeft -= childAt.getMeasuredWidth();
                    }
                }
                i13 = ((ViewGroup.LayoutParams) dVar2).width;
                if (i13 != -2) {
                    if (i13 == -1) {
                        i13 = paddingLeft;
                    }
                    i20 = 1073741824;
                } else {
                    i13 = paddingLeft;
                }
                i14 = ((ViewGroup.LayoutParams) dVar2).height;
                if (i14 != -2) {
                    i14 = measuredHeight;
                    i16 = i12;
                } else if (i14 == -1) {
                    i14 = measuredHeight;
                }
                childAt.measure(View.MeasureSpec.makeMeasureSpec(i13, i20), View.MeasureSpec.makeMeasureSpec(i14, i16));
                if (z11) {
                    measuredHeight -= childAt.getMeasuredHeight();
                } else if (z10) {
                    paddingLeft -= childAt.getMeasuredWidth();
                }
            }
            i15++;
        }
        View.MeasureSpec.makeMeasureSpec(paddingLeft, 1073741824);
        this.f4214h = View.MeasureSpec.makeMeasureSpec(measuredHeight, 1073741824);
        this.f4215i = true;
        f(this.f4209c);
        this.f4215i = false;
        int childCount2 = getChildCount();
        for (int i21 = 0; i21 < childCount2; i21++) {
            View childAt2 = getChildAt(i21);
            if (childAt2.getVisibility() != 8 && ((dVar = (d) childAt2.getLayoutParams()) == null || !dVar.f4231a)) {
                dVar.getClass();
                childAt2.measure(View.MeasureSpec.makeMeasureSpec((int) (paddingLeft * 0.0f), 1073741824), this.f4214h);
            }
        }
    }

    @Override // android.view.ViewGroup
    public final boolean onRequestFocusInDescendants(int i10, Rect rect) {
        int i11;
        int i12;
        int i13;
        int childCount = getChildCount();
        if ((i10 & 2) != 0) {
            i12 = 1;
            i13 = childCount;
            i11 = 0;
        } else {
            i11 = childCount - 1;
            i12 = -1;
            i13 = -1;
        }
        while (i11 != i13) {
            if (getChildAt(i11).getVisibility() == 0) {
                throw null;
            }
            i11 += i12;
        }
        return false;
    }

    @Override // android.view.View
    public final void onRestoreInstanceState(Parcelable parcelable) {
        if (!(parcelable instanceof SavedState)) {
            super.onRestoreInstanceState(parcelable);
            return;
        }
        SavedState savedState = (SavedState) parcelable;
        super.onRestoreInstanceState(savedState.f2622a);
        if (this.f4208b != null) {
            g(savedState.f4229c, true);
        } else {
            this.f4210d = savedState.f4229c;
            this.f4211e = savedState.f4230d;
        }
    }

    @Override // android.view.View
    public final Parcelable onSaveInstanceState() {
        SavedState savedState = new SavedState(super.onSaveInstanceState());
        savedState.f4229c = this.f4209c;
        g2.a aVar = this.f4208b;
        if (aVar != null) {
            aVar.getClass();
            savedState.f4230d = null;
        }
        return savedState;
    }

    @Override // android.view.View
    public final void onSizeChanged(int i10, int i11, int i12, int i13) {
        super.onSizeChanged(i10, i11, i12, i13);
        if (i10 != i12) {
            if (i12 <= 0) {
                throw null;
            }
            throw null;
        }
    }

    @Override // android.view.View
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        g2.a aVar;
        if ((motionEvent.getAction() == 0 && motionEvent.getEdgeFlags() != 0) || (aVar = this.f4208b) == null || aVar.a() == 0) {
            return false;
        }
        if (this.u == null) {
            this.u = VelocityTracker.obtain();
        }
        this.u.addMovement(motionEvent);
        int action = motionEvent.getAction() & SnappyFramed.STREAM_IDENTIFIER_FLAG;
        if (action == 0) {
            throw null;
        }
        if (action != 1) {
            if (action == 2) {
                if (!this.f4218m) {
                    int iFindPointerIndex = motionEvent.findPointerIndex(this.f4225t);
                    if (iFindPointerIndex == -1) {
                        this.f4225t = -1;
                        this.f4218m = false;
                        this.f4219n = false;
                        VelocityTracker velocityTracker = this.u;
                        if (velocityTracker == null) {
                            throw null;
                        }
                        velocityTracker.recycle();
                        this.u = null;
                        throw null;
                    }
                    float x2 = motionEvent.getX(iFindPointerIndex);
                    float fAbs = Math.abs(x2 - this.f4221p);
                    float y8 = motionEvent.getY(iFindPointerIndex);
                    float fAbs2 = Math.abs(y8 - this.f4222q);
                    float f10 = 0;
                    if (fAbs > f10 && fAbs > fAbs2) {
                        this.f4218m = true;
                        ViewParent parent = getParent();
                        if (parent != null) {
                            parent.requestDisallowInterceptTouchEvent(true);
                        }
                        float f11 = this.f4223r;
                        this.f4221p = x2 - f11 > 0.0f ? f11 + f10 : f11 - f10;
                        this.f4222q = y8;
                        setScrollState(1);
                        setScrollingCacheEnabled(true);
                        ViewParent parent2 = getParent();
                        if (parent2 != null) {
                            parent2.requestDisallowInterceptTouchEvent(true);
                        }
                    }
                }
                if (this.f4218m) {
                    this.f4221p = motionEvent.getX(motionEvent.findPointerIndex(this.f4225t));
                    getScrollX();
                    getClientWidth();
                    throw null;
                }
            } else if (action != 3) {
                if (action == 5) {
                    int actionIndex = motionEvent.getActionIndex();
                    this.f4221p = motionEvent.getX(actionIndex);
                    this.f4225t = motionEvent.getPointerId(actionIndex);
                    return true;
                }
                if (action == 6) {
                    d(motionEvent);
                    this.f4221p = motionEvent.getX(motionEvent.findPointerIndex(this.f4225t));
                    return true;
                }
            } else if (this.f4218m) {
                throw null;
            }
        } else if (this.f4218m) {
            VelocityTracker velocityTracker2 = this.u;
            velocityTracker2.computeCurrentVelocity(1000, 0);
            velocityTracker2.getXVelocity(this.f4225t);
            this.f4216k = true;
            getClientWidth();
            getScrollX();
            if (getClientWidth() <= 0) {
                throw null;
            }
            getScrollX();
            throw null;
        }
        return true;
    }

    @Override // android.view.ViewGroup, android.view.ViewManager
    public final void removeView(View view) {
        if (this.f4215i) {
            removeViewInLayout(view);
        } else {
            super.removeView(view);
        }
    }

    public void setAdapter(g2.a aVar) {
        g2.a aVar2 = this.f4208b;
        if (aVar2 != null) {
            aVar2.b();
            this.f4208b.getClass();
            throw null;
        }
        this.f4208b = aVar;
        this.f4207a = 0;
        if (aVar != null) {
            synchronized (aVar) {
            }
            this.f4216k = false;
            boolean z10 = this.f4226v;
            this.f4226v = true;
            this.f4207a = this.f4208b.a();
            if (this.f4210d >= 0) {
                this.f4208b.getClass();
                g(this.f4210d, true);
                this.f4210d = -1;
                this.f4211e = null;
            } else if (z10) {
                requestLayout();
            } else {
                f(this.f4209c);
            }
        }
        throw null;
    }

    public void setCurrentItem(int i10) {
        this.f4216k = false;
        g(i10, false);
    }

    public void setOffscreenPageLimit(int i10) {
        if (i10 < 1) {
            Log.w("ViewPager", "Requested offscreen page limit " + i10 + " too small; defaulting to 1");
            i10 = 1;
        }
        if (i10 != this.f4217l) {
            this.f4217l = i10;
            f(this.f4209c);
        }
    }

    @Deprecated
    public void setOnPageChangeListener(f fVar) {
        this.f4227w = fVar;
    }

    public void setPageMargin(int i10) {
        this.f4212f = i10;
        if (getWidth() <= 0) {
            throw null;
        }
        throw null;
    }

    public void setPageMarginDrawable(int i10) {
        setPageMarginDrawable(getContext().getDrawable(i10));
    }

    public void setPageMarginDrawable(Drawable drawable) {
        this.f4213g = drawable;
        if (drawable != null) {
            refreshDrawableState();
        }
        setWillNotDraw(drawable == null);
        invalidate();
    }

    public void setScrollState(int i10) {
        if (this.f4228x == i10) {
            return;
        }
        this.f4228x = i10;
        f fVar = this.f4227w;
        if (fVar != null) {
            fVar.a(i10);
        }
        throw null;
    }

    @Override // android.view.View
    public final boolean verifyDrawable(Drawable drawable) {
        return super.verifyDrawable(drawable) || drawable == this.f4213g;
    }
}
