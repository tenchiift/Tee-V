package com.unity3d.ads.adplayer;

import android.view.GestureDetector;
import android.view.MotionEvent;
import android.view.View;

/* JADX INFO: loaded from: classes3.dex */
public final /* synthetic */ class a implements View.OnTouchListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f21167a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f21168b;

    public /* synthetic */ a(Object obj, int i10) {
        this.f21167a = i10;
        this.f21168b = obj;
    }

    @Override // android.view.View.OnTouchListener
    public final boolean onTouch(View view, MotionEvent motionEvent) {
        switch (this.f21167a) {
            case 0:
                return AndroidWebViewContainer._init_$lambda$1((AndroidWebViewContainer) this.f21168b, view, motionEvent);
            default:
                ((GestureDetector) this.f21168b).onTouchEvent(motionEvent);
                return true;
        }
    }
}
