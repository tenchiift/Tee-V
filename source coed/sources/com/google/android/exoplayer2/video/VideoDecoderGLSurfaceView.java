package com.google.android.exoplayer2.video;

import android.content.Context;
import android.opengl.GLES20;
import android.opengl.GLSurfaceView;
import d7.j;
import e7.f;
import e7.g;
import java.nio.Buffer;
import java.nio.FloatBuffer;
import java.util.concurrent.atomic.AtomicReference;
import javax.microedition.khronos.egl.EGLConfig;
import javax.microedition.khronos.opengles.GL10;

/* JADX INFO: loaded from: classes.dex */
public final class VideoDecoderGLSurfaceView extends GLSurfaceView implements g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final a f10274a;

    public static final class a implements GLSurfaceView.Renderer {
        public static final float[] j = {1.164f, 1.164f, 1.164f, 0.0f, -0.213f, 2.112f, 1.793f, -0.533f, 0.0f};

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public static final String[] f10275k = {"y_tex", "u_tex", "v_tex"};

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public static final FloatBuffer f10276l = j.e(new float[]{-1.0f, 1.0f, -1.0f, -1.0f, 1.0f, 1.0f, 1.0f, -1.0f});

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final VideoDecoderGLSurfaceView f10277a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int[] f10278b = new int[3];

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int[] f10279c = new int[3];

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final int[] f10280d = new int[3];

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final int[] f10281e = new int[3];

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final AtomicReference<f> f10282f = new AtomicReference<>();

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public int f10283g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public int f10284h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public f f10285i;

        public a(VideoDecoderGLSurfaceView videoDecoderGLSurfaceView) {
            this.f10277a = videoDecoderGLSurfaceView;
            for (int i10 = 0; i10 < 3; i10++) {
                int[] iArr = this.f10280d;
                this.f10281e[i10] = -1;
                iArr[i10] = -1;
            }
        }

        @Override // android.opengl.GLSurfaceView.Renderer
        public final void onDrawFrame(GL10 gl10) {
            f andSet = this.f10282f.getAndSet(null);
            if (andSet == null && this.f10285i == null) {
                return;
            }
            if (andSet != null) {
                f fVar = this.f10285i;
                if (fVar != null) {
                    fVar.getClass();
                    throw null;
                }
                this.f10285i = andSet;
            }
            this.f10285i.getClass();
            GLES20.glUniformMatrix3fv(this.f10284h, 1, false, j, 0);
            throw null;
        }

        @Override // android.opengl.GLSurfaceView.Renderer
        public final void onSurfaceChanged(GL10 gl10, int i10, int i11) {
            GLES20.glViewport(0, 0, i10, i11);
        }

        @Override // android.opengl.GLSurfaceView.Renderer
        public final void onSurfaceCreated(GL10 gl10, EGLConfig eGLConfig) {
            int iD = j.d("varying vec2 interp_tc_y;\nvarying vec2 interp_tc_u;\nvarying vec2 interp_tc_v;\nattribute vec4 in_pos;\nattribute vec2 in_tc_y;\nattribute vec2 in_tc_u;\nattribute vec2 in_tc_v;\nvoid main() {\n  gl_Position = in_pos;\n  interp_tc_y = in_tc_y;\n  interp_tc_u = in_tc_u;\n  interp_tc_v = in_tc_v;\n}\n", "precision mediump float;\nvarying vec2 interp_tc_y;\nvarying vec2 interp_tc_u;\nvarying vec2 interp_tc_v;\nuniform sampler2D y_tex;\nuniform sampler2D u_tex;\nuniform sampler2D v_tex;\nuniform mat3 mColorConversion;\nvoid main() {\n  vec3 yuv;\n  yuv.x = texture2D(y_tex, interp_tc_y).r - 0.0625;\n  yuv.y = texture2D(u_tex, interp_tc_u).r - 0.5;\n  yuv.z = texture2D(v_tex, interp_tc_v).r - 0.5;\n  gl_FragColor = vec4(mColorConversion * yuv, 1.0);\n}\n");
            this.f10283g = iD;
            GLES20.glUseProgram(iD);
            int iGlGetAttribLocation = GLES20.glGetAttribLocation(this.f10283g, "in_pos");
            GLES20.glEnableVertexAttribArray(iGlGetAttribLocation);
            GLES20.glVertexAttribPointer(iGlGetAttribLocation, 2, 5126, false, 0, (Buffer) f10276l);
            int iGlGetAttribLocation2 = GLES20.glGetAttribLocation(this.f10283g, "in_tc_y");
            int[] iArr = this.f10279c;
            iArr[0] = iGlGetAttribLocation2;
            GLES20.glEnableVertexAttribArray(iArr[0]);
            iArr[1] = GLES20.glGetAttribLocation(this.f10283g, "in_tc_u");
            GLES20.glEnableVertexAttribArray(iArr[1]);
            iArr[2] = GLES20.glGetAttribLocation(this.f10283g, "in_tc_v");
            GLES20.glEnableVertexAttribArray(iArr[2]);
            j.c();
            this.f10284h = GLES20.glGetUniformLocation(this.f10283g, "mColorConversion");
            j.c();
            int[] iArr2 = this.f10278b;
            GLES20.glGenTextures(3, iArr2, 0);
            for (int i10 = 0; i10 < 3; i10++) {
                GLES20.glUniform1i(GLES20.glGetUniformLocation(this.f10283g, f10275k[i10]), i10);
                GLES20.glActiveTexture(33984 + i10);
                GLES20.glBindTexture(3553, iArr2[i10]);
                GLES20.glTexParameterf(3553, 10241, 9729.0f);
                GLES20.glTexParameterf(3553, 10240, 9729.0f);
                GLES20.glTexParameterf(3553, 10242, 33071.0f);
                GLES20.glTexParameterf(3553, 10243, 33071.0f);
            }
            j.c();
            j.c();
        }
    }

    public VideoDecoderGLSurfaceView(Context context) {
        super(context, null);
        a aVar = new a(this);
        this.f10274a = aVar;
        setPreserveEGLContextOnPause(true);
        setEGLContextClientVersion(2);
        setRenderer(aVar);
        setRenderMode(0);
    }

    @Deprecated
    public g getVideoDecoderOutputBufferRenderer() {
        return this;
    }

    public void setOutputBuffer(f fVar) {
        a aVar = this.f10274a;
        if (aVar.f10282f.getAndSet(fVar) != null) {
            throw null;
        }
        aVar.f10277a.requestRender();
    }
}
