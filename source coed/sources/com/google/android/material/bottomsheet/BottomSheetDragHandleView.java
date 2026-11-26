package com.google.android.material.bottomsheet;

import ah.o2;
import android.annotation.SuppressLint;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityManager;
import androidx.appcompat.widget.AppCompatImageView;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import t0.i0;
import u0.b;

/* JADX INFO: loaded from: classes.dex */
public class BottomSheetDragHandleView extends AppCompatImageView implements AccessibilityManager.AccessibilityStateChangeListener {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final /* synthetic */ int f11475h = 0;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public BottomSheetBehavior<?> f11476d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f11477e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f11478f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f11479g;

    private void setBottomSheetBehavior(BottomSheetBehavior<?> bottomSheetBehavior) {
        BottomSheetBehavior<?> bottomSheetBehavior2 = this.f11476d;
        if (bottomSheetBehavior2 != null) {
            bottomSheetBehavior2.f11430a0.remove((Object) null);
            this.f11476d.C(null);
            this.f11476d.Y = null;
        }
        this.f11476d = bottomSheetBehavior;
        if (bottomSheetBehavior != null) {
            bottomSheetBehavior.C(this);
            BottomSheetBehavior<?> bottomSheetBehavior3 = this.f11476d;
            bottomSheetBehavior3.getClass();
            bottomSheetBehavior3.Y = new WeakReference<>(this);
            int i10 = this.f11476d.N;
            if (i10 == 4) {
                this.f11477e = true;
            } else if (i10 == 3) {
                this.f11477e = false;
            }
            i0.o(this, b.a.f34541e, new o2(this, 6));
            ArrayList<BottomSheetBehavior.c> arrayList = this.f11476d.f11430a0;
            if (!arrayList.contains(null)) {
                arrayList.add(null);
            }
        }
        setClickable(this.f11476d != null);
    }

    @Override // android.view.accessibility.AccessibilityManager.AccessibilityStateChangeListener
    public final void onAccessibilityStateChanged(boolean z10) {
    }

    @Override // android.widget.ImageView, android.view.View
    public final void onAttachedToWindow() {
        BottomSheetBehavior<?> bottomSheetBehavior;
        super.onAttachedToWindow();
        View view = this;
        while (true) {
            Object parent = view.getParent();
            bottomSheetBehavior = null;
            view = parent instanceof View ? (View) parent : null;
            if (view == null) {
                break;
            }
            ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
            if (layoutParams instanceof CoordinatorLayout.f) {
                CoordinatorLayout.c cVar = ((CoordinatorLayout.f) layoutParams).f2522a;
                if (cVar instanceof BottomSheetBehavior) {
                    bottomSheetBehavior = (BottomSheetBehavior) cVar;
                    break;
                }
            }
        }
        setBottomSheetBehavior(bottomSheetBehavior);
    }

    @Override // android.widget.ImageView, android.view.View
    public final void onDetachedFromWindow() {
        setBottomSheetBehavior(null);
        super.onDetachedFromWindow();
    }

    @Override // android.view.View
    @SuppressLint({"ClickableViewAccessibility"})
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        if (this.f11479g || this.f11478f) {
            return super.onTouchEvent(motionEvent);
        }
        throw null;
    }

    @Override // android.view.View
    public void setOnClickListener(View.OnClickListener onClickListener) {
        this.f11479g = onClickListener != null;
        super.setOnClickListener(onClickListener);
    }

    @Override // android.view.View
    @SuppressLint({"ClickableViewAccessibility"})
    public void setOnTouchListener(View.OnTouchListener onTouchListener) {
        this.f11478f = onTouchListener != null;
        super.setOnTouchListener(onTouchListener);
    }
}
