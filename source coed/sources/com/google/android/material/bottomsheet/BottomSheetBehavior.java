package com.google.android.material.bottomsheet;

import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.os.Build;
import android.os.Parcel;
import android.os.Parcelable;
import android.os.SystemClock;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.Log;
import android.util.SparseIntArray;
import android.util.TypedValue;
import android.view.MotionEvent;
import android.view.RoundedCorner;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.WindowInsets;
import android.view.accessibility.AccessibilityNodeInfo;
import android.view.animation.PathInterpolator;
import androidx.appcompat.view.menu.r;
import androidx.appcompat.widget.i;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import androidx.customview.view.AbsSavedState;
import com.ctc.wstx.cfg.InputConfigFlags;
import d9.l;
import d9.m;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.WeakHashMap;
import l9.h;
import l9.k;
import studio.scillarium.ottnavigator.R;
import t0.i0;
import t0.p0;

/* JADX INFO: loaded from: classes.dex */
public class BottomSheetBehavior<V extends View> extends CoordinatorLayout.c<V> {
    public final BottomSheetBehavior<V>.d A;
    public final ValueAnimator B;
    public final int C;
    public int D;
    public int E;
    public final float F;
    public int G;
    public final float H;
    public boolean I;
    public boolean J;
    public final boolean K;
    public final boolean L;
    public boolean M;
    public int N;
    public z0.c O;
    public boolean P;
    public int Q;
    public boolean R;
    public final float S;
    public int T;
    public int U;
    public int V;
    public WeakReference<V> W;
    public WeakReference<View> X;
    public WeakReference<View> Y;
    public WeakReference<View> Z;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f11429a;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public final ArrayList<c> f11430a0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f11431b;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public VelocityTracker f11432b0;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final float f11433c;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public int f11434c0;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f11435d;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public int f11436d0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f11437e;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public boolean f11438e0;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f11439f;

    /* JADX INFO: renamed from: f0, reason: collision with root package name */
    public HashMap f11440f0;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f11441g;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public final SparseIntArray f11442g0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f11443h;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public final b f11444h0;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final h f11445i;
    public final ColorStateList j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final int f11446k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final int f11447l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f11448m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final boolean f11449n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final boolean f11450o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final boolean f11451p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final boolean f11452q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final boolean f11453r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final boolean f11454s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final boolean f11455t;
    public final boolean u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f11456v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public int f11457w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final boolean f11458x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final k f11459y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public boolean f11460z;

    public static class SavedState extends AbsSavedState {
        public static final Parcelable.Creator<SavedState> CREATOR = new a();

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f11461c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final int f11462d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final boolean f11463e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final boolean f11464f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final boolean f11465g;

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
            this.f11461c = parcel.readInt();
            this.f11462d = parcel.readInt();
            this.f11463e = parcel.readInt() == 1;
            this.f11464f = parcel.readInt() == 1;
            this.f11465g = parcel.readInt() == 1;
        }

        public SavedState(BottomSheetBehavior bottomSheetBehavior) {
            super(android.view.AbsSavedState.EMPTY_STATE);
            this.f11461c = bottomSheetBehavior.N;
            this.f11462d = bottomSheetBehavior.f11437e;
            this.f11463e = bottomSheetBehavior.f11431b;
            this.f11464f = bottomSheetBehavior.I;
            this.f11465g = bottomSheetBehavior.J;
        }

