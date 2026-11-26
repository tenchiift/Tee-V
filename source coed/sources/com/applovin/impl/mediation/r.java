package com.applovin.impl.mediation;

import android.content.Context;
import android.graphics.SurfaceTexture;
import android.view.Surface;
import com.applovin.impl.e3;
import com.applovin.impl.o3;
import com.google.android.exoplayer2.video.spherical.SphericalGLSurfaceView;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class r implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f7598a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f7599b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f7600c;

    public /* synthetic */ r(int i10, Object obj, Object obj2) {
        this.f7598a = i10;
        this.f7599b = obj;
        this.f7600c = obj2;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f7598a) {
            case 0:
                ((c) this.f7599b).a((e3) this.f7600c);
                break;
            case 1:
                ((o3) this.f7599b).a((Context) this.f7600c);
                break;
            default:
                SphericalGLSurfaceView sphericalGLSurfaceView = (SphericalGLSurfaceView) this.f7599b;
                SurfaceTexture surfaceTexture = (SurfaceTexture) this.f7600c;
                SurfaceTexture surfaceTexture2 = sphericalGLSurfaceView.f10292g;
                Surface surface = sphericalGLSurfaceView.f10293h;
                Surface surface2 = new Surface(surfaceTexture);
                sphericalGLSurfaceView.f10292g = surfaceTexture;
                sphericalGLSurfaceView.f10293h = surface2;
                Iterator<SphericalGLSurfaceView.b> it = sphericalGLSurfaceView.f10286a.iterator();
                while (it.hasNext()) {
                    it.next().b(surface2);
                }
                if (surfaceTexture2 != null) {
                    surfaceTexture2.release();
                }
                if (surface != null) {
                    surface.release();
                }
                break;
        }
    }
}
