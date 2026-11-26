package d7;

import android.graphics.SurfaceTexture;
import android.opengl.EGLContext;
import android.opengl.EGLDisplay;
import android.opengl.EGLSurface;
import android.os.Handler;

/* JADX INFO: loaded from: classes.dex */
public final class g implements SurfaceTexture.OnFrameAvailableListener, Runnable {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final int[] f21494g = {12352, 4, 12324, 8, 12323, 8, 12322, 8, 12321, 8, 12325, 0, 12327, 12344, 12339, 4, 12344};

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Handler f21495a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int[] f21496b = new int[1];

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public EGLDisplay f21497c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public EGLContext f21498d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public EGLSurface f21499e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public SurfaceTexture f21500f;

    public static final class a extends RuntimeException {
    }

    public g(Handler handler) {
        this.f21495a = handler;
    }

    @Override // android.graphics.SurfaceTexture.OnFrameAvailableListener
    public final void onFrameAvailable(SurfaceTexture surfaceTexture) {
        this.f21495a.post(this);
    }

    @Override // java.lang.Runnable
    public final void run() {
        SurfaceTexture surfaceTexture = this.f21500f;
        if (surfaceTexture != null) {
            try {
                surfaceTexture.updateTexImage();
            } catch (RuntimeException unused) {
            }
        }
    }
}
