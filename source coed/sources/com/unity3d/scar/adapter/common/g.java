package com.unity3d.scar.adapter.common;

import android.app.Activity;
import com.google.android.gms.cast.framework.media.widget.CastSeekBar;

/* JADX INFO: loaded from: classes3.dex */
public final class g implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f21201a = 1;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f21202b;

    public g(h hVar, Activity activity) {
        this.f21202b = hVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f21201a) {
            case 0:
                ((h) this.f21202b).f21205c.show();
                break;
            default:
                ((CastSeekBar) this.f21202b).sendAccessibilityEvent(4);
                break;
        }
    }
}
