package f7;

import android.graphics.SurfaceTexture;
import android.media.MediaFormat;
import android.opengl.GLES20;
import android.opengl.Matrix;
import android.text.TextUtils;
import com.google.android.exoplayer2.Format;
import d7.f0;
import d7.j;
import d7.x;
import java.nio.Buffer;
import java.nio.IntBuffer;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: loaded from: classes.dex */
public final class h implements e7.h, a {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f22772i;
    public SurfaceTexture j;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public byte[] f22775m;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final AtomicBoolean f22764a = new AtomicBoolean();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final AtomicBoolean f22765b = new AtomicBoolean(true);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final f f22766c = new f();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final c f22767d = new c();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final f0<Long> f22768e = new f0();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final f0<d> f22769f = new f0();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final float[] f22770g = new float[16];

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final float[] f22771h = new float[16];

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public volatile int f22773k = 0;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f22774l = -1;

    @Override // e7.h
    public final void a(long j, long j10, Format format, MediaFormat mediaFormat) {
        ArrayList<d.a> arrayListA;
        this.f22768e.a(Long.valueOf(j), j10);
        byte[] bArr = format.f9434v;
        int i10 = format.f9435w;
        byte[] bArr2 = this.f22775m;
        int i11 = this.f22774l;
        this.f22775m = bArr;
        if (i10 == -1) {
            i10 = this.f22773k;
        }
        this.f22774l = i10;
        if (i11 == i10 && Arrays.equals(bArr2, this.f22775m)) {
            return;
        }
        byte[] bArr3 = this.f22775m;
        d dVar = null;
        if (bArr3 != null) {
            int i12 = this.f22774l;
            x xVar = new x(bArr3);
            try {
                xVar.B(4);
                int iD = xVar.d();
                xVar.A(0);
                if (iD == 1886547818) {
                    xVar.B(8);
                    int i13 = xVar.f21582b;
                    int i14 = xVar.f21583c;
                    while (true) {
                        if (i13 < i14) {
                            int iD2 = xVar.d() + i13;
                            if (iD2 > i13 && iD2 <= i14) {
                                int iD3 = xVar.d();
                                if (iD3 != 2037673328 && iD3 != 1836279920) {
                                    xVar.A(iD2);
                                    i13 = iD2;
                                }
                                xVar.z(iD2);
                                arrayListA = e.a(xVar);
                            }
                        }
                        arrayListA = null;
                    }
                } else {
                    arrayListA = e.a(xVar);
                }
            } catch (ArrayIndexOutOfBoundsException unused) {
            }
            if (arrayListA != null) {
                int size = arrayListA.size();
                if (size == 1) {
                    d.a aVar = arrayListA.get(0);
                    dVar = new d(aVar, aVar, i12);
                } else if (size == 2) {
                    dVar = new d(arrayListA.get(0), arrayListA.get(1), i12);
                }
            }
        }
        if (dVar == null || !f.a(dVar)) {
            int i15 = this.f22774l;
            float radians = (float) Math.toRadians(180.0f);
            float radians2 = (float) Math.toRadians(360.0f);
            float f10 = radians / 36;
            float f11 = radians2 / 72;
            float[] fArr = new float[15984];
            float[] fArr2 = new float[10656];
            int i16 = 0;
            int i17 = 0;
            int i18 = 0;
            for (int i19 = 36; i16 < i19; i19 = 36) {
                float f12 = radians / 2.0f;
                float f13 = (i16 * f10) - f12;
                int i20 = i16 + 1;
                float f14 = (i20 * f10) - f12;
                int i21 = 0;
                while (i21 < 73) {
                    int i22 = i20;
                    float f15 = f14;
                    float f16 = radians;
                    int i23 = i17;
                    int i24 = i18;
                    int i25 = 0;
                    while (i25 < 2) {
                        float f17 = i25 == 0 ? f13 : f15;
                        float f18 = radians2;
                        float f19 = i21 * f11;
                        float f20 = f13;
                        float f21 = f10;
                        double d10 = 50.0f;
                        double d11 = (f19 + 3.1415927f) - (f18 / 2.0f);
                        double d12 = f17;
                        fArr[i23] = -((float) (Math.cos(d12) * Math.sin(d11) * d10));
                        fArr[i23 + 1] = (float) (Math.sin(d12) * d10);
                        int i26 = i23 + 3;
                        fArr[i23 + 2] = (float) (Math.cos(d12) * Math.cos(d11) * d10);
                        fArr2[i24] = f19 / f18;
                        int i27 = i24 + 2;
                        fArr2[i24 + 1] = ((i16 + i25) * f21) / f16;
                        if ((i21 == 0 && i25 == 0) || (i21 == 72 && i25 == 1)) {
                            System.arraycopy(fArr, i23, fArr, i26, 3);
                            i23 += 6;
                            System.arraycopy(fArr2, i24, fArr2, i27, 2);
                            i24 += 4;
                        } else {
                            i23 = i26;
                            i24 = i27;
                        }
                        i25++;
                        radians2 = f18;
                        f13 = f20;
                        f10 = f21;
                    }
                    i21++;
                    i17 = i23;
                    i18 = i24;
                    i20 = i22;
                    f14 = f15;
                    radians = f16;
                    radians2 = radians2;
                    f10 = f10;
                }
                i16 = i20;
            }
            d.a aVar2 = new d.a(new d.b(0, fArr, fArr2, 1));
            dVar = new d(aVar2, aVar2, i15);
        }
        this.f22769f.a(dVar, j10);
    }

