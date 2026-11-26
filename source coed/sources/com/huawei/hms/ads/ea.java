package com.huawei.hms.ads;

import android.opengl.GLES20;
import java.nio.Buffer;

/* JADX INFO: loaded from: classes3.dex */
public class ea {
    private int C;
    private int D;
    private int F;
    private int L;
    private int S;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private int f12755a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private int f12756b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private int f12757c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private int f12758d = 36197;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final float[] f12759e = new float[9];

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private float[] f12760f = {-0.00390625f, -0.00390625f, 0.0f, -0.00390625f, 0.00390625f, -0.00390625f, -0.00390625f, 0.0f, 0.0f, 0.0f, 0.00390625f, 0.0f, -0.00390625f, 0.00390625f, 0.0f, 0.00390625f, 0.00390625f, 0.00390625f};

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private float f12761g;

    public ea() {
        int I = I();
        this.C = I;
        if (I == 0) {
            throw new IllegalStateException("fail to create program");
        }
        B();
        if (this.D >= 0) {
            Z();
            return;
        }
        this.D = -1;
        this.L = -1;
        this.f12755a = -1;
    }

    private void B() {
        int iGlGetAttribLocation = GLES20.glGetAttribLocation(this.C, "positionLocation");
        this.f12756b = iGlGetAttribLocation;
        Code(iGlGetAttribLocation, "positionLocation");
        int iGlGetAttribLocation2 = GLES20.glGetAttribLocation(this.C, "textureCoordLocation");
        this.f12757c = iGlGetAttribLocation2;
        Code(iGlGetAttribLocation2, "textureCoordLocation");
        int iGlGetUniformLocation = GLES20.glGetUniformLocation(this.C, "matrixLocation");
        this.S = iGlGetUniformLocation;
        Code(iGlGetUniformLocation, "matrixLocation");
        int iGlGetUniformLocation2 = GLES20.glGetUniformLocation(this.C, "texMatrixLocation");
        this.F = iGlGetUniformLocation2;
        Code(iGlGetUniformLocation2, "texMatrixLocation");
        this.D = GLES20.glGetUniformLocation(this.C, "coreLocation");
    }

    private void C() {
        int i10 = this.D;
        if (i10 >= 0) {
            GLES20.glUniform1fv(i10, 9, this.f12759e, 0);
            GLES20.glUniform2fv(this.L, 9, this.f12760f, 0);
            GLES20.glUniform1f(this.f12755a, this.f12761g);
        }
    }

    private static int Code(int i10, int i11) {
        int iGlCreateProgram = GLES20.glCreateProgram();
        Code("create program");
        if (iGlCreateProgram == 0) {
            ex.I("TexProgram", "fail not create program");
        }
        GLES20.glAttachShader(iGlCreateProgram, i10);
        Code("attach shader");
        GLES20.glAttachShader(iGlCreateProgram, i11);
        Code("attach shader");
        GLES20.glLinkProgram(iGlCreateProgram);
        int[] iArr = new int[1];
        GLES20.glGetProgramiv(iGlCreateProgram, 35714, iArr, 0);
        if (iArr[0] == 1) {
            return iGlCreateProgram;
        }
        ex.I("TexProgram", "fail to link");
        GLES20.glDeleteProgram(iGlCreateProgram);
        return 0;
    }

    public static void Code(int i10, String str) {
        if (i10 < 0) {
            throw new IllegalStateException(androidx.appcompat.widget.y.e("program fail to find ", str));
        }
    }

    public static void Code(String str) {
        int iGlGetError = GLES20.glGetError();
        if (iGlGetError == 0) {
            return;
        }
        StringBuilder sbF = androidx.appcompat.app.t.f(str, " error: ");
        sbF.append(Integer.toHexString(iGlGetError));
        String string = sbF.toString();
        ex.I("TexProgram", string);
        throw new IllegalStateException(string);
    }

    private static int I() {
        int iV;
        int iV2 = V(35633, "uniform mat4 matrixLocation; uniform mat4 texMatrixLocation; attribute vec4 positionLocation; attribute vec4 textureCoordLocation; varying vec2 textureCoordination; void main() { gl_Position = matrixLocation * positionLocation; textureCoordination = (texMatrixLocation * textureCoordLocation).xy;}");
        if (iV2 == 0 || (iV = V(35632, "#extension GL_OES_EGL_image_external : require\n precision mediump float; varying vec2 textureCoordination; uniform samplerExternalOES sTexture; void main() {gl_FragColor = texture2D(sTexture, textureCoordination);}")) == 0) {
            return 0;
        }
        return Code(iV2, iV);
    }

