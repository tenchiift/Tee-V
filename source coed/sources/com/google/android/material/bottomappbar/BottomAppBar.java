package com.google.android.material.bottomappbar;

import a4.b;
import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.os.Parcel;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import androidx.appcompat.widget.ActionMenuView;
import androidx.appcompat.widget.Toolbar;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import androidx.customview.view.AbsSavedState;
import com.google.android.material.behavior.HideBottomViewOnScrollBehavior;
import com.google.android.material.floatingactionbutton.ExtendedFloatingActionButton;
import com.google.android.material.floatingactionbutton.FloatingActionButton;
import com.google.android.material.textfield.o;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.List;
import n9.c;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public class BottomAppBar extends Toolbar implements CoordinatorLayout.b {

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public static final /* synthetic */ int f11409i0 = 0;
    public Integer U;
    public AnimatorSet V;
    public AnimatorSet W;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public int f11410a0;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public int f11411b0;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public int f11412c0;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public int f11413d0;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public int f11414e0;

    /* JADX INFO: renamed from: f0, reason: collision with root package name */
    public boolean f11415f0;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public boolean f11416g0;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public Behavior f11417h0;

    public static class Behavior extends HideBottomViewOnScrollBehavior<BottomAppBar> {

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public final Rect f11418l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public WeakReference<BottomAppBar> f11419m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public int f11420n;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public final a f11421o;

        public class a implements View.OnLayoutChangeListener {
            public a() {
            }

            @Override // android.view.View.OnLayoutChangeListener
            public final void onLayoutChange(View view, int i10, int i11, int i12, int i13, int i14, int i15, int i16, int i17) {
                Behavior behavior = Behavior.this;
                BottomAppBar bottomAppBar = behavior.f11419m.get();
                if (bottomAppBar == null || !((view instanceof FloatingActionButton) || (view instanceof ExtendedFloatingActionButton))) {
                    view.removeOnLayoutChangeListener(this);
                    return;
                }
                int height = view.getHeight();
                if (view instanceof FloatingActionButton) {
                    FloatingActionButton floatingActionButton = (FloatingActionButton) view;
                    behavior.f11418l.set(0, 0, floatingActionButton.getMeasuredWidth(), floatingActionButton.getMeasuredHeight());
                    throw null;
                }
                CoordinatorLayout.f fVar = (CoordinatorLayout.f) view.getLayoutParams();
                if (behavior.f11420n == 0) {
                    if (bottomAppBar.f11412c0 == 1) {
                        ((ViewGroup.MarginLayoutParams) fVar).bottomMargin = bottomAppBar.getBottomInset() + (bottomAppBar.getResources().getDimensionPixelOffset(R.dimen.mtrl_bottomappbar_fab_bottom_margin) - ((view.getMeasuredHeight() - height) / 2));
                    }
                    ((ViewGroup.MarginLayoutParams) fVar).leftMargin = bottomAppBar.getLeftInset();
                    ((ViewGroup.MarginLayoutParams) fVar).rightMargin = bottomAppBar.getRightInset();
                    if (view.getLayoutDirection() == 1) {
                        ((ViewGroup.MarginLayoutParams) fVar).leftMargin = ((ViewGroup.MarginLayoutParams) fVar).leftMargin;
                    } else {
                        ((ViewGroup.MarginLayoutParams) fVar).rightMargin = ((ViewGroup.MarginLayoutParams) fVar).rightMargin;
                    }
                }
                int i18 = BottomAppBar.f11409i0;
                bottomAppBar.D();
                throw null;
            }
        }

        public Behavior() {
            this.f11421o = new a();
            this.f11418l = new Rect();
        }

        public Behavior(Context context, AttributeSet attributeSet) {
            super(context, attributeSet);
            this.f11421o = new a();
            this.f11418l = new Rect();
        }

        @Override // com.google.android.material.behavior.HideBottomViewOnScrollBehavior, androidx.coordinatorlayout.widget.CoordinatorLayout.c
        public final boolean h(CoordinatorLayout coordinatorLayout, View view, int i10) {
            BottomAppBar bottomAppBar = (BottomAppBar) view;
            this.f11419m = new WeakReference<>(bottomAppBar);
            int i11 = BottomAppBar.f11409i0;
            View viewZ = bottomAppBar.z();
            if (viewZ == null || viewZ.isLaidOut()) {
                coordinatorLayout.q(i10, bottomAppBar);
                super.h(coordinatorLayout, bottomAppBar, i10);
                return false;
            }
            CoordinatorLayout.f fVar = (CoordinatorLayout.f) viewZ.getLayoutParams();
            fVar.f2525d = 17;
            int i12 = bottomAppBar.f11412c0;
            if (i12 == 1) {
                fVar.f2525d = 49;
            }
            if (i12 == 0) {
                fVar.f2525d |= 80;
            }
            this.f11420n = ((ViewGroup.MarginLayoutParams) ((CoordinatorLayout.f) viewZ.getLayoutParams())).bottomMargin;
            if (viewZ instanceof FloatingActionButton) {
                FloatingActionButton floatingActionButton = (FloatingActionButton) viewZ;
                if (floatingActionButton.getShowMotionSpec() == null) {
                    floatingActionButton.setShowMotionSpecResource(R.animator.mtrl_fab_show_motion_spec);
                }
                if (floatingActionButton.getHideMotionSpec() == null) {
                    floatingActionButton.setHideMotionSpecResource(R.animator.mtrl_fab_hide_motion_spec);
                }
                floatingActionButton.b();
                floatingActionButton.c(new c(bottomAppBar));
                floatingActionButton.d();
            }
            viewZ.addOnLayoutChangeListener(this.f11421o);
            bottomAppBar.D();
            throw null;
        }

        @Override // com.google.android.material.behavior.HideBottomViewOnScrollBehavior, androidx.coordinatorlayout.widget.CoordinatorLayout.c
        public final boolean p(CoordinatorLayout coordinatorLayout, View view, View view2, View view3, int i10, int i11) {
            BottomAppBar bottomAppBar = (BottomAppBar) view;
            return bottomAppBar.getHideOnScroll() && super.p(coordinatorLayout, bottomAppBar, view2, view3, i10, i11);
        }
    }

    public static class SavedState extends AbsSavedState {
        public static final Parcelable.Creator<SavedState> CREATOR = new a();

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f11423c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public boolean f11424d;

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
            this.f11423c = parcel.readInt();
            this.f11424d = parcel.readInt() != 0;
        }

        @Override // androidx.customview.view.AbsSavedState, android.os.Parcelable
        public final void writeToParcel(Parcel parcel, int i10) {
            super.writeToParcel(parcel, i10);
            parcel.writeInt(this.f11423c);
            parcel.writeInt(this.f11424d ? 1 : 0);
        }
    }

    public class a implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ ActionMenuView f11425a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ int f11426b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ boolean f11427c;

        public a(ActionMenuView actionMenuView, int i10, boolean z10) {
            this.f11425a = actionMenuView;
            this.f11426b = i10;
            this.f11427c = z10;
        }

        @Override // java.lang.Runnable
        public final void run() {
            int i10 = this.f11426b;
            boolean z10 = this.f11427c;
            BottomAppBar bottomAppBar = BottomAppBar.this;
            ActionMenuView actionMenuView = this.f11425a;
            actionMenuView.setTranslationX(bottomAppBar.A(actionMenuView, i10, z10));
        }
    }

    private ActionMenuView getActionMenuView() {
        for (int i10 = 0; i10 < getChildCount(); i10++) {
            View childAt = getChildAt(i10);
            if (childAt instanceof ActionMenuView) {
                return (ActionMenuView) childAt;
            }
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int getBottomInset() {
        return 0;
    }

    private int getFabAlignmentAnimationDuration() {
        return f9.c.c(getContext(), R.attr.motionDurationLong2, 300);
    }

    private float getFabTranslationX() {
        return B(this.f11410a0);
    }

    private float getFabTranslationY() {
        if (this.f11412c0 == 1) {
            return -getTopEdgeTreatment().f32125c;
        }
        View viewZ = z();
        return viewZ != null ? (-((getMeasuredHeight() + getBottomInset()) - viewZ.getMeasuredHeight())) / 2 : 0;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int getLeftInset() {
        return 0;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int getRightInset() {
        return 0;
    }

    private r8.c getTopEdgeTreatment() {
        throw null;
    }

    public final int A(ActionMenuView actionMenuView, int i10, boolean z10) {
        int i11 = 0;
        if (this.f11414e0 != 1 && (i10 != 1 || !z10)) {
            return 0;
        }
        boolean z11 = getLayoutDirection() == 1;
        int measuredWidth = z11 ? getMeasuredWidth() : 0;
        for (int i12 = 0; i12 < getChildCount(); i12++) {
            View childAt = getChildAt(i12);
            if ((childAt.getLayoutParams() instanceof Toolbar.g) && (((Toolbar.g) childAt.getLayoutParams()).f1362a & 8388615) == 8388611) {
                measuredWidth = z11 ? Math.min(measuredWidth, childAt.getLeft()) : Math.max(measuredWidth, childAt.getRight());
            }
        }
        int right = z11 ? actionMenuView.getRight() : actionMenuView.getLeft();
        if (getNavigationIcon() == null) {
            int dimensionPixelOffset = getResources().getDimensionPixelOffset(R.dimen.m3_bottomappbar_horizontal_padding);
            if (!z11) {
                dimensionPixelOffset = -dimensionPixelOffset;
            }
            i11 = dimensionPixelOffset;
        }
        return measuredWidth - (right + i11);
    }

    public final float B(int i10) {
        int measuredWidth = 0;
        boolean z10 = getLayoutDirection() == 1;
        if (i10 != 1) {
            return 0.0f;
        }
        View viewZ = z();
        if (this.f11413d0 != -1 && viewZ != null) {
            measuredWidth = this.f11413d0 + (viewZ.getMeasuredWidth() / 2);
        }
        return ((getMeasuredWidth() / 2) - measuredWidth) * (z10 ? -1 : 1);
    }

    public final boolean C() {
        View viewZ = z();
        FloatingActionButton floatingActionButton = viewZ instanceof FloatingActionButton ? (FloatingActionButton) viewZ : null;
        return floatingActionButton != null && floatingActionButton.h();
    }

    public final void D() {
        r8.c topEdgeTreatment = getTopEdgeTreatment();
        getFabTranslationX();
        topEdgeTreatment.getClass();
        if (this.f11416g0 && C()) {
            int i10 = this.f11412c0;
        }
        throw null;
    }

    public final void E(ActionMenuView actionMenuView, int i10, boolean z10, boolean z11) {
        a aVar = new a(actionMenuView, i10, z10);
        if (z11) {
            actionMenuView.post(aVar);
        } else {
            aVar.run();
        }
    }

    public ColorStateList getBackgroundTint() {
        throw null;
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.b
    public Behavior getBehavior() {
        if (this.f11417h0 == null) {
            this.f11417h0 = new Behavior();
        }
        return this.f11417h0;
    }

    public float getCradleVerticalOffset() {
        return getTopEdgeTreatment().f32125c;
    }

    public int getFabAlignmentMode() {
        return this.f11410a0;
    }

    public int getFabAlignmentModeEndMargin() {
        return this.f11413d0;
    }

    public int getFabAnchorMode() {
        return this.f11412c0;
    }

    public int getFabAnimationMode() {
        return this.f11411b0;
    }

    public float getFabCradleMargin() {
        return getTopEdgeTreatment().f32124b;
    }

    public float getFabCradleRoundedCornerRadius() {
        return getTopEdgeTreatment().f32123a;
    }

    public boolean getHideOnScroll() {
        return this.f11415f0;
    }

    public int getMenuAlignmentMode() {
        return this.f11414e0;
    }

    @Override // androidx.appcompat.widget.Toolbar, android.view.ViewGroup, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        b.o(this, null);
        throw null;
    }

    @Override // androidx.appcompat.widget.Toolbar, android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z10, int i10, int i11, int i12, int i13) {
        super.onLayout(z10, i10, i11, i12, i13);
        if (z10) {
            AnimatorSet animatorSet = this.W;
            if (animatorSet != null) {
                animatorSet.cancel();
            }
            AnimatorSet animatorSet2 = this.V;
            if (animatorSet2 != null) {
                animatorSet2.cancel();
            }
            D();
            throw null;
        }
        ActionMenuView actionMenuView = getActionMenuView();
        if (actionMenuView == null || this.W != null) {
            return;
        }
        actionMenuView.setAlpha(1.0f);
        if (C()) {
            E(actionMenuView, this.f11410a0, this.f11416g0, false);
        } else {
            E(actionMenuView, 0, false, false);
        }
    }

    @Override // androidx.appcompat.widget.Toolbar, android.view.View
    public final void onRestoreInstanceState(Parcelable parcelable) {
        if (!(parcelable instanceof SavedState)) {
            super.onRestoreInstanceState(parcelable);
            return;
        }
        SavedState savedState = (SavedState) parcelable;
        super.onRestoreInstanceState(savedState.f2622a);
        this.f11410a0 = savedState.f11423c;
        this.f11416g0 = savedState.f11424d;
    }

    @Override // androidx.appcompat.widget.Toolbar, android.view.View
    public final Parcelable onSaveInstanceState() {
        SavedState savedState = new SavedState(super.onSaveInstanceState());
        savedState.f11423c = this.f11410a0;
        savedState.f11424d = this.f11416g0;
        return savedState;
    }

    public void setBackgroundTint(ColorStateList colorStateList) {
        throw null;
    }

    public void setCradleVerticalOffset(float f10) {
        if (f10 != getCradleVerticalOffset()) {
            r8.c topEdgeTreatment = getTopEdgeTreatment();
            if (f10 >= 0.0f) {
                topEdgeTreatment.f32125c = f10;
                throw null;
            }
            topEdgeTreatment.getClass();
            throw new IllegalArgumentException("cradleVerticalOffset must be positive.");
        }
    }

    @Override // android.view.View
    public void setElevation(float f10) {
        throw null;
    }

    public void setFabAlignmentMode(int i10) {
        int i11;
        boolean z10 = this.f11416g0;
        if (isLaidOut()) {
            AnimatorSet animatorSet = this.W;
            if (animatorSet != null) {
                animatorSet.cancel();
            }
            ArrayList arrayList = new ArrayList();
            if (C()) {
                i11 = i10;
            } else {
                z10 = false;
                i11 = 0;
            }
            ActionMenuView actionMenuView = getActionMenuView();
            if (actionMenuView != null) {
                float fabAlignmentAnimationDuration = getFabAlignmentAnimationDuration();
                ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(actionMenuView, "alpha", 1.0f);
                objectAnimatorOfFloat.setDuration((long) (0.8f * fabAlignmentAnimationDuration));
                if (Math.abs(actionMenuView.getTranslationX() - A(actionMenuView, i11, z10)) > 1.0f) {
                    ObjectAnimator objectAnimatorOfFloat2 = ObjectAnimator.ofFloat(actionMenuView, "alpha", 0.0f);
                    objectAnimatorOfFloat2.setDuration((long) (fabAlignmentAnimationDuration * 0.2f));
                    objectAnimatorOfFloat2.addListener(new r8.b(this, actionMenuView, i11, z10));
                    AnimatorSet animatorSet2 = new AnimatorSet();
                    animatorSet2.playSequentially(objectAnimatorOfFloat2, objectAnimatorOfFloat);
                    arrayList.add(animatorSet2);
                } else if (actionMenuView.getAlpha() < 1.0f) {
                    arrayList.add(objectAnimatorOfFloat);
                }
            }
            AnimatorSet animatorSet3 = new AnimatorSet();
            animatorSet3.playTogether(arrayList);
            this.W = animatorSet3;
            animatorSet3.addListener(new n9.a(this));
            this.W.start();
        }
        if (this.f11410a0 != i10 && isLaidOut()) {
            AnimatorSet animatorSet4 = this.V;
            if (animatorSet4 != null) {
                animatorSet4.cancel();
            }
            ArrayList arrayList2 = new ArrayList();
            if (this.f11411b0 == 1) {
                View viewZ = z();
                ObjectAnimator objectAnimatorOfFloat3 = ObjectAnimator.ofFloat(viewZ instanceof FloatingActionButton ? (FloatingActionButton) viewZ : null, "translationX", B(i10));
                objectAnimatorOfFloat3.setDuration(getFabAlignmentAnimationDuration());
                arrayList2.add(objectAnimatorOfFloat3);
            } else {
                View viewZ2 = z();
                FloatingActionButton floatingActionButton = viewZ2 instanceof FloatingActionButton ? (FloatingActionButton) viewZ2 : null;
                if (floatingActionButton != null && !floatingActionButton.g()) {
                    floatingActionButton.f(new r8.a(this, i10), true);
                }
            }
            AnimatorSet animatorSet5 = new AnimatorSet();
            animatorSet5.playTogether(arrayList2);
            animatorSet5.setInterpolator(f9.c.d(getContext(), R.attr.motionEasingEmphasizedInterpolator, o8.a.f29732a));
            this.V = animatorSet5;
            animatorSet5.addListener(new o(this, 1));
            this.V.start();
        }
        this.f11410a0 = i10;
    }

    public void setFabAlignmentModeEndMargin(int i10) {
        if (this.f11413d0 == i10) {
            return;
        }
        this.f11413d0 = i10;
        D();
        throw null;
    }

    public void setFabAnchorMode(int i10) {
        this.f11412c0 = i10;
        D();
        throw null;
    }

    public void setFabAnimationMode(int i10) {
        this.f11411b0 = i10;
    }

    public void setFabCornerSize(float f10) {
        if (f10 == getTopEdgeTreatment().f32126d) {
            return;
        }
        getTopEdgeTreatment().f32126d = f10;
        throw null;
    }

    public void setFabCradleMargin(float f10) {
        if (f10 == getFabCradleMargin()) {
            return;
        }
        getTopEdgeTreatment().f32124b = f10;
        throw null;
    }

    public void setFabCradleRoundedCornerRadius(float f10) {
        if (f10 == getFabCradleRoundedCornerRadius()) {
            return;
        }
        getTopEdgeTreatment().f32123a = f10;
        throw null;
    }

    public void setHideOnScroll(boolean z10) {
        this.f11415f0 = z10;
    }

    public void setMenuAlignmentMode(int i10) {
        if (this.f11414e0 != i10) {
            this.f11414e0 = i10;
            ActionMenuView actionMenuView = getActionMenuView();
            if (actionMenuView != null) {
                E(actionMenuView, this.f11410a0, C(), false);
            }
        }
    }

    @Override // androidx.appcompat.widget.Toolbar
    public void setNavigationIcon(Drawable drawable) {
        if (drawable != null && this.U != null) {
            drawable = m0.a.g(drawable.mutate());
            drawable.setTint(this.U.intValue());
        }
        super.setNavigationIcon(drawable);
    }

    public void setNavigationIconTint(int i10) {
        this.U = Integer.valueOf(i10);
        Drawable navigationIcon = getNavigationIcon();
        if (navigationIcon != null) {
            setNavigationIcon(navigationIcon);
        }
    }

    @Override // androidx.appcompat.widget.Toolbar
    public void setSubtitle(CharSequence charSequence) {
    }

    @Override // androidx.appcompat.widget.Toolbar
    public void setTitle(CharSequence charSequence) {
    }

    public final View z() {
        if (!(getParent() instanceof CoordinatorLayout)) {
            return null;
        }
        CoordinatorLayout coordinatorLayout = (CoordinatorLayout) getParent();
        List list = (List) coordinatorLayout.f2502b.f22631b.get(this);
        ArrayList arrayList = coordinatorLayout.f2504d;
        arrayList.clear();
        if (list != null) {
            arrayList.addAll(list);
        }
        int size = arrayList.size();
        int i10 = 0;
        while (i10 < size) {
            Object obj = arrayList.get(i10);
            i10++;
            View view = (View) obj;
            if ((view instanceof FloatingActionButton) || (view instanceof ExtendedFloatingActionButton)) {
                return view;
            }
        }
        return null;
    }
}
