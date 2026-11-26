package com.google.android.material.sidesheet;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.os.Parcel;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.animation.PathInterpolator;
import androidx.appcompat.widget.i;
import androidx.appcompat.widget.q;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import androidx.customview.view.AbsSavedState;
import com.applovin.impl.adview.n;
import com.applovin.impl.sdk.x;
import com.ctc.wstx.cfg.InputConfigFlags;
import com.google.android.material.sidesheet.SideSheetBehavior;
import java.lang.ref.Reference;
import java.lang.ref.WeakReference;
import java.util.Iterator;
import java.util.LinkedHashSet;
import l9.h;
import l9.k;
import m9.d;
import studio.scillarium.ottnavigator.R;
import t0.i0;
import z0.c;

/* JADX INFO: loaded from: classes.dex */
public class SideSheetBehavior<V extends View> extends CoordinatorLayout.c<V> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public d f11935a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final h f11936b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final ColorStateList f11937c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final k f11938d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final SideSheetBehavior<V>.b f11939e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final float f11940f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final boolean f11941g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f11942h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public c f11943i;
    public boolean j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final float f11944k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f11945l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f11946m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f11947n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f11948o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public WeakReference<V> f11949p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public WeakReference<View> f11950q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final int f11951r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public VelocityTracker f11952s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public int f11953t;
    public final LinkedHashSet u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final a f11954v;

    public static class SavedState extends AbsSavedState {
        public static final Parcelable.Creator<SavedState> CREATOR = new a();

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f11955c;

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
            this.f11955c = parcel.readInt();
        }

        public SavedState(SideSheetBehavior sideSheetBehavior) {
            super(android.view.AbsSavedState.EMPTY_STATE);
            this.f11955c = sideSheetBehavior.f11942h;
        }

        @Override // androidx.customview.view.AbsSavedState, android.os.Parcelable
        public final void writeToParcel(Parcel parcel, int i10) {
            super.writeToParcel(parcel, i10);
            parcel.writeInt(this.f11955c);
        }
    }

    public class a extends c.AbstractC0401c {
        public a() {
        }

        @Override // z0.c.AbstractC0401c
        public final int a(int i10, View view) {
            SideSheetBehavior sideSheetBehavior = SideSheetBehavior.this;
            return i.h(i10, sideSheetBehavior.f11935a.f(), sideSheetBehavior.f11935a.e());
        }

        @Override // z0.c.AbstractC0401c
        public final int b(int i10, View view) {
            return view.getTop();
        }

        @Override // z0.c.AbstractC0401c
        public final int c(View view) {
            SideSheetBehavior sideSheetBehavior = SideSheetBehavior.this;
            return sideSheetBehavior.f11945l + sideSheetBehavior.f11948o;
        }

        @Override // z0.c.AbstractC0401c
        public final void f(int i10) {
            if (i10 == 1) {
                SideSheetBehavior sideSheetBehavior = SideSheetBehavior.this;
                if (sideSheetBehavior.f11941g) {
                    sideSheetBehavior.s(1);
                }
            }
        }

        @Override // z0.c.AbstractC0401c
        public final void g(View view, int i10, int i11) {
            ViewGroup.MarginLayoutParams marginLayoutParams;
            SideSheetBehavior sideSheetBehavior = SideSheetBehavior.this;
            WeakReference<View> weakReference = sideSheetBehavior.f11950q;
            View view2 = weakReference != null ? weakReference.get() : null;
            if (view2 != null && (marginLayoutParams = (ViewGroup.MarginLayoutParams) view2.getLayoutParams()) != null) {
                sideSheetBehavior.f11935a.n(marginLayoutParams, view.getLeft(), view.getRight());
                view2.setLayoutParams(marginLayoutParams);
            }
            LinkedHashSet linkedHashSet = sideSheetBehavior.u;
            if (linkedHashSet.isEmpty()) {
                return;
            }
            sideSheetBehavior.f11935a.b(i10);
            Iterator it = linkedHashSet.iterator();
            while (it.hasNext()) {
                ((m9.c) it.next()).b();
            }
        }

        /* JADX WARN: Code duplicated, block: B:19:0x0053  */
        @Override // z0.c.AbstractC0401c
        public final void h(View view, float f10, float f11) {
            int i10;
            SideSheetBehavior sideSheetBehavior = SideSheetBehavior.this;
            if (!sideSheetBehavior.f11935a.j(f10)) {
                if (!sideSheetBehavior.f11935a.m(view, f10)) {
                    if (f10 == 0.0f || Math.abs(f10) <= Math.abs(f11)) {
                        int left = view.getLeft();
                        i10 = Math.abs(left - sideSheetBehavior.f11935a.c()) < Math.abs(left - sideSheetBehavior.f11935a.d()) ? 3 : 5;
                    }
                } else if (sideSheetBehavior.f11935a.l(f10, f11) || sideSheetBehavior.f11935a.k(view)) {
                }
            }
            sideSheetBehavior.u(view, i10, true);
        }

        @Override // z0.c.AbstractC0401c
        public final boolean i(int i10, View view) {
            WeakReference<V> weakReference;
            SideSheetBehavior sideSheetBehavior = SideSheetBehavior.this;
            return (sideSheetBehavior.f11942h == 1 || (weakReference = sideSheetBehavior.f11949p) == null || weakReference.get() != view) ? false : true;
        }
    }

    public class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f11957a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public boolean f11958b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final n f11959c = new n(this, 6);

        public b() {
        }

        public final void a(int i10) {
            SideSheetBehavior sideSheetBehavior = SideSheetBehavior.this;
            WeakReference<V> weakReference = sideSheetBehavior.f11949p;
            if (weakReference == null || weakReference.get() == null) {
                return;
            }
            this.f11957a = i10;
            if (this.f11958b) {
                return;
            }
            sideSheetBehavior.f11949p.get().postOnAnimation(this.f11959c);
            this.f11958b = true;
        }
    }

    public SideSheetBehavior() {
        this.f11939e = new b();
        this.f11941g = true;
        this.f11942h = 5;
        this.f11944k = 0.1f;
        this.f11951r = -1;
        this.u = new LinkedHashSet();
        this.f11954v = new a();
    }

    public SideSheetBehavior(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f11939e = new b();
        this.f11941g = true;
        this.f11942h = 5;
        this.f11944k = 0.1f;
        this.f11951r = -1;
        this.u = new LinkedHashSet();
        this.f11954v = new a();
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, n8.a.C);
        if (typedArrayObtainStyledAttributes.hasValue(3)) {
            this.f11937c = i9.c.a(context, typedArrayObtainStyledAttributes, 3);
        }
        if (typedArrayObtainStyledAttributes.hasValue(6)) {
            this.f11938d = k.c(context, attributeSet, 0, R.style.Widget_Material3_SideSheet).a();
        }
        if (typedArrayObtainStyledAttributes.hasValue(5)) {
            int resourceId = typedArrayObtainStyledAttributes.getResourceId(5, -1);
            this.f11951r = resourceId;
            WeakReference<View> weakReference = this.f11950q;
            if (weakReference != null) {
                weakReference.clear();
            }
            this.f11950q = null;
            WeakReference<V> weakReference2 = this.f11949p;
            if (weakReference2 != null) {
                V v3 = weakReference2.get();
                if (resourceId != -1 && v3.isLaidOut()) {
                    v3.requestLayout();
                }
            }
        }
        k kVar = this.f11938d;
        if (kVar != null) {
            h hVar = new h(kVar);
            this.f11936b = hVar;
            hVar.l(context);
            ColorStateList colorStateList = this.f11937c;
            if (colorStateList != null) {
                this.f11936b.o(colorStateList);
            } else {
                TypedValue typedValue = new TypedValue();
                context.getTheme().resolveAttribute(android.R.attr.colorBackground, typedValue, true);
                this.f11936b.setTint(typedValue.data);
            }
        }
        this.f11940f = typedArrayObtainStyledAttributes.getDimension(2, -1.0f);
        this.f11941g = typedArrayObtainStyledAttributes.getBoolean(4, true);
        typedArrayObtainStyledAttributes.recycle();
        ViewConfiguration.get(context).getScaledMaximumFlingVelocity();
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public final void c(CoordinatorLayout.f fVar) {
        this.f11949p = null;
        this.f11943i = null;
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public final void f() {
        this.f11949p = null;
        this.f11943i = null;
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public final boolean g(CoordinatorLayout coordinatorLayout, V v3, MotionEvent motionEvent) {
        c cVar;
        VelocityTracker velocityTracker;
        if ((!v3.isShown() && i0.e(v3) == null) || !this.f11941g) {
            this.j = true;
            return false;
        }
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0 && (velocityTracker = this.f11952s) != null) {
            velocityTracker.recycle();
            this.f11952s = null;
        }
        if (this.f11952s == null) {
            this.f11952s = VelocityTracker.obtain();
        }
        this.f11952s.addMovement(motionEvent);
        if (actionMasked == 0) {
            this.f11953t = (int) motionEvent.getX();
        } else if ((actionMasked == 1 || actionMasked == 3) && this.j) {
            this.j = false;
            return false;
        }
        return (this.j || (cVar = this.f11943i) == null || !cVar.r(motionEvent)) ? false : true;
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public final boolean h(CoordinatorLayout coordinatorLayout, V v3, int i10) {
        V v8;
        V v10;
        int i11;
        View viewFindViewById;
        if (coordinatorLayout.getFitsSystemWindows() && !v3.getFitsSystemWindows()) {
            v3.setFitsSystemWindows(true);
        }
        int iG = 0;
        if (this.f11949p == null) {
            this.f11949p = new WeakReference<>(v3);
            new PathInterpolator(0.1f, 0.1f, 0.0f, 1.0f);
            Context context = v3.getContext();
            f9.c.c(context, R.attr.motionDurationMedium2, 300);
            f9.c.c(context, R.attr.motionDurationShort3, 150);
            f9.c.c(context, R.attr.motionDurationShort2, 100);
            Resources resources = v3.getResources();
            resources.getDimension(R.dimen.m3_back_progress_side_container_max_scale_x_distance_shrink);
            resources.getDimension(R.dimen.m3_back_progress_side_container_max_scale_x_distance_grow);
            resources.getDimension(R.dimen.m3_back_progress_side_container_max_scale_y_distance);
            h hVar = this.f11936b;
            if (hVar != null) {
                v3.setBackground(hVar);
                float elevation = this.f11940f;
                if (elevation == -1.0f) {
                    elevation = v3.getElevation();
                }
                this.f11936b.n(elevation);
            } else {
                ColorStateList colorStateList = this.f11937c;
                if (colorStateList != null) {
                    i0.s(v3, colorStateList);
                }
            }
            int i12 = this.f11942h == 5 ? 4 : 0;
            if (v3.getVisibility() != i12) {
                v3.setVisibility(i12);
            }
            v();
            if (v3.getImportantForAccessibility() == 0) {
                v3.setImportantForAccessibility(1);
            }
            if (i0.e(v3) == null) {
                i0.r(v3, v3.getResources().getString(R.string.side_sheet_accessibility_pane_title));
            }
        }
        int i13 = Gravity.getAbsoluteGravity(((CoordinatorLayout.f) v3.getLayoutParams()).f2524c, i10) == 3 ? 1 : 0;
        d dVar = this.f11935a;
        if (dVar == null || dVar.i() != i13) {
            CoordinatorLayout.f fVar = null;
            k kVar = this.f11938d;
            if (i13 == 0) {
                this.f11935a = new m9.b(this);
                if (kVar != null) {
                    WeakReference<V> weakReference = this.f11949p;
                    if (weakReference != null && (v10 = weakReference.get()) != null && (v10.getLayoutParams() instanceof CoordinatorLayout.f)) {
                        fVar = (CoordinatorLayout.f) v10.getLayoutParams();
                    }
                    if (fVar == null || ((ViewGroup.MarginLayoutParams) fVar).rightMargin <= 0) {
                        k.a aVarG = kVar.g();
                        aVarG.f27589f = new l9.a(0.0f);
                        aVarG.f27590g = new l9.a(0.0f);
                        k kVarA = aVarG.a();
                        h hVar2 = this.f11936b;
                        if (hVar2 != null) {
                            hVar2.setShapeAppearanceModel(kVarA);
                        }
                    }
                }
            } else {
                if (i13 != 1) {
                    throw new IllegalArgumentException(q.d(i13, "Invalid sheet edge position value: ", ". Must be 0 or 1."));
                }
                this.f11935a = new m9.a(this);
                if (kVar != null) {
                    WeakReference<V> weakReference2 = this.f11949p;
                    if (weakReference2 != null && (v8 = weakReference2.get()) != null && (v8.getLayoutParams() instanceof CoordinatorLayout.f)) {
                        fVar = (CoordinatorLayout.f) v8.getLayoutParams();
                    }
                    if (fVar == null || ((ViewGroup.MarginLayoutParams) fVar).leftMargin <= 0) {
                        k.a aVarG2 = kVar.g();
                        aVarG2.f27588e = new l9.a(0.0f);
                        aVarG2.f27591h = new l9.a(0.0f);
                        k kVarA2 = aVarG2.a();
                        h hVar3 = this.f11936b;
                        if (hVar3 != null) {
                            hVar3.setShapeAppearanceModel(kVarA2);
                        }
                    }
                }
            }
        }
        if (this.f11943i == null) {
            this.f11943i = new c(coordinatorLayout.getContext(), coordinatorLayout, this.f11954v);
        }
        int iG2 = this.f11935a.g(v3);
        coordinatorLayout.q(i10, v3);
        this.f11946m = coordinatorLayout.getWidth();
        this.f11947n = this.f11935a.h(coordinatorLayout);
        this.f11945l = v3.getWidth();
        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) v3.getLayoutParams();
        this.f11948o = marginLayoutParams != null ? this.f11935a.a(marginLayoutParams) : 0;
        int i14 = this.f11942h;
        if (i14 == 1 || i14 == 2) {
            iG = iG2 - this.f11935a.g(v3);
        } else if (i14 != 3) {
            if (i14 != 5) {
                throw new IllegalStateException("Unexpected value: " + this.f11942h);
            }
            iG = this.f11935a.d();
        }
        i0.k(iG, v3);
        if (this.f11950q == null && (i11 = this.f11951r) != -1 && (viewFindViewById = coordinatorLayout.findViewById(i11)) != null) {
            this.f11950q = new WeakReference<>(viewFindViewById);
        }
        for (m9.c cVar : this.u) {
        }
        return true;
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public final boolean i(CoordinatorLayout coordinatorLayout, View view, int i10, int i11, int i12) {
        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) view.getLayoutParams();
        view.measure(ViewGroup.getChildMeasureSpec(i10, coordinatorLayout.getPaddingRight() + coordinatorLayout.getPaddingLeft() + marginLayoutParams.leftMargin + marginLayoutParams.rightMargin + i11, marginLayoutParams.width), ViewGroup.getChildMeasureSpec(i12, coordinatorLayout.getPaddingBottom() + coordinatorLayout.getPaddingTop() + marginLayoutParams.topMargin + marginLayoutParams.bottomMargin, marginLayoutParams.height));
        return true;
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public final void n(View view, Parcelable parcelable) {
        int i10 = ((SavedState) parcelable).f11955c;
        if (i10 == 1 || i10 == 2) {
            i10 = 5;
        }
        this.f11942h = i10;
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public final Parcelable o(View view) {
        android.view.AbsSavedState absSavedState = View.BaseSavedState.EMPTY_STATE;
        return new SavedState(this);
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public final boolean r(CoordinatorLayout coordinatorLayout, V v3, MotionEvent motionEvent) {
        VelocityTracker velocityTracker;
        if (!v3.isShown()) {
            return false;
        }
        int actionMasked = motionEvent.getActionMasked();
        if (this.f11942h == 1 && actionMasked == 0) {
            return true;
        }
        if (t()) {
            this.f11943i.k(motionEvent);
        }
        if (actionMasked == 0 && (velocityTracker = this.f11952s) != null) {
            velocityTracker.recycle();
            this.f11952s = null;
        }
        if (this.f11952s == null) {
            this.f11952s = VelocityTracker.obtain();
        }
        this.f11952s.addMovement(motionEvent);
        if (t() && actionMasked == 2 && !this.j && t()) {
            float fAbs = Math.abs(this.f11953t - motionEvent.getX());
            c cVar = this.f11943i;
            if (fAbs > cVar.f37243b) {
                cVar.b(motionEvent.getPointerId(motionEvent.getActionIndex()), v3);
            }
        }
        return !this.j;
    }

    public final void s(int i10) {
        V v3;
        if (this.f11942h == i10) {
            return;
        }
        this.f11942h = i10;
        WeakReference<V> weakReference = this.f11949p;
        if (weakReference == null || (v3 = weakReference.get()) == null) {
            return;
        }
        int i11 = this.f11942h == 5 ? 4 : 0;
        if (v3.getVisibility() != i11) {
            v3.setVisibility(i11);
        }
        Iterator it = this.u.iterator();
        while (it.hasNext()) {
            ((m9.c) it.next()).a();
        }
        v();
    }

    public final boolean t() {
        if (this.f11943i != null) {
            return this.f11941g || this.f11942h == 1;
        }
        return false;
    }

    /* JADX WARN: Code restructure failed: missing block: B:14:0x002d, code lost:
    
        if (r1.q(r0, r3.getTop()) != false) goto L24;
     */
    /* JADX WARN: Code restructure failed: missing block: B:23:0x004b, code lost:
    
        if (r3 != false) goto L24;
     */
    /* JADX WARN: Code restructure failed: missing block: B:24:0x004d, code lost:
    
        s(2);
        r2.f11939e.a(r4);
     */
    /* JADX WARN: Code restructure failed: missing block: B:25:0x0056, code lost:
    
        return;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public final void u(android.view.View r3, int r4, boolean r5) {
        /*
            r2 = this;
            r0 = 3
            if (r4 == r0) goto L19
            r0 = 5
            if (r4 != r0) goto Ld
            m9.d r0 = r2.f11935a
            int r0 = r0.d()
            goto L1f
        Ld:
            java.lang.IllegalArgumentException r3 = new java.lang.IllegalArgumentException
            java.lang.String r5 = "Invalid state to get outer edge offset: "
            java.lang.String r4 = androidx.appcompat.view.menu.r.f(r4, r5)
            r3.<init>(r4)
            throw r3
        L19:
            m9.d r0 = r2.f11935a
            int r0 = r0.c()
        L1f:
            z0.c r1 = r2.f11943i
            if (r1 == 0) goto L57
            if (r5 == 0) goto L30
            int r3 = r3.getTop()
            boolean r3 = r1.q(r0, r3)
            if (r3 == 0) goto L57
            goto L4d
        L30:
            int r5 = r3.getTop()
            r1.f37258r = r3
            r3 = -1
            r1.f37244c = r3
            r3 = 0
            boolean r3 = r1.i(r0, r5, r3, r3)
            if (r3 != 0) goto L4b
            int r5 = r1.f37242a
            if (r5 != 0) goto L4b
            android.view.View r5 = r1.f37258r
            if (r5 == 0) goto L4b
            r5 = 0
            r1.f37258r = r5
        L4b:
            if (r3 == 0) goto L57
        L4d:
            r3 = 2
            r2.s(r3)
            com.google.android.material.sidesheet.SideSheetBehavior<V>$b r3 = r2.f11939e
            r3.a(r4)
            return
        L57:
            r2.s(r4)
            return
        */
        throw new UnsupportedOperationException("Method not decompiled: com.google.android.material.sidesheet.SideSheetBehavior.u(android.view.View, int, boolean):void");
    }

    public final void v() {
        V v3;
        WeakReference<V> weakReference = this.f11949p;
        if (weakReference == null || (v3 = weakReference.get()) == null) {
            return;
        }
        i0.n(InputConfigFlags.CFG_LAZY_PARSING, v3);
        i0.j(0, v3);
        i0.n(1048576, v3);
        i0.j(0, v3);
        final int i10 = 5;
        if (this.f11942h != 5) {
            i0.o(v3, u0.b.a.j, new u0.d() { // from class: m9.e
                @Override // u0.d
                public final boolean b(View view) {
                    int i11 = i10;
                    if (i11 == 1 || i11 == 2) {
                        throw new IllegalArgumentException(a0.a.c(new StringBuilder("STATE_"), i11 == 1 ? "DRAGGING" : "SETTLING", " should not be set externally."));
                    }
                    SideSheetBehavior sideSheetBehavior = this.f28268a;
                    Reference reference = sideSheetBehavior.f11949p;
                    if (reference == null || reference.get() == null) {
                        sideSheetBehavior.s(i11);
                        return true;
                    }
                    View view2 = (View) sideSheetBehavior.f11949p.get();
                    x xVar = new x(i11, 1, sideSheetBehavior);
                    ViewParent parent = view2.getParent();
                    if (parent != null && parent.isLayoutRequested() && view2.isAttachedToWindow()) {
                        view2.post(xVar);
                        return true;
                    }
                    xVar.run();
                    return true;
                }
            });
        }
        final int i11 = 3;
        if (this.f11942h != 3) {
            i0.o(v3, u0.b.a.f34544h, new u0.d() { // from class: m9.e
                @Override // u0.d
                public final boolean b(View view) {
                    int i12 = i11;
                    if (i12 == 1 || i12 == 2) {
                        throw new IllegalArgumentException(a0.a.c(new StringBuilder("STATE_"), i12 == 1 ? "DRAGGING" : "SETTLING", " should not be set externally."));
                    }
                    SideSheetBehavior sideSheetBehavior = this.f28268a;
                    Reference reference = sideSheetBehavior.f11949p;
                    if (reference == null || reference.get() == null) {
                        sideSheetBehavior.s(i12);
                        return true;
                    }
                    View view2 = (View) sideSheetBehavior.f11949p.get();
                    x xVar = new x(i12, 1, sideSheetBehavior);
                    ViewParent parent = view2.getParent();
                    if (parent != null && parent.isLayoutRequested() && view2.isAttachedToWindow()) {
                        view2.post(xVar);
                        return true;
                    }
                    xVar.run();
                    return true;
                }
            });
        }
    }
}