    private void I(eb ebVar) {
        GLES20.glEnableVertexAttribArray(this.f12756b);
        Code("rv - 1");
        GLES20.glVertexAttribPointer(this.f12756b, ebVar.B(), 5126, false, ebVar.C(), (Buffer) ebVar.V());
        Code("rv - 2");
        GLES20.glEnableVertexAttribArray(this.f12757c);
        Code("rv - 3");
        GLES20.glVertexAttribPointer(this.f12757c, 2, 5126, false, ebVar.L(), (Buffer) ebVar.F());
        Code("rv - 4");
    }

    private static int V(int i10, String str) {
        int iGlCreateShader = GLES20.glCreateShader(i10);
        Code("create shader " + i10);
        GLES20.glShaderSource(iGlCreateShader, str);
        GLES20.glCompileShader(iGlCreateShader);
        int[] iArr = new int[1];
        GLES20.glGetShaderiv(iGlCreateShader, 35713, iArr, 0);
        if (iArr[0] != 0) {
            return iGlCreateShader;
        }
        StringBuilder sbB = androidx.appcompat.widget.p.b(i10, "fail to compile shader: ", " ");
        sbB.append(GLES20.glGetShaderInfoLog(iGlCreateShader));
        ex.I("TexProgram", sbB.toString());
        GLES20.glDeleteShader(iGlCreateShader);
        return 0;
    }

    private void V(eb ebVar) {
        GLES20.glUseProgram(this.C);
        Code("rtm - 1");
        GLES20.glActiveTexture(33984);
        GLES20.glBindTexture(this.f12758d, ebVar.D());
        GLES20.glUniformMatrix4fv(this.S, 1, false, ebVar.Code(), 0);
        Code("rtm - 2");
        GLES20.glUniformMatrix4fv(this.F, 1, false, ebVar.S(), 0);
        Code("rtm - 3");
    }

    private void Z() {
        int iGlGetUniformLocation = GLES20.glGetUniformLocation(this.C, "textureOffsetLocation");
        this.L = iGlGetUniformLocation;
        Code(iGlGetUniformLocation, "textureOffsetLocation");
        int iGlGetUniformLocation2 = GLES20.glGetUniformLocation(this.C, "colorAdjustLocation");
        this.f12755a = iGlGetUniformLocation2;
        Code(iGlGetUniformLocation2, "colorAdjustLocation");
        System.arraycopy(new float[]{0.0f, 0.0f, 0.0f, 0.0f, 1.0f, 0.0f, 0.0f, 0.0f, 0.0f}, 0, this.f12759e, 0, 9);
        this.f12761g = 0.0f;
    }

    private void Z(eb ebVar) {
        GLES20.glDrawArrays(5, ebVar.I(), ebVar.Z());
        Code("pr4 - 1");
        GLES20.glDisableVertexAttribArray(this.f12756b);
        GLES20.glDisableVertexAttribArray(this.f12757c);
        GLES20.glBindTexture(this.f12758d, 0);
        GLES20.glUseProgram(0);
    }

    public void Code() {
        try {
            GLES20.glDeleteProgram(this.C);
            this.C = -1;
        } catch (Throwable th2) {
            ex.Code(5, "TexProgram", "release", th2);
        }
    }

    public void Code(eb ebVar) {
        Code("render - 1");
        V(ebVar);
        I(ebVar);
        C();
        Z(ebVar);
    }

    public int V() {
        int[] iArr = new int[1];
        GLES20.glGenTextures(1, iArr, 0);
        Code("fail to generate texture");
        int i10 = iArr[0];
        GLES20.glBindTexture(this.f12758d, i10);
        Code("fail to bind texture ");
        GLES20.glTexParameterf(36197, 10241, 9728.0f);
        GLES20.glTexParameterf(36197, 10240, 9729.0f);
        GLES20.glTexParameteri(36197, 10242, 33071);
        GLES20.glTexParameteri(36197, 10243, 33071);
        Code("fail to create texture");
        return i10;
    }
}