    @Override // f7.a
    public final void b(long j, float[] fArr) {
        this.f22767d.f22736c.a(fArr, j);
    }

    @Override // f7.a
    public final void c() {
        this.f22768e.b();
        c cVar = this.f22767d;
        cVar.f22736c.b();
        cVar.f22737d = false;
        this.f22765b.set(true);
    }

    public final void d(float[] fArr) {
        float[] fArr2;
        Object objD;
        GLES20.glClear(16384);
        j.c();
        if (this.f22764a.compareAndSet(true, false)) {
            SurfaceTexture surfaceTexture = this.j;
            surfaceTexture.getClass();
            surfaceTexture.updateTexImage();
            j.c();
            if (this.f22765b.compareAndSet(true, false)) {
                Matrix.setIdentityM(this.f22770g, 0);
            }
            long timestamp = this.j.getTimestamp();
            f0<Long> f0Var = this.f22768e;
            synchronized (f0Var) {
                objD = f0Var.d(timestamp, false);
            }
            Long l10 = (Long) objD;
            if (l10 != null) {
                c cVar = this.f22767d;
                float[] fArr3 = this.f22770g;
                float[] fArr4 = (float[]) cVar.f22736c.e(l10.longValue());
                if (fArr4 != null) {
                    float[] fArr5 = cVar.f22735b;
                    float f10 = fArr4[0];
                    float f11 = -fArr4[1];
                    float f12 = -fArr4[2];
                    float length = Matrix.length(f10, f11, f12);
                    if (length != 0.0f) {
                        Matrix.setRotateM(fArr5, 0, (float) Math.toDegrees(length), f10 / length, f11 / length, f12 / length);
                    } else {
                        Matrix.setIdentityM(fArr5, 0);
                    }
                    if (!cVar.f22737d) {
                        c.a(cVar.f22734a, cVar.f22735b);
                        cVar.f22737d = true;
                    }
                    Matrix.multiplyMM(fArr3, 0, cVar.f22734a, 0, cVar.f22735b, 0);
                }
            }
            d dVar = (d) this.f22769f.e(timestamp);
            if (dVar != null) {
                f fVar = this.f22766c;
                fVar.getClass();
                if (f.a(dVar)) {
                    fVar.f22751a = dVar.f22740c;
                    fVar.f22752b = new f.a(dVar.f22738a.f22742a[0]);
                    if (!dVar.f22741d) {
                        new f.a(dVar.f22739b.f22742a[0]);
                    }
                }
            }
        }
        Matrix.multiplyMM(this.f22771h, 0, fArr, 0, this.f22770g, 0);
        f fVar2 = this.f22766c;
        int i10 = this.f22772i;
        float[] fArr6 = this.f22771h;
        f.a aVar = fVar2.f22752b;
        if (aVar == null) {
            return;
        }
        GLES20.glUseProgram(fVar2.f22753c);
        j.c();
        GLES20.glEnableVertexAttribArray(fVar2.f22756f);
        GLES20.glEnableVertexAttribArray(fVar2.f22757g);
        j.c();
        int i11 = fVar2.f22751a;
        if (i11 == 1) {
            fArr2 = f.f22749l;
        } else {
            fArr2 = i11 == 2 ? f.f22750m : f.f22748k;
        }
        GLES20.glUniformMatrix3fv(fVar2.f22755e, 1, false, fArr2, 0);
        GLES20.glUniformMatrix4fv(fVar2.f22754d, 1, false, fArr6, 0);
        GLES20.glActiveTexture(33984);
        GLES20.glBindTexture(36197, i10);
        GLES20.glUniform1i(fVar2.f22758h, 0);
        j.c();
        GLES20.glVertexAttribPointer(fVar2.f22756f, 3, 5126, false, 12, (Buffer) aVar.f22760b);
        j.c();
        GLES20.glVertexAttribPointer(fVar2.f22757g, 2, 5126, false, 8, (Buffer) aVar.f22761c);
        j.c();
        GLES20.glDrawArrays(aVar.f22762d, 0, aVar.f22759a);
        j.c();
        GLES20.glDisableVertexAttribArray(fVar2.f22756f);
        GLES20.glDisableVertexAttribArray(fVar2.f22757g);
    }

