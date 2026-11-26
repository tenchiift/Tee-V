package com.google.android.material.floatingtoolbar;

import android.graphics.Rect;
import android.util.Log;
import android.view.ViewGroup;
import android.widget.FrameLayout;

/* JADX INFO: loaded from: classes.dex */
public class FloatingToolbarLayout extends FrameLayout {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public Rect f11797a;

    @Override // android.view.View
    public void setLayoutParams(ViewGroup.LayoutParams layoutParams) {
        super.setLayoutParams(layoutParams);
        if (!(layoutParams instanceof ViewGroup.MarginLayoutParams)) {
            this.f11797a = null;
            return;
        }
        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) layoutParams;
        this.f11797a = new Rect(marginLayoutParams.leftMargin, marginLayoutParams.topMargin, marginLayoutParams.rightMargin, marginLayoutParams.bottomMargin);
        ViewGroup.LayoutParams layoutParams2 = getLayoutParams();
        Rect rect = this.f11797a;
        if (rect == null) {
            Log.w("FloatingToolbarLayout", "Unable to update margins because original view margins are not set");
            return;
        }
        int i10 = rect.left;
        int i11 = rect.right;
        int i12 = rect.top;
        int i13 = rect.bottom;
        ViewGroup.MarginLayoutParams marginLayoutParams2 = (ViewGroup.MarginLayoutParams) layoutParams2;
        if (marginLayoutParams2.bottomMargin == i13 && marginLayoutParams2.leftMargin == i10 && marginLayoutParams2.rightMargin == i11 && marginLayoutParams2.topMargin == i12) {
            return;
        }
        marginLayoutParams2.bottomMargin = i13;
        marginLayoutParams2.leftMargin = i10;
        marginLayoutParams2.rightMargin = i11;
        marginLayoutParams2.topMargin = i12;
        requestLayout();
    }
}
