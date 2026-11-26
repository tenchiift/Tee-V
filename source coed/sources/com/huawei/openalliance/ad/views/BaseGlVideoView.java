package com.huawei.openalliance.ad.views;

import android.content.Context;
import android.graphics.SurfaceTexture;
import android.opengl.GLES20;
import android.opengl.Matrix;
import android.util.AttributeSet;
import android.view.Surface;
import com.huawei.hms.ads.dx;
import com.huawei.hms.ads.dy;
import com.huawei.hms.ads.dz;
import com.huawei.hms.ads.ea;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.kl;
import com.huawei.openalliance.ad.utils.ax;
import com.huawei.openalliance.ad.utils.bd;

/* JADX INFO: loaded from: classes3.dex */
public abstract class BaseGlVideoView extends BaseVideoView implements kl {
    protected int B;
    protected int C;
    protected final dz Code;
    protected Integer D;
    protected Integer F;
    protected ea I;
    protected volatile Float L;
    protected d S;
    protected dx V;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected volatile boolean f20399a;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private final dy f20400q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private float[] f20401r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private volatile boolean f20402s;

    public BaseGlVideoView(Context context) {
        super(context);
        dy dyVar = new dy();
        this.f20400q = dyVar;
        this.Code = new dz(dyVar);
        this.f20399a = false;
        this.f20401r = new float[16];
        this.f20402s = false;
    }

