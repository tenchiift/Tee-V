package com.google.android.material.timepicker;

import android.os.Bundle;
import android.os.SystemClock;
import android.view.MotionEvent;
import android.view.View;
import android.view.accessibility.AccessibilityNodeInfo;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class b extends t0.a {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ ClockFaceView f12299d;

    public b(ClockFaceView clockFaceView) {
        this.f12299d = clockFaceView;
    }

    @Override // t0.a
    public final void d(View view, u0.b bVar) {
        AccessibilityNodeInfo accessibilityNodeInfo = bVar.f34539a;
        this.f33862a.onInitializeAccessibilityNodeInfo(view, accessibilityNodeInfo);
        int iIntValue = ((Integer) view.getTag(R.id.material_value_index)).intValue();
        if (iIntValue > 0) {
            bVar.t(this.f12299d.f12276x.get(iIntValue - 1));
        }
        bVar.l(u0.b.g.a(0, 1, iIntValue, 1, view.isSelected()));
        accessibilityNodeInfo.setClickable(true);
        bVar.b(u0.b.a.f34541e);
    }

    @Override // t0.a
    public final boolean g(View view, int i10, Bundle bundle) {
        if (i10 != 16) {
            return super.g(view, i10, bundle);
        }
        long jUptimeMillis = SystemClock.uptimeMillis();
        ClockFaceView clockFaceView = this.f12299d;
        view.getHitRect(clockFaceView.u);
        float fCenterX = clockFaceView.u.centerX();
        float fCenterY = clockFaceView.u.centerY();
        clockFaceView.f12273t.onTouchEvent(MotionEvent.obtain(jUptimeMillis, jUptimeMillis, 0, fCenterX, fCenterY, 0));
        clockFaceView.f12273t.onTouchEvent(MotionEvent.obtain(jUptimeMillis, jUptimeMillis, 1, fCenterX, fCenterY, 0));
        return true;
    }
}
