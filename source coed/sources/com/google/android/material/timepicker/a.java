package com.google.android.material.timepicker;

import android.view.ViewTreeObserver;

/* JADX INFO: loaded from: classes.dex */
public final class a implements ViewTreeObserver.OnPreDrawListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ ClockFaceView f12298a;

    public a(ClockFaceView clockFaceView) {
        this.f12298a = clockFaceView;
    }

    @Override // android.view.ViewTreeObserver.OnPreDrawListener
    public final boolean onPreDraw() {
        ClockFaceView clockFaceView = this.f12298a;
        if (!clockFaceView.isShown()) {
            return true;
        }
        clockFaceView.getViewTreeObserver().removeOnPreDrawListener(this);
        int height = ((clockFaceView.getHeight() / 2) - clockFaceView.f12273t.f12283d) - clockFaceView.B;
        if (height != clockFaceView.f12293r) {
            clockFaceView.f12293r = height;
            clockFaceView.l();
            ClockHandView clockHandView = clockFaceView.f12273t;
            clockHandView.f12290l = clockFaceView.f12293r;
            clockHandView.invalidate();
        }
        return true;
    }
}
