package com.google.android.exoplayer2.video;

import android.content.Context;
import android.graphics.SurfaceTexture;
import android.opengl.EGL14;
import android.opengl.EGLConfig;
import android.opengl.EGLContext;
import android.opengl.EGLDisplay;
import android.opengl.EGLSurface;
import android.opengl.GLES20;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Message;
import android.view.Surface;
import d7.g;
import d7.j;
import d7.j0;
import d7.p;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public final class DummySurface extends Surface {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static int f10264d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static boolean f10265e;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final boolean f10266a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final a f10267b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f10268c;

    public static class a extends HandlerThread implements Handler.Callback {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public g f10269a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public Handler f10270b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public Error f10271c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public RuntimeException f10272d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public DummySurface f10273e;

        public final void a(int i10) {
            EGLConfig eGLConfig;
            EGLSurface eGLSurfaceEglCreatePbufferSurface;
            this.f10269a.getClass();
            g gVar = this.f10269a;
            int[] iArr = gVar.f21496b;
            EGLDisplay eGLDisplayEglGetDisplay = EGL14.eglGetDisplay(0);
            if (eGLDisplayEglGetDisplay == null) {
                throw new g.a("eglGetDisplay failed");
            }
            int[] iArr2 = new int[2];
            if (!EGL14.eglInitialize(eGLDisplayEglGetDisplay, iArr2, 0, iArr2, 1)) {
                throw new g.a("eglInitialize failed");
            }
            gVar.f21497c = eGLDisplayEglGetDisplay;
            EGLConfig[] eGLConfigArr = new EGLConfig[1];
            int[] iArr3 = new int[1];
            boolean zEglChooseConfig = EGL14.eglChooseConfig(eGLDisplayEglGetDisplay, g.f21494g, 0, eGLConfigArr, 0, 1, iArr3, 0);
            if (!zEglChooseConfig || iArr3[0] <= 0 || (eGLConfig = eGLConfigArr[0]) == null) {
                Object[] objArr = {Boolean.valueOf(zEglChooseConfig), Integer.valueOf(iArr3[0]), eGLConfigArr[0]};
                int i11 = j0.f21513a;
                throw new g.a(String.format(Locale.US, "eglChooseConfig failed: success=%b, numConfigs[0]=%d, configs[0]=%s", objArr));
            }
            EGLContext eGLContextEglCreateContext = EGL14.eglCreateContext(gVar.f21497c, eGLConfig, EGL14.EGL_NO_CONTEXT, i10 == 0 ? new int[]{12440, 2, 12344} : new int[]{12440, 2, 12992, 1, 12344}, 0);
            if (eGLContextEglCreateContext == null) {
                throw new g.a("eglCreateContext failed");
            }
            gVar.f21498d = eGLContextEglCreateContext;
            EGLDisplay eGLDisplay = gVar.f21497c;
            if (i10 == 1) {
                eGLSurfaceEglCreatePbufferSurface = EGL14.EGL_NO_SURFACE;
            } else {
                eGLSurfaceEglCreatePbufferSurface = EGL14.eglCreatePbufferSurface(eGLDisplay, eGLConfig, i10 == 2 ? new int[]{12375, 1, 12374, 1, 12992, 1, 12344} : new int[]{12375, 1, 12374, 1, 12344}, 0);
                if (eGLSurfaceEglCreatePbufferSurface == null) {
                    throw new g.a("eglCreatePbufferSurface failed");
                }
            }
            if (!EGL14.eglMakeCurrent(eGLDisplay, eGLSurfaceEglCreatePbufferSurface, eGLSurfaceEglCreatePbufferSurface, eGLContextEglCreateContext)) {
                throw new g.a("eglMakeCurrent failed");
            }
            gVar.f21499e = eGLSurfaceEglCreatePbufferSurface;
            GLES20.glGenTextures(1, iArr, 0);
            j.c();
            SurfaceTexture surfaceTexture = new SurfaceTexture(iArr[0]);
            gVar.f21500f = surfaceTexture;
            surfaceTexture.setOnFrameAvailableListener(gVar);
            SurfaceTexture surfaceTexture2 = this.f10269a.f21500f;
            surfaceTexture2.getClass();
            this.f10273e = new DummySurface(this, surfaceTexture2, i10 != 0);
        }

        /* JADX WARN: Multi-variable type inference failed */
        public final void b() {
            this.f10269a.getClass();
            g gVar = this.f10269a;
            gVar.f21495a.removeCallbacks(gVar);
            try {
                SurfaceTexture surfaceTexture = gVar.f21500f;
                if (surfaceTexture != null) {
                    surfaceTexture.release();
                    GLES20.glDeleteTextures(1, gVar.f21496b, 0);
                }
            } finally {
                EGLDisplay eGLDisplay = gVar.f21497c;
                if (eGLDisplay != null && !eGLDisplay.equals(EGL14.EGL_NO_DISPLAY)) {
                    EGLDisplay eGLDisplay2 = gVar.f21497c;
                    EGLSurface eGLSurface = EGL14.EGL_NO_SURFACE;
                    EGL14.eglMakeCurrent(eGLDisplay2, eGLSurface, eGLSurface, EGL14.EGL_NO_CONTEXT);
                }
                EGLSurface eGLSurface2 = gVar.f21499e;
                if (eGLSurface2 != null && !eGLSurface2.equals(EGL14.EGL_NO_SURFACE)) {
                    EGL14.eglDestroySurface(gVar.f21497c, gVar.f21499e);
                }
                EGLContext eGLContext = gVar.f21498d;
                if (eGLContext != null) {
                    EGL14.eglDestroyContext(gVar.f21497c, eGLContext);
                }
                if (j0.f21513a >= 19) {
                    EGL14.eglReleaseThread();
                }
                EGLDisplay eGLDisplay3 = gVar.f21497c;
                if (eGLDisplay3 != null && !eGLDisplay3.equals(EGL14.EGL_NO_DISPLAY)) {
                    EGL14.eglTerminate(gVar.f21497c);
                }
                gVar.f21497c = null;
                gVar.f21498d = null;
                gVar.f21499e = null;
                gVar.f21500f = null;
            }
        }

        @Override // android.os.Handler.Callback
        public final boolean handleMessage(Message message) {
            int i10 = message.what;
            try {
                if (i10 == 1) {
                    try {
                        a(message.arg1);
                        synchronized (this) {
                            notify();
                        }
                        return true;
                    } catch (Error e10) {
                        p.c("DummySurface", "Failed to initialize dummy surface", e10);
                        this.f10271c = e10;
                        synchronized (this) {
                            notify();
                        }
                    } catch (RuntimeException e11) {
                        p.c("DummySurface", "Failed to initialize dummy surface", e11);
                        this.f10272d = e11;
                        synchronized (this) {
                            notify();
                        }
                    }
                } else if (i10 == 2) {
                    try {
                        b();
                        quit();
                        return true;
                    } catch (Throwable th2) {
                        try {
                            p.c("DummySurface", "Failed to release dummy surface", th2);
                            return true;
                        } finally {
                            quit();
                        }
                    }
                }
                return true;
            } catch (Throwable th3) {
                synchronized (this) {
                    notify();
                    throw th3;
                }
            }
        }
    }

    public DummySurface(a aVar, SurfaceTexture surfaceTexture, boolean z10) {
        super(surfaceTexture);
        this.f10267b = aVar;
        this.f10266a = z10;
    }

    public static int a(Context context) {
        String strEglQueryString;
        String strEglQueryString2;
        int i10 = j0.f21513a;
        if (i10 >= 24 && ((i10 >= 26 || !("samsung".equals(j0.f21515c) || "XT1650".equals(j0.f21516d))) && ((i10 >= 26 || context.getPackageManager().hasSystemFeature("android.hardware.vr.high_performance")) && (strEglQueryString = EGL14.eglQueryString(EGL14.eglGetDisplay(0), 12373)) != null && strEglQueryString.contains("EGL_EXT_protected_content")))) {
            return (i10 >= 17 && (strEglQueryString2 = EGL14.eglQueryString(EGL14.eglGetDisplay(0), 12373)) != null && strEglQueryString2.contains("EGL_KHR_surfaceless_context")) ? 1 : 2;
        }
        return 0;
    }

    public static synchronized boolean c(Context context) {
        try {
            if (!f10265e) {
                f10264d = a(context);
                f10265e = true;
            }
        } catch (Throwable th2) {
            throw th2;
        }
        return f10264d != 0;
    }

    public static DummySurface e(Context context, boolean z10) {
        boolean z11 = false;
        d7.a.d(!z10 || c(context));
        a aVar = new a("ExoPlayer:DummySurface");
        int i10 = z10 ? f10264d : 0;
        aVar.start();
        Handler handler = new Handler(aVar.getLooper(), aVar);
        aVar.f10270b = handler;
        aVar.f10269a = new g(handler);
        synchronized (aVar) {
            aVar.f10270b.obtainMessage(1, i10, 0).sendToTarget();
            while (aVar.f10273e == null && aVar.f10272d == null && aVar.f10271c == null) {
                try {
                    aVar.wait();
                } catch (InterruptedException unused) {
                    z11 = true;
                }
            }
        }
        if (z11) {
            Thread.currentThread().interrupt();
        }
        RuntimeException runtimeException = aVar.f10272d;
        if (runtimeException != null) {
            throw runtimeException;
        }
        Error error = aVar.f10271c;
        if (error != null) {
            throw error;
        }
        DummySurface dummySurface = aVar.f10273e;
        dummySurface.getClass();
        return dummySurface;
    }

    @Override // android.view.Surface
    public final void release() {
        super.release();
        synchronized (this.f10267b) {
            try {
                if (!this.f10268c) {
                    a aVar = this.f10267b;
                    aVar.f10270b.getClass();
                    aVar.f10270b.sendEmptyMessage(2);
                    this.f10268c = true;
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }
}