    public final SurfaceTexture e() {
        GLES20.glClearColor(0.5f, 0.5f, 0.5f, 1.0f);
        j.c();
        f fVar = this.f22766c;
        fVar.getClass();
        int iD = j.d(TextUtils.join("\n", f.f22747i), TextUtils.join("\n", f.j));
        fVar.f22753c = iD;
        fVar.f22754d = GLES20.glGetUniformLocation(iD, "uMvpMatrix");
        fVar.f22755e = GLES20.glGetUniformLocation(fVar.f22753c, "uTexMatrix");
        fVar.f22756f = GLES20.glGetAttribLocation(fVar.f22753c, "aPosition");
        fVar.f22757g = GLES20.glGetAttribLocation(fVar.f22753c, "aTexCoords");
        fVar.f22758h = GLES20.glGetUniformLocation(fVar.f22753c, "uTexture");
        j.c();
        int[] iArr = new int[1];
        GLES20.glGenTextures(1, IntBuffer.wrap(iArr));
        GLES20.glBindTexture(36197, iArr[0]);
        GLES20.glTexParameteri(36197, 10241, 9729);
        GLES20.glTexParameteri(36197, 10240, 9729);
        GLES20.glTexParameteri(36197, 10242, 33071);
        GLES20.glTexParameteri(36197, 10243, 33071);
        j.c();
        this.f22772i = iArr[0];
        SurfaceTexture surfaceTexture = new SurfaceTexture(this.f22772i);
        this.j = surfaceTexture;
        surfaceTexture.setOnFrameAvailableListener(new SurfaceTexture.OnFrameAvailableListener() { // from class: f7.g
            @Override // android.graphics.SurfaceTexture.OnFrameAvailableListener
            public final void onFrameAvailable(SurfaceTexture surfaceTexture2) {
                this.f22763a.f22764a.set(true);
            }
        });
        return this.j;
    }
}
