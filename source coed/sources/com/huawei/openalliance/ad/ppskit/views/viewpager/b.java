package com.huawei.openalliance.ad.ppskit.views.viewpager;

import android.os.Bundle;
import android.view.View;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityNodeInfo;

/* JADX INFO: loaded from: classes3.dex */
class b extends View.AccessibilityDelegate {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private PPSGalleryView f19800a;

    public b(PPSGalleryView pPSGalleryView) {
        this.f19800a = pPSGalleryView;
    }

    private boolean a() {
        e eVar = this.f19800a.f19778b;
        return eVar != null && eVar.a() > 1;
    }

    @Override // android.view.View.AccessibilityDelegate
    public void onInitializeAccessibilityEvent(View view, AccessibilityEvent accessibilityEvent) {
        e eVar;
        super.onInitializeAccessibilityEvent(view, accessibilityEvent);
        accessibilityEvent.setClassName(PPSGalleryView.class.getName());
        accessibilityEvent.setScrollable(a());
        if (accessibilityEvent.getEventType() != 4096 || (eVar = this.f19800a.f19778b) == null) {
            return;
        }
        accessibilityEvent.setItemCount(eVar.a());
        accessibilityEvent.setFromIndex(this.f19800a.f19771a);
        accessibilityEvent.setToIndex(this.f19800a.f19771a);
    }

    @Override // android.view.View.AccessibilityDelegate
    public void onInitializeAccessibilityNodeInfo(View view, AccessibilityNodeInfo accessibilityNodeInfo) {
        super.onInitializeAccessibilityNodeInfo(view, accessibilityNodeInfo);
        accessibilityNodeInfo.setClassName(PPSGalleryView.class.getName());
        accessibilityNodeInfo.setScrollable(a());
        if (this.f19800a.canScrollHorizontally(1)) {
            accessibilityNodeInfo.addAction(4096);
        }
        if (this.f19800a.canScrollHorizontally(-1)) {
            accessibilityNodeInfo.addAction(8192);
        }
    }

    @Override // android.view.View.AccessibilityDelegate
    public boolean performAccessibilityAction(View view, int i10, Bundle bundle) {
        PPSGalleryView pPSGalleryView;
        int i11;
        if (super.performAccessibilityAction(view, i10, bundle)) {
            return true;
        }
        if (i10 != 4096) {
            if (i10 != 8192 || !this.f19800a.canScrollHorizontally(-1)) {
                return false;
            }
            pPSGalleryView = this.f19800a;
            i11 = pPSGalleryView.f19771a - 1;
        } else {
            if (!this.f19800a.canScrollHorizontally(1)) {
                return false;
            }
            pPSGalleryView = this.f19800a;
            i11 = pPSGalleryView.f19771a + 1;
        }
        pPSGalleryView.setCurrentItem(i11);
        return true;
    }
}
