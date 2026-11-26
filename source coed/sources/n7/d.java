package n7;

import android.annotation.TargetApi;
import android.os.Bundle;
import android.view.View;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.SeekBar;
import cd.h0;
import com.google.android.gms.cast.framework.media.widget.CastSeekBar;

/* JADX INFO: loaded from: classes.dex */
public final class d extends View.AccessibilityDelegate {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ CastSeekBar f28918a;

    public /* synthetic */ d(CastSeekBar castSeekBar) {
        this.f28918a = castSeekBar;
    }

    @Override // android.view.View.AccessibilityDelegate
    public final void onInitializeAccessibilityEvent(View view, AccessibilityEvent accessibilityEvent) {
        super.onInitializeAccessibilityEvent(view, accessibilityEvent);
        accessibilityEvent.setClassName(SeekBar.class.getName());
        CastSeekBar castSeekBar = this.f28918a;
        accessibilityEvent.setItemCount(castSeekBar.f10595a.f28913b);
        accessibilityEvent.setCurrentItemIndex(castSeekBar.getProgress());
    }

    @Override // android.view.View.AccessibilityDelegate
    @TargetApi(16)
    public final void onInitializeAccessibilityNodeInfo(View view, AccessibilityNodeInfo accessibilityNodeInfo) {
        super.onInitializeAccessibilityNodeInfo(view, accessibilityNodeInfo);
        accessibilityNodeInfo.setClassName(SeekBar.class.getName());
        if (view.isEnabled()) {
            accessibilityNodeInfo.addAction(4096);
            accessibilityNodeInfo.addAction(8192);
        }
    }

    @Override // android.view.View.AccessibilityDelegate
    @TargetApi(16)
    public final boolean performAccessibilityAction(View view, int i10, Bundle bundle) {
        if (view.isEnabled()) {
            if (super.performAccessibilityAction(view, i10, bundle)) {
                return true;
            }
            if (i10 == 4096 || i10 == 8192) {
                int i11 = CastSeekBar.f10594t;
                CastSeekBar castSeekBar = this.f28918a;
                castSeekBar.e();
                int i12 = castSeekBar.f10595a.f28913b / 20;
                if (i10 == 8192) {
                    i12 = -i12;
                }
                castSeekBar.d(castSeekBar.getProgress() + i12);
                castSeekBar.f10596b = false;
                h0 h0Var = castSeekBar.f10600f;
                if (h0Var != null) {
                    h0Var.b(castSeekBar);
                }
            }
        }
        return false;
    }
}
