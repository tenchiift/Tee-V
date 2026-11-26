package com.google.android.exoplayer2.video.spherical;

import android.content.Context;
import android.graphics.PointF;
import android.opengl.Matrix;
import android.view.GestureDetector;
import android.view.MotionEvent;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class b extends GestureDetector.SimpleOnGestureListener implements View.OnTouchListener, a.InterfaceC0090a {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final SphericalGLSurfaceView.a f10315c;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final GestureDetector f10317e;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final PointF f10313a = new PointF();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final PointF f10314b = new PointF();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final float f10316d = 25.0f;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public volatile float f10318f = 3.1415927f;

    public b(Context context, SphericalGLSurfaceView.a aVar) {
        this.f10315c = aVar;
        this.f10317e = new GestureDetector(context, this);
    }

    @Override // com.google.android.exoplayer2.video.spherical.a.InterfaceC0090a
    public final void a(float[] fArr, float f10) {
        this.f10318f = -f10;
    }

    @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
    public final boolean onDown(MotionEvent motionEvent) {
        this.f10313a.set(motionEvent.getX(), motionEvent.getY());
        return true;
    }

    @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
    public final boolean onScroll(MotionEvent motionEvent, MotionEvent motionEvent2, float f10, float f11) {
        float x2 = (motionEvent2.getX() - this.f10313a.x) / this.f10316d;
        float y8 = motionEvent2.getY();
        PointF pointF = this.f10313a;
        float f12 = (y8 - pointF.y) / this.f10316d;
        pointF.set(motionEvent2.getX(), motionEvent2.getY());
        double d10 = this.f10318f;
        float fCos = (float) Math.cos(d10);
        float fSin = (float) Math.sin(d10);
        PointF pointF2 = this.f10314b;
        pointF2.x -= (fCos * x2) - (fSin * f12);
        float f13 = (fCos * f12) + (fSin * x2) + pointF2.y;
        pointF2.y = f13;
        pointF2.y = Math.max(-45.0f, Math.min(45.0f, f13));
        SphericalGLSurfaceView.a aVar = this.f10315c;
        PointF pointF3 = this.f10314b;
        synchronized (aVar) {
            float f14 = pointF3.y;
            aVar.f10302g = f14;
            Matrix.setRotateM(aVar.f10300e, 0, -f14, (float) Math.cos(aVar.f10303h), (float) Math.sin(aVar.f10303h), 0.0f);
            Matrix.setRotateM(aVar.f10301f, 0, -pointF3.x, 0.0f, 1.0f, 0.0f);
        }
        return true;
    }

    @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
    public final boolean onSingleTapUp(MotionEvent motionEvent) {
        return SphericalGLSurfaceView.this.performClick();
    }

    @Override // android.view.View.OnTouchListener
    public final boolean onTouch(View view, MotionEvent motionEvent) {
        return this.f10317e.onTouchEvent(motionEvent);
    }
}
