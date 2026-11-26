package com.huawei.openalliance.ad.ppskit.views.viewpager;

import android.graphics.Rect;
import android.view.View;
import android.view.WindowInsets;

/* JADX INFO: loaded from: classes3.dex */
class c implements View.OnApplyWindowInsetsListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Rect f19801a = new Rect();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private PPSGalleryView f19802b;

    public c(PPSGalleryView pPSGalleryView) {
        this.f19802b = pPSGalleryView;
    }

    @Override // android.view.View.OnApplyWindowInsetsListener
    public WindowInsets onApplyWindowInsets(View view, WindowInsets windowInsets) {
        WindowInsets windowInsetsOnApplyWindowInsets = view.onApplyWindowInsets(windowInsets);
        if (windowInsetsOnApplyWindowInsets.isConsumed()) {
            return windowInsetsOnApplyWindowInsets;
        }
        Rect rect = this.f19801a;
        rect.left = windowInsetsOnApplyWindowInsets.getSystemWindowInsetLeft();
        rect.top = windowInsetsOnApplyWindowInsets.getSystemWindowInsetTop();
        rect.right = windowInsetsOnApplyWindowInsets.getSystemWindowInsetRight();
        rect.bottom = windowInsetsOnApplyWindowInsets.getSystemWindowInsetBottom();
        int childCount = this.f19802b.getChildCount();
        for (int i10 = 0; i10 < childCount; i10++) {
            WindowInsets windowInsetsDispatchApplyWindowInsets = this.f19802b.getChildAt(i10).dispatchApplyWindowInsets(windowInsetsOnApplyWindowInsets);
            rect.left = Math.min(windowInsetsDispatchApplyWindowInsets.getSystemWindowInsetLeft(), rect.left);
            rect.top = Math.min(windowInsetsDispatchApplyWindowInsets.getSystemWindowInsetTop(), rect.top);
            rect.right = Math.min(windowInsetsDispatchApplyWindowInsets.getSystemWindowInsetRight(), rect.right);
            rect.bottom = Math.min(windowInsetsDispatchApplyWindowInsets.getSystemWindowInsetBottom(), rect.bottom);
        }
        return windowInsetsOnApplyWindowInsets.replaceSystemWindowInsets(rect.left, rect.top, rect.right, rect.bottom);
    }
}
