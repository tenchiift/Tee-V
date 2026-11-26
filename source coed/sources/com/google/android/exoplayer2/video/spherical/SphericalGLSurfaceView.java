package com.google.android.exoplayer2.video.spherical;

import ab.d;
import android.content.Context;
import android.graphics.SurfaceTexture;
import android.hardware.Sensor;
import android.hardware.SensorManager;
import android.opengl.GLES20;
import android.opengl.GLSurfaceView;
import android.opengl.Matrix;
import android.os.Handler;
import android.os.Looper;
import android.view.Surface;
import android.view.View;
import android.view.WindowManager;
import com.applovin.impl.mediation.r;
import d7.j0;
import f7.h;
import java.util.concurrent.CopyOnWriteArrayList;
import javax.microedition.khronos.egl.EGLConfig;
import javax.microedition.khronos.opengles.GL10;

/* JADX INFO: loaded from: classes.dex */
public final class SphericalGLSurfaceView extends GLSurfaceView {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final CopyOnWriteArrayList<b> f10286a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final SensorManager f10287b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Sensor f10288c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final com.google.android.exoplayer2.video.spherical.a f10289d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Handler f10290e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final h f10291f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public SurfaceTexture f10292g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Surface f10293h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f10294i;
    public boolean j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f10295k;

    public final class a implements GLSurfaceView.Renderer, com.google.android.exoplayer2.video.spherical.a.InterfaceC0090a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final h f10296a;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final float[] f10299d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final float[] f10300e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final float[] f10301f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public float f10302g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public float f10303h;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final float[] f10297b = new float[16];

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final float[] f10298c = new float[16];

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public final float[] f10304i = new float[16];
        public final float[] j = new float[16];

        public a(h hVar) {
            float[] fArr = new float[16];
            this.f10299d = fArr;
            float[] fArr2 = new float[16];
            this.f10300e = fArr2;
            float[] fArr3 = new float[16];
            this.f10301f = fArr3;
            this.f10296a = hVar;
            Matrix.setIdentityM(fArr, 0);
            Matrix.setIdentityM(fArr2, 0);
            Matrix.setIdentityM(fArr3, 0);
            this.f10303h = 3.1415927f;
        }

        @Override // com.google.android.exoplayer2.video.spherical.a.InterfaceC0090a
        public final synchronized void a(float[] fArr, float f10) {
            float[] fArr2 = this.f10299d;
            System.arraycopy(fArr, 0, fArr2, 0, fArr2.length);
            float f11 = -f10;
            this.f10303h = f11;
            Matrix.setRotateM(this.f10300e, 0, -this.f10302g, (float) Math.cos(f11), (float) Math.sin(this.f10303h), 0.0f);
        }

        @Override // android.opengl.GLSurfaceView.Renderer
        public final void onDrawFrame(GL10 gl10) {
            synchronized (this) {
                Matrix.multiplyMM(this.j, 0, this.f10299d, 0, this.f10301f, 0);
                Matrix.multiplyMM(this.f10304i, 0, this.f10300e, 0, this.j, 0);
            }
            Matrix.multiplyMM(this.f10298c, 0, this.f10297b, 0, this.f10304i, 0);
            this.f10296a.d(this.f10298c);
        }

        @Override // android.opengl.GLSurfaceView.Renderer
        public final void onSurfaceChanged(GL10 gl10, int i10, int i11) {
            GLES20.glViewport(0, 0, i10, i11);
            float f10 = i10 / i11;
            Matrix.perspectiveM(this.f10297b, 0, f10 > 1.0f ? (float) (Math.toDegrees(Math.atan(Math.tan(Math.toRadians(45.0d)) / ((double) f10))) * 2.0d) : 90.0f, f10, 0.1f, 100.0f);
        }

        @Override // android.opengl.GLSurfaceView.Renderer
        public final synchronized void onSurfaceCreated(GL10 gl10, EGLConfig eGLConfig) {
            SphericalGLSurfaceView sphericalGLSurfaceView = SphericalGLSurfaceView.this;
            sphericalGLSurfaceView.f10290e.post(new r(2, sphericalGLSurfaceView, this.f10296a.e()));
        }
    }

    public interface b {
        void b(Surface surface);

        void c();
    }

    public SphericalGLSurfaceView(Context context) {
        super(context, null);
        this.f10286a = new CopyOnWriteArrayList<>();
        this.f10290e = new Handler(Looper.getMainLooper());
        Object systemService = context.getSystemService("sensor");
        systemService.getClass();
        SensorManager sensorManager = (SensorManager) systemService;
        this.f10287b = sensorManager;
        Sensor defaultSensor = j0.f21513a >= 18 ? sensorManager.getDefaultSensor(15) : null;
        this.f10288c = defaultSensor == null ? sensorManager.getDefaultSensor(11) : defaultSensor;
        h hVar = new h();
        this.f10291f = hVar;
        a aVar = new a(hVar);
        View.OnTouchListener bVar = new com.google.android.exoplayer2.video.spherical.b(context, aVar);
        WindowManager windowManager = (WindowManager) context.getSystemService("window");
        windowManager.getClass();
        this.f10289d = new com.google.android.exoplayer2.video.spherical.a(windowManager.getDefaultDisplay(), bVar, aVar);
        this.f10294i = true;
        setEGLContextClientVersion(2);
        setRenderer(aVar);
        setOnTouchListener(bVar);
    }

    public final void a() {
        boolean z10 = this.f10294i && this.j;
        Sensor sensor = this.f10288c;
        if (sensor == null || z10 == this.f10295k) {
            return;
        }
        com.google.android.exoplayer2.video.spherical.a aVar = this.f10289d;
        SensorManager sensorManager = this.f10287b;
        if (z10) {
            sensorManager.registerListener(aVar, sensor, 0);
        } else {
            sensorManager.unregisterListener(aVar);
        }
        this.f10295k = z10;
    }

    public f7.a getCameraMotionListener() {
        return this.f10291f;
    }

    public e7.h getVideoFrameMetadataListener() {
        return this.f10291f;
    }

    public Surface getVideoSurface() {
        return this.f10293h;
    }

    @Override // android.opengl.GLSurfaceView, android.view.SurfaceView, android.view.View
    public final void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        this.f10290e.post(new d(this, 4));
    }

    @Override // android.opengl.GLSurfaceView
    public final void onPause() {
        this.j = false;
        a();
        super.onPause();
    }

    @Override // android.opengl.GLSurfaceView
    public final void onResume() {
        super.onResume();
        this.j = true;
        a();
    }

    public void setDefaultStereoMode(int i10) {
        this.f10291f.f22773k = i10;
    }

    public void setUseSensorRotation(boolean z10) {
        this.f10294i = z10;
        a();
    }
}
