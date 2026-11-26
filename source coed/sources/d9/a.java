package d9;

import android.view.View;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityNodeInfo;
import com.google.android.material.internal.CheckableImageButton;

/* JADX INFO: loaded from: classes.dex */
public final class a extends t0.a {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ CheckableImageButton f21588d;

    public a(CheckableImageButton checkableImageButton) {
        this.f21588d = checkableImageButton;
    }

    @Override // t0.a
    public final void c(View view, AccessibilityEvent accessibilityEvent) {
        super.c(view, accessibilityEvent);
        accessibilityEvent.setChecked(this.f21588d.f11804d);
    }

    @Override // t0.a
    public final void d(View view, u0.b bVar) {
        AccessibilityNodeInfo accessibilityNodeInfo = bVar.f34539a;
        this.f33862a.onInitializeAccessibilityNodeInfo(view, accessibilityNodeInfo);
        CheckableImageButton checkableImageButton = this.f21588d;
        accessibilityNodeInfo.setCheckable(checkableImageButton.f11805e);
        accessibilityNodeInfo.setChecked(checkableImageButton.f11804d);
    }
}