    public BaseGlVideoView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        dy dyVar = new dy();
        this.f20400q = dyVar;
        this.Code = new dz(dyVar);
        this.f20399a = false;
        this.f20401r = new float[16];
        this.f20402s = false;
    }

    public BaseGlVideoView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        dy dyVar = new dy();
        this.f20400q = dyVar;
        this.Code = new dz(dyVar);
        this.f20399a = false;
        this.f20401r = new float[16];
        this.f20402s = false;
    }

    private void B(int i10, int i11) {
        this.B = i10;
        this.C = i11;
        Code(i10, i11);
        if (this.L != null) {
            float fFloatValue = this.L.floatValue();
            int i12 = this.B;
            int i13 = this.C;
            Code(fFloatValue, i12 / i13, i12, i13);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void V(Surface surface) {
        ex.V(getLogTag(), "onSurfaceAvailable");
        this.f20408d = true;
        if (this.S != null && surface != null && surface.isValid()) {
            try {
                this.S.V();
                dx dxVar = new dx(this.S.S(), surface);
                this.V = dxVar;
                dxVar.I();
                this.S.Code();
                this.f20411g = this.S.I();
                this.I = this.S.C();
                this.Code.Code(this.S.Z());
                this.f20412h = this.S.B();
                this.f20409e.Code(this.f20411g);
                B(this.V.Code(), this.V.V());
                if (this.f20415l == null) {
                    BaseVideoView.h hVar = new BaseVideoView.h(this.f20418o);
                    this.f20415l = hVar;
                    this.f20409e.Code(hVar);
                }
                if (this.f20407c) {
                    Code(this.f20413i);
                }
            } catch (Throwable th2) {
                ex.I(getLogTag(), "exception: %s", th2.getClass().getSimpleName());
            }
        }
        I();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Z(int i10, int i11) {
        ex.V(getLogTag(), "onSurfaceChanged");
        B(i10, i11);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void h() {
        if (this.I == null || this.V == null) {
            ex.I(getLogTag(), "render failed, textureProgram:%s, windowSurface:%s", ax.V(this.I), ax.V(this.V));
            return;
        }
        GLES20.glClearColor(0.0f, 0.0f, 0.0f, 1.0f);
        GLES20.glClear(16384);
        if (this.f20402s) {
            this.Code.Code(this.I, this.f20401r);
            this.V.Z();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void i() {
        ex.V(getLogTag(), "onSurfaceDestroyed");
        this.f20408d = false;
        Code();
    }

    @Override // com.huawei.openalliance.ad.views.BaseVideoView
    public void B() {
        Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.BaseGlVideoView.3
            @Override // java.lang.Runnable
            public void run() {
                GLES20.glClearColor(0.0f, 0.0f, 0.0f, 1.0f);
                GLES20.glClear(16384);
            }
        });
    }

    public void C() {
        Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.BaseGlVideoView.4
            @Override // java.lang.Runnable
            public void run() {
                BaseGlVideoView.this.i();
            }
        });
    }

    public void Code() {
        Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.BaseGlVideoView.1
            @Override // java.lang.Runnable
            public void run() {
                dx dxVar = BaseGlVideoView.this.V;
                if (dxVar != null) {
                    dxVar.B();
                    BaseGlVideoView.this.V = null;
                }
            }
        });
    }

    @Override // com.huawei.openalliance.ad.views.BaseVideoView
    public void Code(float f10, float f11, int i10, int i11) {
        int i12 = this.j;
        if (i12 == 1) {
            Code(this.B, this.C);
            return;
        }
        if (i12 != 2) {
            return;
        }
        if (f11 < f10) {
            this.D = Integer.valueOf(i11);
            this.F = Integer.valueOf((int) (i11 * f10));
        } else {
            this.F = Integer.valueOf(i10);
            this.D = Integer.valueOf((int) (i10 / f10));
        }
        this.Code.Code(this.F.intValue(), this.D.intValue());
    }

    public void Code(int i10, int i11) {
        GLES20.glViewport(0, 0, i10, i11);
        float f10 = i10;
        float f11 = i11;
        Matrix.orthoM(this.f20401r, 0, 0.0f, f10, 0.0f, f11, -1.0f, 1.0f);
        float f12 = f10 / 2.0f;
        float f13 = f11 / 2.0f;
        Integer num = this.F;
        if (num != null) {
            i10 = num.intValue();
        }
        Integer num2 = this.D;
        if (num2 != null) {
            i11 = num2.intValue();
        }
        this.Code.Code(i10, i11);
        this.Code.V(f12, f13);
    }

    public void Code(final Surface surface) {
        Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.BaseGlVideoView.6
            @Override // java.lang.Runnable
            public void run() {
                BaseGlVideoView.this.V(surface);
            }
        });
    }

    public void Code(Runnable runnable) {
        d dVar = this.S;
        if (dVar != null) {
            dVar.Code(runnable);
        }
    }

    public void I() {
        if (this.f20399a) {
            ex.I(getLogTag(), "renderVideo, destroyed");
        } else {
            Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.BaseGlVideoView.2
                @Override // java.lang.Runnable
                public void run() {
                    try {
                        if (BaseGlVideoView.this.f20399a) {
                            ex.I(BaseGlVideoView.this.getLogTag(), "renderVideo, destroyed");
                            return;
                        }
                        SurfaceTexture surfaceTexture = BaseGlVideoView.this.f20412h;
                        if (surfaceTexture != null) {
                            surfaceTexture.updateTexImage();
                        }
                        BaseGlVideoView baseGlVideoView = BaseGlVideoView.this;
                        if (baseGlVideoView.V != null) {
                            GLES20.glViewport(0, 0, baseGlVideoView.B, baseGlVideoView.C);
                            BaseGlVideoView.this.V.I();
                            BaseGlVideoView.this.h();
                        }
                    } catch (Throwable th2) {
                        ex.Code(3, BaseGlVideoView.this.getLogTag(), "render exception", th2);
                    }
                }
            });
        }
    }

    public void V(final int i10, final int i11) {
        Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.BaseGlVideoView.5
            @Override // java.lang.Runnable
            public void run() {
                BaseGlVideoView.this.Z(i10, i11);
                bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.BaseGlVideoView.5.1
                    @Override // java.lang.Runnable
                    public void run() {
                        BaseGlVideoView baseGlVideoView = BaseGlVideoView.this;
                        baseGlVideoView.f20418o.Code(baseGlVideoView.f20416m, baseGlVideoView.f20417n);
                    }
                });
            }
        });
    }

    @Override // com.huawei.openalliance.ad.views.BaseVideoView, com.huawei.hms.ads.km
    public void destroyView() {
        super.destroyView();
        this.f20399a = true;
        this.f20402s = false;
        Code();
    }

    public abstract String getLogTag();

    public void setVideoRatio(Float f10) {
        ex.Code(getLogTag(), "setVideoRatio %s", f10);
        this.L = f10;
    }
}