        @Override // androidx.customview.view.AbsSavedState, android.os.Parcelable
        public final void writeToParcel(Parcel parcel, int i10) {
            super.writeToParcel(parcel, i10);
            parcel.writeInt(this.f11461c);
            parcel.writeInt(this.f11462d);
            parcel.writeInt(this.f11463e ? 1 : 0);
            parcel.writeInt(this.f11464f ? 1 : 0);
            parcel.writeInt(this.f11465g ? 1 : 0);
        }
    }

    public class a implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ View f11466a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ int f11467b;

        public a(View view, int i10) {
            this.f11466a = view;
            this.f11467b = i10;
        }

        @Override // java.lang.Runnable
        public final void run() {
            BottomSheetBehavior.this.H(this.f11466a, this.f11467b, false);
        }
    }

    public class b extends z0.c.AbstractC0401c {
        public b() {
        }

        @Override // z0.c.AbstractC0401c
        public final int a(int i10, View view) {
            return view.getLeft();
        }

        @Override // z0.c.AbstractC0401c
        public final int b(int i10, View view) {
            return i.h(i10, BottomSheetBehavior.this.z(), d());
        }

        @Override // z0.c.AbstractC0401c
        public final int d() {
            BottomSheetBehavior bottomSheetBehavior = BottomSheetBehavior.this;
            return bottomSheetBehavior.I ? bottomSheetBehavior.V : bottomSheetBehavior.G;
        }

        @Override // z0.c.AbstractC0401c
        public final void f(int i10) {
            if (i10 == 1) {
                BottomSheetBehavior bottomSheetBehavior = BottomSheetBehavior.this;
                if (bottomSheetBehavior.K) {
                    bottomSheetBehavior.F(1);
                }
            }
        }

        @Override // z0.c.AbstractC0401c
        public final void g(View view, int i10, int i11) {
            BottomSheetBehavior.this.w(i11);
        }

        /* JADX WARN: Code duplicated, block: B:20:0x004c  */
        /* JADX WARN: Code duplicated, block: B:34:0x0085  */
        /* JADX WARN: Code duplicated, block: B:6:0x000d  */
        @Override // z0.c.AbstractC0401c
        public final void h(View view, float f10, float f11) {
            int i10 = 6;
            BottomSheetBehavior bottomSheetBehavior = BottomSheetBehavior.this;
            if (f11 < 0.0f) {
                if (bottomSheetBehavior.f11431b) {
                    i10 = 3;
                } else {
                    int top = view.getTop();
                    SystemClock.uptimeMillis();
                    bottomSheetBehavior.getClass();
                    if (top <= bottomSheetBehavior.E) {
                        i10 = 3;
                    }
                }
            } else if (bottomSheetBehavior.I && bottomSheetBehavior.G(view, f11)) {
                if (Math.abs(f10) >= Math.abs(f11) || f11 <= bottomSheetBehavior.f11435d) {
                    if (view.getTop() > (bottomSheetBehavior.z() + bottomSheetBehavior.V) / 2) {
                        i10 = 5;
                    } else if (bottomSheetBehavior.f11431b || Math.abs(view.getTop() - bottomSheetBehavior.z()) < Math.abs(view.getTop() - bottomSheetBehavior.E)) {
                        i10 = 3;
                    }
                } else {
                    i10 = 5;
                }
            } else if (f11 == 0.0f || Math.abs(f10) > Math.abs(f11)) {
                int top2 = view.getTop();
                if (!bottomSheetBehavior.f11431b) {
                    int i11 = bottomSheetBehavior.E;
                    if (top2 < i11) {
                        if (top2 < Math.abs(top2 - bottomSheetBehavior.G)) {
                            i10 = 3;
                        } else {
                            bottomSheetBehavior.getClass();
                        }
                    } else if (Math.abs(top2 - i11) < Math.abs(top2 - bottomSheetBehavior.G)) {
                        bottomSheetBehavior.getClass();
                    } else {
                        i10 = 4;
                    }
                } else if (Math.abs(top2 - bottomSheetBehavior.D) < Math.abs(top2 - bottomSheetBehavior.G)) {
                    i10 = 3;
                } else {
                    i10 = 4;
                }
            } else if (bottomSheetBehavior.f11431b) {
                i10 = 4;
            } else {
                int top3 = view.getTop();
                if (Math.abs(top3 - bottomSheetBehavior.E) < Math.abs(top3 - bottomSheetBehavior.G)) {
                    bottomSheetBehavior.getClass();
                } else {
                    i10 = 4;
                }
            }
            bottomSheetBehavior.getClass();
            bottomSheetBehavior.H(view, i10, true);
        }

        @Override // z0.c.AbstractC0401c
        public final boolean i(int i10, View view) {
            BottomSheetBehavior bottomSheetBehavior = BottomSheetBehavior.this;
            int i11 = bottomSheetBehavior.N;
            if (i11 == 1 || bottomSheetBehavior.f11438e0) {
                return false;
            }
            if (i11 == 3 && bottomSheetBehavior.f11434c0 == i10) {
                WeakReference<View> weakReference = bottomSheetBehavior.Z;
                View view2 = weakReference != null ? weakReference.get() : null;
                if (view2 != null && view2.canScrollVertically(-1)) {
                    return false;
                }
            }
            SystemClock.uptimeMillis();
            WeakReference<V> weakReference2 = bottomSheetBehavior.W;
            return weakReference2 != null && weakReference2.get() == view;
        }
    }

    public static abstract class c {
        public abstract void a();

        public abstract void b();
    }

    public class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f11470a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public boolean f11471b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final a f11472c = new a();

        public class a implements Runnable {
            public a() {
            }

            @Override // java.lang.Runnable
            public final void run() {
                d dVar = d.this;
                dVar.f11471b = false;
                BottomSheetBehavior bottomSheetBehavior = BottomSheetBehavior.this;
                z0.c cVar = bottomSheetBehavior.O;
                if (cVar != null && cVar.g()) {
                    dVar.a(dVar.f11470a);
                } else if (bottomSheetBehavior.N == 2) {
                    bottomSheetBehavior.F(dVar.f11470a);
                }
            }
        }

        public d() {
        }

        public final void a(int i10) {
            BottomSheetBehavior bottomSheetBehavior = BottomSheetBehavior.this;
            WeakReference<V> weakReference = bottomSheetBehavior.W;
            if (weakReference == null || weakReference.get() == null) {
                return;
            }
            this.f11470a = i10;
            if (this.f11471b) {
                return;
            }
            bottomSheetBehavior.W.get().postOnAnimation(this.f11472c);
            this.f11471b = true;
        }
    }

    public BottomSheetBehavior() {
        this.f11429a = 0;
        this.f11431b = true;
        this.f11446k = -1;
        this.f11447l = -1;
        this.A = new d();
        this.F = 0.5f;
        this.H = -1.0f;
        this.K = true;
        this.L = true;
        this.N = 4;
        this.S = 0.1f;
        this.f11430a0 = new ArrayList<>();
        this.f11436d0 = -1;
        this.f11442g0 = new SparseIntArray();
        this.f11444h0 = new b();
    }

    public BottomSheetBehavior(Context context, AttributeSet attributeSet) {
        int i10;
        super(context, attributeSet);
        this.f11429a = 0;
        this.f11431b = true;
        this.f11446k = -1;
        this.f11447l = -1;
        this.A = new d();
        this.F = 0.5f;
        this.H = -1.0f;
        this.K = true;
        this.L = true;
        this.N = 4;
        this.S = 0.1f;
        this.f11430a0 = new ArrayList<>();
        this.f11436d0 = -1;
        this.f11442g0 = new SparseIntArray();
        this.f11444h0 = new b();
        this.f11443h = context.getResources().getDimensionPixelSize(R.dimen.mtrl_min_touch_target_size);
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, n8.a.f28927c);
        if (typedArrayObtainStyledAttributes.hasValue(3)) {
            this.j = i9.c.a(context, typedArrayObtainStyledAttributes, 3);
        }
        if (typedArrayObtainStyledAttributes.hasValue(22)) {
            this.f11459y = k.c(context, attributeSet, R.attr.bottomSheetStyle, R.style.Widget_Design_BottomSheet_Modal).a();
        }
        k kVar = this.f11459y;
        if (kVar != null) {
            h hVar = new h(kVar);
            this.f11445i = hVar;
            hVar.l(context);
            ColorStateList colorStateList = this.j;
            if (colorStateList != null) {
                this.f11445i.o(colorStateList);
            } else {
                TypedValue typedValue = new TypedValue();
                context.getTheme().resolveAttribute(android.R.attr.colorBackground, typedValue, true);
                this.f11445i.setTint(typedValue.data);
            }
        }
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(t(), 1.0f);
        this.B = valueAnimatorOfFloat;
        valueAnimatorOfFloat.setDuration(500L);
        this.B.addUpdateListener(new s8.a(this));
        this.H = typedArrayObtainStyledAttributes.getDimension(2, -1.0f);
        if (typedArrayObtainStyledAttributes.hasValue(0)) {
            this.f11446k = typedArrayObtainStyledAttributes.getDimensionPixelSize(0, -1);
        }
        if (typedArrayObtainStyledAttributes.hasValue(1)) {
            this.f11447l = typedArrayObtainStyledAttributes.getDimensionPixelSize(1, -1);
        }
        TypedValue typedValuePeekValue = typedArrayObtainStyledAttributes.peekValue(10);
        if (typedValuePeekValue == null || (i10 = typedValuePeekValue.data) != -1) {
            D(typedArrayObtainStyledAttributes.getDimensionPixelSize(10, -1));
        } else {
            D(i10);
        }
        boolean z10 = typedArrayObtainStyledAttributes.getBoolean(9, false);
        if (this.I != z10) {
            this.I = z10;
            if (!z10 && this.N == 5) {
                E(4);
            }
            I();
        }
        this.f11449n = typedArrayObtainStyledAttributes.getBoolean(14, false);
        boolean z11 = typedArrayObtainStyledAttributes.getBoolean(7, true);
        if (this.f11431b != z11) {
            this.f11431b = z11;
            if (this.W != null) {
                s();
            }
            F((this.f11431b && this.N == 6) ? 3 : this.N);
            K(this.N, true);
            I();
        }
        this.J = typedArrayObtainStyledAttributes.getBoolean(13, false);
        this.K = typedArrayObtainStyledAttributes.getBoolean(4, true);
        this.L = typedArrayObtainStyledAttributes.getBoolean(5, true);
        this.f11429a = typedArrayObtainStyledAttributes.getInt(11, 0);
        float f10 = typedArrayObtainStyledAttributes.getFloat(8, 0.5f);
        if (f10 <= 0.0f || f10 >= 1.0f) {
            throw new IllegalArgumentException("ratio must be a float value between 0 and 1");
        }
        this.F = f10;
        if (this.W != null) {
            this.E = (int) ((1.0f - f10) * this.V);
        }
        TypedValue typedValuePeekValue2 = typedArrayObtainStyledAttributes.peekValue(6);
        if (typedValuePeekValue2 == null || typedValuePeekValue2.type != 16) {
            int dimensionPixelOffset = typedArrayObtainStyledAttributes.getDimensionPixelOffset(6, 0);
            if (dimensionPixelOffset < 0) {
                throw new IllegalArgumentException("offset must be greater than or equal to 0");
            }
            this.C = dimensionPixelOffset;
            K(this.N, true);
        } else {
            int i11 = typedValuePeekValue2.data;
            if (i11 < 0) {
                throw new IllegalArgumentException("offset must be greater than or equal to 0");
            }
            this.C = i11;
            K(this.N, true);
        }
        this.f11435d = typedArrayObtainStyledAttributes.getInt(12, 500);
        this.f11450o = typedArrayObtainStyledAttributes.getBoolean(18, false);
        this.f11451p = typedArrayObtainStyledAttributes.getBoolean(19, false);
        this.f11452q = typedArrayObtainStyledAttributes.getBoolean(20, false);
        this.f11453r = typedArrayObtainStyledAttributes.getBoolean(21, true);
        this.f11454s = typedArrayObtainStyledAttributes.getBoolean(15, false);
        this.f11455t = typedArrayObtainStyledAttributes.getBoolean(16, false);
        this.u = typedArrayObtainStyledAttributes.getBoolean(17, false);
        this.f11458x = typedArrayObtainStyledAttributes.getBoolean(24, true);
        typedArrayObtainStyledAttributes.recycle();
        this.f11433c = ViewConfiguration.get(context).getScaledMaximumFlingVelocity();
    }

    public static View x(View view) {
        if (view.getVisibility() != 0) {
            return null;
        }
        if (view.isNestedScrollingEnabled()) {
            return view;
        }
        if (!(view instanceof ViewGroup)) {
            return null;
        }
        ViewGroup viewGroup = (ViewGroup) view;
        int childCount = viewGroup.getChildCount();
        for (int i10 = 0; i10 < childCount; i10++) {
            View viewX = x(viewGroup.getChildAt(i10));
            if (viewX != null) {
                return viewX;
            }
        }
        return null;
    }

    public static int y(int i10, int i11, int i12, int i13) {
        int childMeasureSpec = ViewGroup.getChildMeasureSpec(i10, i11, i13);
        if (i12 == -1) {
            return childMeasureSpec;
        }
        int mode = View.MeasureSpec.getMode(childMeasureSpec);
        int size = View.MeasureSpec.getSize(childMeasureSpec);
        if (mode == 1073741824) {
            return View.MeasureSpec.makeMeasureSpec(Math.min(size, i12), 1073741824);
        }
        if (size != 0) {
            i12 = Math.min(size, i12);
        }
        return View.MeasureSpec.makeMeasureSpec(i12, Integer.MIN_VALUE);
    }

    public final int A(int i10) {
        if (i10 == 3) {
            return z();
        }
        if (i10 == 4) {
            return this.G;
        }
        if (i10 == 5) {
            return this.V;
        }
        if (i10 == 6) {
            return this.E;
        }
        throw new IllegalArgumentException(r.f(i10, "Invalid state to get top offset: "));
    }

    public final boolean B() {
        WeakReference<V> weakReference = this.W;
        if (weakReference != null && weakReference.get() != null) {
            int[] iArr = new int[2];
            this.W.get().getLocationOnScreen(iArr);
            if (iArr[1] == 0) {
                return true;
            }
        }
        return false;
    }

    public final void C(BottomSheetDragHandleView bottomSheetDragHandleView) {
        WeakReference<View> weakReference;
        if (bottomSheetDragHandleView != null || (weakReference = this.X) == null) {
            this.X = new WeakReference<>(bottomSheetDragHandleView);
            J(1, bottomSheetDragHandleView);
        } else {
            v(1, weakReference.get());
            this.X = null;
        }
    }

    public final void D(int i10) {
        if (i10 == -1) {
            if (this.f11439f) {
                return;
            } else {
                this.f11439f = true;
            }
        } else {
            if (!this.f11439f && this.f11437e == i10) {
                return;
            }
            this.f11439f = false;
            this.f11437e = Math.max(0, i10);
        }
        M();
    }

    public final void E(int i10) {
        if (i10 == 1 || i10 == 2) {
            throw new IllegalArgumentException(a0.a.c(new StringBuilder("STATE_"), i10 == 1 ? "DRAGGING" : "SETTLING", " should not be set externally."));
        }
        if (!this.I && i10 == 5) {
            Log.w("BottomSheetBehavior", "Cannot set state: " + i10);
            return;
        }
        int i11 = (i10 == 6 && this.f11431b && A(i10) <= this.D) ? 3 : i10;
        WeakReference<V> weakReference = this.W;
        if (weakReference == null || weakReference.get() == null) {
            F(i10);
            return;
        }
        V v3 = this.W.get();
        a aVar = new a(v3, i11);
        ViewParent parent = v3.getParent();
        if (parent != null && parent.isLayoutRequested() && v3.isAttachedToWindow()) {
            v3.post(aVar);
        } else {
            aVar.run();
        }
    }

    public final void F(int i10) {
        if (this.N == i10) {
            return;
        }
        this.N = i10;
        if (i10 != 4 && i10 != 3 && i10 != 6) {
            boolean z10 = this.I;
        }
        WeakReference<V> weakReference = this.W;
        if (weakReference == null || weakReference.get() == null) {
            return;
        }
        int i11 = 0;
        if (i10 == 3) {
            L(true);
        } else if (i10 == 6 || i10 == 5 || i10 == 4) {
            L(false);
        }
        K(i10, true);
        while (true) {
            ArrayList<c> arrayList = this.f11430a0;
            if (i11 >= arrayList.size()) {
                I();
                return;
            } else {
                arrayList.get(i11).b();
                i11++;
            }
        }
    }

    public final boolean G(View view, float f10) {
        if (this.J) {
            return true;
        }
        if (view.getTop() < this.G) {
            return false;
        }
        return Math.abs(((f10 * this.S) + ((float) view.getTop())) - ((float) this.G)) / ((float) u()) > 0.5f;
    }

    /* JADX WARN: Code restructure failed: missing block: B:15:0x0030, code lost:
    
        if (r3 != false) goto L16;
     */
    /* JADX WARN: Code restructure failed: missing block: B:16:0x0032, code lost:
    
        F(2);
        K(r4, true);
        r2.A.a(r4);
     */
    /* JADX WARN: Code restructure failed: missing block: B:17:0x003f, code lost:
    
        return;
     */
    /* JADX WARN: Code restructure failed: missing block: B:6:0x0012, code lost:
    
        if (r1.q(r3.getLeft(), r0) != false) goto L16;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public final void H(android.view.View r3, int r4, boolean r5) {
        /*
            r2 = this;
            int r0 = r2.A(r4)
            z0.c r1 = r2.O
            if (r1 == 0) goto L40
            if (r5 == 0) goto L15
            int r3 = r3.getLeft()
            boolean r3 = r1.q(r3, r0)
            if (r3 == 0) goto L40
            goto L32
        L15:
            int r5 = r3.getLeft()
            r1.f37258r = r3
            r3 = -1
            r1.f37244c = r3
            r3 = 0
            boolean r3 = r1.i(r5, r0, r3, r3)
            if (r3 != 0) goto L30
            int r5 = r1.f37242a
            if (r5 != 0) goto L30
            android.view.View r5 = r1.f37258r
            if (r5 == 0) goto L30
            r5 = 0
            r1.f37258r = r5
        L30:
            if (r3 == 0) goto L40
        L32:
            r3 = 2
            r2.F(r3)
            r3 = 1
            r2.K(r4, r3)
            com.google.android.material.bottomsheet.BottomSheetBehavior<V>$d r3 = r2.A
            r3.a(r4)
            return
        L40:
            r2.F(r4)
            return
        */
        throw new UnsupportedOperationException("Method not decompiled: com.google.android.material.bottomsheet.BottomSheetBehavior.H(android.view.View, int, boolean):void");
    }

    public final void I() {
        WeakReference<V> weakReference = this.W;
        if (weakReference != null) {
            J(0, weakReference.get());
        }
        WeakReference<View> weakReference2 = this.X;
        if (weakReference2 != null) {
            J(1, weakReference2.get());
        }
    }

    public final void J(int i10, View view) {
        int iA;
        int i11;
        if (view == null) {
            return;
        }
        v(i10, view);
        if (!this.f11431b && this.N != 6) {
            String string = view.getResources().getString(R.string.bottomsheet_action_expand_halfway);
            s8.c cVar = new s8.c(this, 6);
            ArrayList arrayListF = i0.f(view);
            int i12 = 0;
            while (true) {
                if (i12 >= arrayListF.size()) {
                    int i13 = -1;
                    int i14 = 0;
                    while (true) {
                        int[] iArr = i0.f33908e;
                        if (i14 >= 32 || i13 != -1) {
                            break;
                        }
                        int i15 = iArr[i14];
                        boolean z10 = true;
                        for (int i16 = 0; i16 < arrayListF.size(); i16++) {
                            z10 &= ((u0.b.a) arrayListF.get(i16)).a() != i15;
                        }
                        if (z10) {
                            i13 = i15;
                        }
                        i14++;
                    }
                    iA = i13;
                    break;
                }
                if (TextUtils.equals(string, ((AccessibilityNodeInfo.AccessibilityAction) ((u0.b.a) arrayListF.get(i12)).f34552a).getLabel())) {
                    iA = ((u0.b.a) arrayListF.get(i12)).a();
                    break;
                }
                i12++;
            }
            if (iA != -1) {
                i11 = iA;
                u0.b.a aVar = new u0.b.a(null, i11, string, cVar, null);
                View.AccessibilityDelegate accessibilityDelegateD = i0.d(view);
                t0.a aVar2 = accessibilityDelegateD == null ? null : accessibilityDelegateD instanceof t0.a.C0355a ? ((t0.a.C0355a) accessibilityDelegateD).f33864a : new t0.a(accessibilityDelegateD);
                if (aVar2 == null) {
                    aVar2 = new t0.a();
                }
                i0.q(view, aVar2);
                i0.n(aVar.a(), view);
                i0.f(view).add(aVar);
                i0.j(0, view);
            } else {
                i11 = iA;
            }
            this.f11442g0.put(i10, i11);
        }
        if (this.I && this.N != 5) {
            i0.o(view, u0.b.a.j, new s8.c(this, 5));
        }
        int i17 = this.N;
        if (i17 == 3) {
            i0.o(view, u0.b.a.f34545i, new s8.c(this, this.f11431b ? 4 : 6));
            return;
        }
        if (i17 == 4) {
            i0.o(view, u0.b.a.f34544h, new s8.c(this, this.f11431b ? 3 : 6));
        } else {
            if (i17 != 6) {
                return;
            }
            i0.o(view, u0.b.a.f34545i, new s8.c(this, 4));
            i0.o(view, u0.b.a.f34544h, new s8.c(this, 3));
        }
    }

    public final void K(int i10, boolean z10) {
        h hVar;
        if (i10 == 2) {
            return;
        }
        boolean z11 = this.N == 3 && (this.f11458x || B());
        if (this.f11460z == z11 || (hVar = this.f11445i) == null) {
            return;
        }
        this.f11460z = z11;
        ValueAnimator valueAnimator = this.B;
        if (z10 && valueAnimator != null) {
            if (valueAnimator.isRunning()) {
                valueAnimator.reverse();
                return;
            } else {
                valueAnimator.setFloatValues(hVar.f27530b.j, z11 ? t() : 1.0f);
                valueAnimator.start();
                return;
            }
        }
        if (valueAnimator != null && valueAnimator.isRunning()) {
            valueAnimator.cancel();
        }
        float fT = this.f11460z ? t() : 1.0f;
        h.c cVar = hVar.f27530b;
        if (cVar.j != fT) {
            cVar.j = fT;
            hVar.f27534f = true;
            hVar.f27535g = true;
            hVar.invalidateSelf();
        }
    }

    public final void L(boolean z10) {
        WeakReference<V> weakReference = this.W;
        if (weakReference == null) {
            return;
        }
        ViewParent parent = weakReference.get().getParent();
        if (parent instanceof CoordinatorLayout) {
            CoordinatorLayout coordinatorLayout = (CoordinatorLayout) parent;
            int childCount = coordinatorLayout.getChildCount();
            if (z10) {
                if (this.f11440f0 != null) {
                    return;
                } else {
                    this.f11440f0 = new HashMap(childCount);
                }
            }
            for (int i10 = 0; i10 < childCount; i10++) {
                View childAt = coordinatorLayout.getChildAt(i10);
                if (childAt != this.W.get() && z10) {
                    this.f11440f0.put(childAt, Integer.valueOf(childAt.getImportantForAccessibility()));
                }
            }
            if (z10) {
                return;
            }
            this.f11440f0 = null;
        }
    }

    public final void M() {
        V v3;
        if (this.W != null) {
            s();
            if (this.N != 4 || (v3 = this.W.get()) == null) {
                return;
            }
            v3.requestLayout();
        }
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public final void c(CoordinatorLayout.f fVar) {
        this.W = null;
        this.O = null;
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public final void f() {
        this.W = null;
        this.O = null;
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public final boolean g(CoordinatorLayout coordinatorLayout, V v3, MotionEvent motionEvent) {
        int i10;
        z0.c cVar;
        if (!v3.isShown() || !this.K) {
            this.P = true;
            return false;
        }
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            this.f11434c0 = -1;
            this.f11436d0 = -1;
            VelocityTracker velocityTracker = this.f11432b0;
            if (velocityTracker != null) {
                velocityTracker.recycle();
                this.f11432b0 = null;
            }
        }
        if (this.f11432b0 == null) {
            this.f11432b0 = VelocityTracker.obtain();
        }
        this.f11432b0.addMovement(motionEvent);
        if (actionMasked == 0) {
            int x2 = (int) motionEvent.getX();
            int y8 = (int) motionEvent.getY();
            this.f11436d0 = y8;
            if (this.N != 2) {
                WeakReference<View> weakReference = this.Z;
                View view = weakReference != null ? weakReference.get() : null;
                if (view != null && coordinatorLayout.l(view, x2, y8)) {
                    this.f11434c0 = motionEvent.getPointerId(motionEvent.getActionIndex());
                    int i11 = this.f11436d0;
                    WeakReference<View> weakReference2 = this.Y;
                    View view2 = weakReference2 != null ? weakReference2.get() : null;
                    if (view2 == null || !coordinatorLayout.l(view2, x2, i11)) {
                        this.f11438e0 = true;
                    }
                }
            }
            this.P = this.f11434c0 == -1 && !coordinatorLayout.l(v3, x2, this.f11436d0);
        } else if (actionMasked == 1 || actionMasked == 3) {
            this.f11438e0 = false;
            this.f11434c0 = -1;
            if (this.P) {
                this.P = false;
                return false;
            }
        }
        if (this.P || (cVar = this.O) == null || !cVar.r(motionEvent)) {
            WeakReference<View> weakReference3 = this.Z;
            View view3 = weakReference3 != null ? weakReference3.get() : null;
            if (actionMasked != 2 || view3 == null || this.P || this.N == 1 || coordinatorLayout.l(view3, (int) motionEvent.getX(), (int) motionEvent.getY()) || this.O == null || (i10 = this.f11436d0) == -1 || Math.abs(i10 - motionEvent.getY()) <= this.O.f37243b) {
                return false;
            }
        }
        return true;
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public final boolean h(CoordinatorLayout coordinatorLayout, V v3, int i10) {
        if (coordinatorLayout.getFitsSystemWindows() && !v3.getFitsSystemWindows()) {
            v3.setFitsSystemWindows(true);
        }
        int i11 = 0;
        if (this.W == null) {
            this.f11441g = coordinatorLayout.getResources().getDimensionPixelSize(R.dimen.design_bottom_sheet_peek_height_min);
            boolean z10 = (Build.VERSION.SDK_INT < 29 || this.f11449n || this.f11439f) ? false : true;
            if (this.f11450o || this.f11451p || this.f11452q || this.f11454s || this.f11455t || this.u || z10) {
                s8.b bVar = new s8.b(this, z10);
                int paddingStart = v3.getPaddingStart();
                v3.getPaddingTop();
                int paddingEnd = v3.getPaddingEnd();
                int paddingBottom = v3.getPaddingBottom();
                m.a aVar = new m.a();
                aVar.f21656a = paddingStart;
                aVar.f21657b = paddingEnd;
                aVar.f21658c = paddingBottom;
                d9.k kVar = new d9.k(bVar, aVar);
                WeakHashMap<View, p0> weakHashMap = i0.f33904a;
                i0.d.l(v3, kVar);
                if (v3.isAttachedToWindow()) {
                    v3.requestApplyInsets();
                } else {
                    v3.addOnAttachStateChangeListener(new l());
                }
            }
            i0.u(v3, new s8.d(v3));
            this.W = new WeakReference<>(v3);
            new PathInterpolator(0.1f, 0.1f, 0.0f, 1.0f);
            Context context = v3.getContext();
            f9.c.c(context, R.attr.motionDurationMedium2, 300);
            f9.c.c(context, R.attr.motionDurationShort3, 150);
            f9.c.c(context, R.attr.motionDurationShort2, 100);
            Resources resources = v3.getResources();
            resources.getDimension(R.dimen.m3_back_progress_bottom_container_max_scale_x_distance);
            resources.getDimension(R.dimen.m3_back_progress_bottom_container_max_scale_y_distance);
            h hVar = this.f11445i;
            if (hVar != null) {
                v3.setBackground(hVar);
                float elevation = this.H;
                if (elevation == -1.0f) {
                    elevation = v3.getElevation();
                }
                hVar.n(elevation);
            } else {
                ColorStateList colorStateList = this.j;
                if (colorStateList != null) {
                    i0.s(v3, colorStateList);
                }
            }
            I();
            if (v3.getImportantForAccessibility() == 0) {
                v3.setImportantForAccessibility(1);
            }
        }
        if (this.O == null) {
            this.O = new z0.c(coordinatorLayout.getContext(), coordinatorLayout, this.f11444h0);
        }
        int top = v3.getTop();
        coordinatorLayout.q(i10, v3);
        this.U = coordinatorLayout.getWidth();
        this.V = coordinatorLayout.getHeight();
        int height = v3.getHeight();
        this.T = height;
        int iMin = this.V;
        int i12 = iMin - height;
        int i13 = this.f11457w;
        if (i12 < i13) {
            boolean z11 = this.f11453r;
            int i14 = this.f11447l;
            if (z11) {
                if (i14 != -1) {
                    iMin = Math.min(iMin, i14);
                }
                this.T = iMin;
            } else {
                int iMin2 = iMin - i13;
                if (i14 != -1) {
                    iMin2 = Math.min(iMin2, i14);
                }
                this.T = iMin2;
            }
        }
        this.D = Math.max(0, this.V - this.T);
        this.E = (int) ((1.0f - this.F) * this.V);
        s();
        int i15 = this.N;
        if (i15 == 3) {
            i0.l(z(), v3);
        } else if (i15 == 6) {
            i0.l(this.E, v3);
        } else if (this.I && i15 == 5) {
            i0.l(this.V, v3);
        } else if (i15 == 4) {
            i0.l(this.G, v3);
        } else if (i15 == 1 || i15 == 2) {
            i0.l(top - v3.getTop(), v3);
        }
        K(this.N, false);
        this.Z = new WeakReference<>(x(v3));
        while (true) {
            ArrayList<c> arrayList = this.f11430a0;
            if (i11 >= arrayList.size()) {
                return true;
            }
            arrayList.get(i11).getClass();
            i11++;
        }
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public final boolean i(CoordinatorLayout coordinatorLayout, View view, int i10, int i11, int i12) {
        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) view.getLayoutParams();
        view.measure(y(i10, coordinatorLayout.getPaddingRight() + coordinatorLayout.getPaddingLeft() + marginLayoutParams.leftMargin + marginLayoutParams.rightMargin + i11, this.f11446k, marginLayoutParams.width), y(i12, coordinatorLayout.getPaddingBottom() + coordinatorLayout.getPaddingTop() + marginLayoutParams.topMargin + marginLayoutParams.bottomMargin, this.f11447l, marginLayoutParams.height));
        return true;
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public final boolean j(View view) {
        WeakReference<View> weakReference = this.Z;
        return (weakReference == null || view != weakReference.get() || this.N == 3 || this.M) ? false : true;
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public final void k(CoordinatorLayout coordinatorLayout, V v3, View view, int i10, int i11, int[] iArr, int i12) {
        if (i12 == 1) {
            return;
        }
        WeakReference<View> weakReference = this.Z;
        View view2 = weakReference != null ? weakReference.get() : null;
        if (view != view2) {
            return;
        }
        int top = v3.getTop();
        int i13 = top - i11;
        if (i11 > 0) {
            if (!this.R && !this.L && view == view2 && view.canScrollVertically(1)) {
                this.M = true;
                return;
            }
            if (i13 < z()) {
                int iZ = top - z();
                iArr[1] = iZ;
                i0.l(-iZ, v3);
                F(3);
            } else {
                if (!this.K) {
                    return;
                }
                iArr[1] = i11;
                i0.l(-i11, v3);
                F(1);
            }
        } else if (i11 < 0) {
            boolean zCanScrollVertically = view.canScrollVertically(-1);
            if (!this.R && !this.L && view == view2 && zCanScrollVertically) {
                this.M = true;
                return;
            }
            if (!zCanScrollVertically) {
                int i14 = this.G;
                if (i13 > i14 && !this.I) {
                    int i15 = top - i14;
                    iArr[1] = i15;
                    i0.l(-i15, v3);
                    F(4);
                } else {
                    if (!this.K) {
                        return;
                    }
                    iArr[1] = i11;
                    i0.l(-i11, v3);
                    F(1);
                }
            }
        }
        w(v3.getTop());
        this.Q = i11;
        this.R = true;
        this.M = false;
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public final void l(CoordinatorLayout coordinatorLayout, View view, int i10, int i11, int i12, int[] iArr) {
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public final void n(View view, Parcelable parcelable) {
        SavedState savedState = (SavedState) parcelable;
        int i10 = this.f11429a;
        if (i10 != 0) {
            if (i10 == -1 || (i10 & 1) == 1) {
                this.f11437e = savedState.f11462d;
            }
            if (i10 == -1 || (i10 & 2) == 2) {
                this.f11431b = savedState.f11463e;
            }
            if (i10 == -1 || (i10 & 4) == 4) {
                this.I = savedState.f11464f;
            }
            if (i10 == -1 || (i10 & 8) == 8) {
                this.J = savedState.f11465g;
            }
        }
        int i11 = savedState.f11461c;
        if (i11 == 1 || i11 == 2) {
            this.N = 4;
        } else {
            this.N = i11;
        }
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public final Parcelable o(View view) {
        android.view.AbsSavedState absSavedState = View.BaseSavedState.EMPTY_STATE;
        return new SavedState(this);
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public final boolean p(CoordinatorLayout coordinatorLayout, V v3, View view, View view2, int i10, int i11) {
        this.Q = 0;
        this.R = false;
        return (i10 & 2) != 0;
    }

    /* JADX WARN: Code duplicated, block: B:30:0x0055  */
    /* JADX WARN: Code duplicated, block: B:32:0x005a  */
    /* JADX WARN: Code duplicated, block: B:34:0x0062  */
    /* JADX WARN: Code duplicated, block: B:37:0x0074  */
    /* JADX WARN: Code duplicated, block: B:39:0x0078  */
    /* JADX WARN: Code duplicated, block: B:42:0x0083  */
    /* JADX WARN: Code duplicated, block: B:45:0x0093  */
    /* JADX WARN: Code duplicated, block: B:47:0x0097  */
    /* JADX WARN: Code duplicated, block: B:48:0x0099  */
    /* JADX WARN: Code duplicated, block: B:50:0x00ae  */
    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public final void q(CoordinatorLayout coordinatorLayout, V v3, View view, int i10) {
        int top;
        int top2;
        int i11;
        float yVelocity;
        int i12 = 3;
        if (v3.getTop() == z()) {
            F(3);
            return;
        }
        WeakReference<View> weakReference = this.Z;
        if (weakReference != null && view == weakReference.get() && this.R) {
            if (this.Q > 0) {
                if (!this.f11431b && v3.getTop() > this.E) {
                    i12 = 6;
                }
            } else if (this.I) {
                VelocityTracker velocityTracker = this.f11432b0;
                if (velocityTracker == null) {
                    yVelocity = 0.0f;
                } else {
                    velocityTracker.computeCurrentVelocity(1000, this.f11433c);
                    yVelocity = this.f11432b0.getYVelocity(this.f11434c0);
                }
                if (G(v3, yVelocity)) {
                    i12 = 5;
                } else if (this.Q == 0) {
                    top2 = v3.getTop();
                    if (this.f11431b) {
                        i11 = this.E;
                        if (top2 < i11) {
                            if (top2 >= Math.abs(top2 - this.G)) {
                            }
                        } else if (Math.abs(top2 - i11) < Math.abs(top2 - this.G)) {
                            i12 = 4;
                        }
                        i12 = 6;
                    } else if (Math.abs(top2 - this.D) >= Math.abs(top2 - this.G)) {
                        i12 = 4;
                    }
                } else {
                    if (!this.f11431b) {
                        top = v3.getTop();
                        if (Math.abs(top - this.E) < Math.abs(top - this.G)) {
                            i12 = 6;
                        }
                    }
                    i12 = 4;
                }
            } else if (this.Q == 0) {
                top2 = v3.getTop();
                if (this.f11431b) {
                    i11 = this.E;
                    if (top2 < i11) {
                        if (top2 >= Math.abs(top2 - this.G)) {
                        }
                    } else if (Math.abs(top2 - i11) < Math.abs(top2 - this.G)) {
                        i12 = 4;
                    }
                    i12 = 6;
                } else if (Math.abs(top2 - this.D) >= Math.abs(top2 - this.G)) {
                    i12 = 4;
                }
            } else {
                if (!this.f11431b) {
                    top = v3.getTop();
                    if (Math.abs(top - this.E) < Math.abs(top - this.G)) {
                        i12 = 6;
                    }
                }
                i12 = 4;
            }
            H(v3, i12, false);
            this.R = false;
        }
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public final boolean r(CoordinatorLayout coordinatorLayout, V v3, MotionEvent motionEvent) {
        if (!v3.isShown()) {
            return false;
        }
        int actionMasked = motionEvent.getActionMasked();
        int i10 = this.N;
        if (i10 == 1 && actionMasked == 0) {
            return true;
        }
        z0.c cVar = this.O;
        if (cVar != null && (this.K || i10 == 1)) {
            cVar.k(motionEvent);
        }
        if (actionMasked == 0) {
            this.f11434c0 = -1;
            this.f11436d0 = -1;
            VelocityTracker velocityTracker = this.f11432b0;
            if (velocityTracker != null) {
                velocityTracker.recycle();
                this.f11432b0 = null;
            }
        }
        if (this.f11432b0 == null) {
            this.f11432b0 = VelocityTracker.obtain();
        }
        this.f11432b0.addMovement(motionEvent);
        if (this.O != null && ((this.K || this.N == 1) && actionMasked == 2 && !this.P)) {
            float fAbs = Math.abs(this.f11436d0 - motionEvent.getY());
            z0.c cVar2 = this.O;
            if (fAbs > cVar2.f37243b) {
                cVar2.b(motionEvent.getPointerId(motionEvent.getActionIndex()), v3);
            }
        }
        return !this.P;
    }

    public final void s() {
        int iU = u();
        if (this.f11431b) {
            this.G = Math.max(this.V - iU, this.D);
        } else {
            this.G = this.V - iU;
        }
    }

    /* JADX WARN: Code duplicated, block: B:25:0x0057  */
    public final float t() {
        WeakReference<V> weakReference;
        WindowInsets rootWindowInsets;
        float f10;
        float f11 = 0.0f;
        if (this.f11445i != null && (weakReference = this.W) != null && weakReference.get() != null && Build.VERSION.SDK_INT >= 31) {
            V v3 = this.W.get();
            if (B() && (rootWindowInsets = v3.getRootWindowInsets()) != null) {
                h hVar = this.f11445i;
                float[] fArr = hVar.C;
                float fA = fArr != null ? fArr[3] : hVar.f27530b.f27555a.f27577e.a(hVar.h());
                RoundedCorner roundedCorner = rootWindowInsets.getRoundedCorner(0);
                if (roundedCorner != null) {
                    float radius = roundedCorner.getRadius();
                    if (radius <= 0.0f || fA <= 0.0f) {
                        f10 = 0.0f;
                    } else {
                        f10 = radius / fA;
                    }
                } else {
                    f10 = 0.0f;
                }
                h hVar2 = this.f11445i;
                float[] fArr2 = hVar2.C;
                float fA2 = fArr2 != null ? fArr2[0] : hVar2.f27530b.f27555a.f27578f.a(hVar2.h());
                RoundedCorner roundedCorner2 = rootWindowInsets.getRoundedCorner(1);
                if (roundedCorner2 != null) {
                    float radius2 = roundedCorner2.getRadius();
                    if (radius2 > 0.0f && fA2 > 0.0f) {
                        f11 = radius2 / fA2;
                    }
                }
                return Math.max(f10, f11);
            }
        }
        return 0.0f;
    }

    public final int u() {
        int i10;
        if (this.f11439f) {
            return Math.min(Math.max(this.f11441g, this.V - ((this.U * 9) / 16)), this.T) + this.f11456v;
        }
        return (this.f11449n || this.f11450o || (i10 = this.f11448m) <= 0) ? this.f11437e + this.f11456v : Math.max(this.f11437e, i10 + this.f11443h);
    }

    public final void v(int i10, View view) {
        if (view == null) {
            return;
        }
        i0.n(524288, view);
        i0.j(0, view);
        i0.n(InputConfigFlags.CFG_LAZY_PARSING, view);
        i0.j(0, view);
        i0.n(1048576, view);
        i0.j(0, view);
        SparseIntArray sparseIntArray = this.f11442g0;
        int i11 = sparseIntArray.get(i10, -1);
        if (i11 != -1) {
            i0.n(i11, view);
            i0.j(0, view);
            sparseIntArray.delete(i10);
        }
    }

    public final void w(int i10) {
        if (this.W.get() != null) {
            ArrayList<c> arrayList = this.f11430a0;
            if (arrayList.isEmpty()) {
                return;
            }
            int i11 = this.G;
            if (i10 <= i11 && i11 != z()) {
                z();
            }
            for (int i12 = 0; i12 < arrayList.size(); i12++) {
                arrayList.get(i12).a();
            }
        }
    }

    public final int z() {
        if (this.f11431b) {
            return this.D;
        }
        return Math.max(this.C, this.f11453r ? 0 : this.f11457w);
    }
}
