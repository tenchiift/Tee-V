package com.google.android.material.carousel;

import android.annotation.SuppressLint;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.graphics.RectF;
import android.view.MotionEvent;
import android.view.View;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.FrameLayout;
import androidx.appcompat.widget.i;
import androidx.appcompat.widget.y;
import l9.k;
import l9.o;
import u8.h;
import u8.j;

/* JADX INFO: loaded from: classes.dex */
public class MaskableFrameLayout extends FrameLayout implements h, o {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final /* synthetic */ int f11537c = 0;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public float f11538a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public k f11539b;

    public final void a() {
        if (this.f11538a != -1.0f) {
            float fB = o8.a.b(0.0f, getWidth() / 2.0f, 0.0f, 1.0f, this.f11538a);
            setMaskRectF(new RectF(fB, 0.0f, getWidth() - fB, getHeight()));
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void dispatchDraw(Canvas canvas) {
        throw null;
    }

    @Override // android.view.View
    public final void getFocusedRect(Rect rect) {
        throw null;
    }

    public RectF getMaskRectF() {
        return null;
    }

    @Deprecated
    public float getMaskXPercentage() {
        return this.f11538a;
    }

    public k getShapeAppearanceModel() {
        return this.f11539b;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onDetachedFromWindow() {
        throw null;
    }

    @Override // android.view.View
    public final boolean onHoverEvent(MotionEvent motionEvent) {
        motionEvent.getAction();
        throw null;
    }

    @Override // android.view.View
    public final void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo accessibilityNodeInfo) {
        super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
        accessibilityNodeInfo.getBoundsInScreen(null);
        if (getX() <= 0.0f && getY() <= 0.0f) {
            throw null;
        }
        throw null;
    }

    @Override // android.view.ViewGroup
    public final boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        throw null;
    }

    @Override // android.view.View
    public final void onSizeChanged(int i10, int i11, int i12, int i13) {
        super.onSizeChanged(i10, i11, i12, i13);
        if (this.f11538a != -1.0f) {
            a();
        }
    }

    @Override // android.view.View
    @SuppressLint({"ClickableViewAccessibility"})
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        throw null;
    }

    public void setForceCompatClipping(boolean z10) {
        throw null;
    }

    @Override // u8.h
    public void setMaskRectF(RectF rectF) {
        throw null;
    }

    @Deprecated
    public void setMaskXPercentage(float f10) {
        float fG = i.g(f10, 0.0f, 1.0f);
        if (this.f11538a != fG) {
            this.f11538a = fG;
            a();
        }
    }

    @Override // android.view.View
    public void setOnHoverListener(View.OnHoverListener onHoverListener) {
    }

    public void setOnMaskChangedListener(j jVar) {
    }

    @Override // l9.o
    public void setShapeAppearanceModel(k kVar) {
        this.f11539b = kVar.h(new y(17));
        throw null;
    }
}
