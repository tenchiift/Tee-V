package f7;

import d7.j;
import java.nio.FloatBuffer;

/* JADX INFO: loaded from: classes.dex */
public final class f {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final String[] f22747i = {"uniform mat4 uMvpMatrix;", "uniform mat3 uTexMatrix;", "attribute vec4 aPosition;", "attribute vec2 aTexCoords;", "varying vec2 vTexCoords;", "void main() {", "  gl_Position = uMvpMatrix * aPosition;", "  vTexCoords = (uTexMatrix * vec3(aTexCoords, 1)).xy;", "}"};
    public static final String[] j = {"#extension GL_OES_EGL_image_external : require", "precision mediump float;", "uniform samplerExternalOES uTexture;", "varying vec2 vTexCoords;", "void main() {", "  gl_FragColor = texture2D(uTexture, vTexCoords);", "}"};

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final float[] f22748k = {1.0f, 0.0f, 0.0f, 0.0f, -1.0f, 0.0f, 0.0f, 1.0f, 1.0f};

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final float[] f22749l = {1.0f, 0.0f, 0.0f, 0.0f, -0.5f, 0.0f, 0.0f, 0.5f, 1.0f};

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final float[] f22750m = {0.5f, 0.0f, 0.0f, 0.0f, -1.0f, 0.0f, 0.0f, 1.0f, 1.0f};

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f22751a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public a f22752b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f22753c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f22754d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f22755e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f22756f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f22757g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f22758h;

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f22759a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final FloatBuffer f22760b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final FloatBuffer f22761c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final int f22762d;

        public a(d.b bVar) {
            float[] fArr = bVar.f22745c;
            this.f22759a = fArr.length / 3;
            this.f22760b = j.e(fArr);
            this.f22761c = j.e(bVar.f22746d);
            int i10 = bVar.f22744b;
            if (i10 == 1) {
                this.f22762d = 5;
            } else if (i10 != 2) {
                this.f22762d = 4;
            } else {
                this.f22762d = 6;
            }
        }
    }

    public static boolean a(d dVar) {
        d.a aVar = dVar.f22738a;
        d.a aVar2 = dVar.f22739b;
        d.b[] bVarArr = aVar.f22742a;
        if (bVarArr.length == 1 && bVarArr[0].f22743a == 0) {
            d.b[] bVarArr2 = aVar2.f22742a;
            if (bVarArr2.length == 1 && bVarArr2[0].f22743a == 0) {
                return true;
            }
        }
        return false;
    }
}
