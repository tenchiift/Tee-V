package c4;

import android.content.Context;
import android.media.MediaCodec;
import android.media.MediaCrypto;
import android.os.Handler;
import android.os.SystemClock;
import android.view.Surface;
import com.google.android.exoplayer.MediaFormat;
import com.unity3d.services.core.device.MimeTypes;
import com.unity3d.services.core.di.ServiceProvider;
import java.nio.ByteBuffer;

/* JADX INFO: loaded from: classes.dex */
public final class y extends w {
    public final i0 T;
    public final c U;
    public final long V;
    public final int W;
    public final int X;
    public Surface Y;
    public boolean Z;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public boolean f4888a0;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public long f4889b0;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public long f4890c0;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public int f4891d0;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public int f4892e0;

    /* JADX INFO: renamed from: f0, reason: collision with root package name */
    public int f4893f0;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public float f4894g0;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public int f4895h0;

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public int f4896i0;

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public int f4897j0;

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    public float f4898k0;

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public int f4899l0;

    /* JADX INFO: renamed from: m0, reason: collision with root package name */
    public int f4900m0;

    /* JADX INFO: renamed from: n0, reason: collision with root package name */
    public int f4901n0;
    public float o0;

    public class a implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ int f4902a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ int f4903b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ int f4904c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final /* synthetic */ float f4905d;

        public a(int i10, int i11, int i12, float f10) {
            this.f4902a = i10;
            this.f4903b = i11;
            this.f4904c = i12;
            this.f4905d = f10;
        }

        @Override // java.lang.Runnable
        public final void run() {
            c cVar = y.this.U;
            int i10 = this.f4904c;
            cVar.b(this.f4902a, this.f4905d, this.f4903b, i10);
        }
    }

    public class b implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ int f4907a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ long f4908b;

        public b(int i10, long j) {
            this.f4907a = i10;
            this.f4908b = j;
        }

        @Override // java.lang.Runnable
        public final void run() {
            y.this.U.q(this.f4907a, this.f4908b);
        }
    }

    public interface c extends w.b {
        void b(int i10, float f10, int i11, int i12);

        void i();

        void q(int i10, long j);
    }

    public y(Context context, d0 d0Var, boolean z10, Handler handler, c cVar) {
        super(new d0[]{d0Var}, z10, handler, cVar);
        this.T = new i0(context);
        this.W = 1;
        this.V = 5000000L;
        this.U = cVar;
        this.X = 50;
        this.f4889b0 = -1L;
        this.f4895h0 = -1;
        this.f4896i0 = -1;
        this.f4898k0 = -1.0f;
        this.f4894g0 = -1.0f;
        this.f4899l0 = -1;
        this.f4900m0 = -1;
        this.o0 = -1.0f;
    }

    @Override // c4.w
    public final void B(a0 a0Var) throws h {
        super.B(a0Var);
        MediaFormat mediaFormat = (MediaFormat) a0Var.f4745a;
        float f10 = mediaFormat.f9396m;
        if (f10 == -1.0f) {
            f10 = 1.0f;
        }
        this.f4894g0 = f10;
        int i10 = mediaFormat.f9395l;
        if (i10 == -1) {
            i10 = 0;
        }
        this.f4893f0 = i10;
    }

    @Override // c4.w
    public final void C(MediaCodec mediaCodec, android.media.MediaFormat mediaFormat) {
        boolean z10 = mediaFormat.containsKey("crop-right") && mediaFormat.containsKey("crop-left") && mediaFormat.containsKey("crop-bottom") && mediaFormat.containsKey("crop-top");
        this.f4895h0 = z10 ? (mediaFormat.getInteger("crop-right") - mediaFormat.getInteger("crop-left")) + 1 : mediaFormat.getInteger("width");
        int integer = z10 ? (mediaFormat.getInteger("crop-bottom") - mediaFormat.getInteger("crop-top")) + 1 : mediaFormat.getInteger("height");
        this.f4896i0 = integer;
        float f10 = this.f4894g0;
        this.f4898k0 = f10;
        if (b5.r.f4539a >= 21) {
            int i10 = this.f4893f0;
            if (i10 == 90 || i10 == 270) {
                int i11 = this.f4895h0;
                this.f4895h0 = integer;
                this.f4896i0 = i11;
                this.f4898k0 = 1.0f / f10;
            }
        } else {
            this.f4897j0 = this.f4893f0;
        }
        mediaCodec.setVideoScalingMode(this.W);
    }

    @Override // c4.w
    public final boolean F(long j, long j10, MediaCodec mediaCodec, ByteBuffer byteBuffer, MediaCodec.BufferInfo bufferInfo, int i10, boolean z10) {
        long j11;
        long j12;
        long j13;
        boolean z11;
        boolean z12;
        long j14;
        long j15;
        if (z10) {
            mediaCodec.releaseOutputBuffer(i10, false);
            this.f4860h.getClass();
            this.f4892e0 = 0;
            return true;
        }
        if (!this.f4888a0) {
            if (b5.r.f4539a >= 21) {
                long jNanoTime = System.nanoTime();
                J();
                mediaCodec.releaseOutputBuffer(i10, jNanoTime);
                this.f4860h.getClass();
                this.f4888a0 = true;
                Handler handler = this.f4867p;
                if (handler != null && this.U != null && !this.Z) {
                    handler.post(new z(this, this.Y));
                    this.Z = true;
                }
            } else {
                J();
                mediaCodec.releaseOutputBuffer(i10, true);
                this.f4860h.getClass();
                this.f4888a0 = true;
                Handler handler2 = this.f4867p;
                if (handler2 != null && this.U != null && !this.Z) {
                    handler2.post(new z(this, this.Y));
                    this.Z = true;
                }
            }
            this.f4892e0 = 0;
            return true;
        }
        if (this.f4793a != 3) {
            return false;
        }
        long jElapsedRealtime = (bufferInfo.presentationTimeUs - j) - ((SystemClock.elapsedRealtime() * 1000) - j10);
        long jNanoTime2 = System.nanoTime();
        long j16 = (jElapsedRealtime * 1000) + jNanoTime2;
        i0 i0Var = this.T;
        long j17 = bufferInfo.presentationTimeUs;
        long j18 = j17 * 1000;
        if (i0Var.f4801h) {
            if (j17 != i0Var.f4798e) {
                i0Var.f4803k++;
                i0Var.f4799f = i0Var.f4800g;
            }
            long j19 = i0Var.f4803k;
            if (j19 >= 6) {
                long j20 = i0Var.j;
                j11 = i0Var.f4799f + ((j18 - j20) / j19);
                if (Math.abs((j16 - i0Var.f4802i) - (j11 - j20)) > 20000000) {
                    i0Var.f4801h = false;
                    j11 = j18;
                    j15 = j16;
                } else {
                    j15 = (i0Var.f4802i + j11) - i0Var.j;
                }
                j12 = j15;
            } else {
                if (Math.abs((j16 - i0Var.f4802i) - (j18 - i0Var.j)) > 20000000) {
                    i0Var.f4801h = false;
                }
                j11 = j18;
                j12 = j16;
            }
        } else {
            j11 = j18;
            j12 = j16;
        }
        long j21 = j12;
        if (!i0Var.f4801h) {
            i0Var.j = j18;
            i0Var.f4802i = j16;
            i0Var.f4803k = 0L;
            i0Var.f4801h = true;
        }
        i0Var.f4798e = j17;
        i0Var.f4800g = j11;
        i0.a aVar = i0Var.f4794a;
        if (aVar == null || aVar.f4805a == 0) {
            j13 = j21;
        } else {
            long j22 = i0Var.f4794a.f4805a;
            long j23 = i0Var.f4796c;
            long j24 = (((j21 - j22) / j23) * j23) + j22;
            if (j21 <= j24) {
                j14 = j24 - j23;
            } else {
                j14 = j24;
                j24 = j23 + j24;
            }
            if (j24 - j21 >= j21 - j14) {
                j24 = j14;
            }
            j13 = j24 - i0Var.f4797d;
        }
        long j25 = (j13 - jNanoTime2) / 1000;
        if (j25 < -30000) {
            mediaCodec.releaseOutputBuffer(i10, false);
            c4.c cVar = this.f4860h;
            cVar.getClass();
            this.f4891d0++;
            int i11 = this.f4892e0 + 1;
            this.f4892e0 = i11;
            cVar.f4748a = Math.max(i11, cVar.f4748a);
            if (this.f4891d0 == this.X) {
                I();
            }
            return true;
        }
        if (b5.r.f4539a >= 21) {
            if (j25 >= ServiceProvider.SCAR_SIGNALS_FETCH_TIMEOUT) {
                return false;
            }
            J();
            mediaCodec.releaseOutputBuffer(i10, j13);
            this.f4860h.getClass();
            this.f4888a0 = true;
            Handler handler3 = this.f4867p;
            if (handler3 == null || this.U == null || this.Z) {
                z12 = true;
            } else {
                handler3.post(new z(this, this.Y));
                z12 = true;
                this.Z = true;
            }
            this.f4892e0 = 0;
            return z12;
        }
        if (j25 >= 30000) {
            return false;
        }
        if (j25 > 11000) {
            try {
                Thread.sleep((j25 - 10000) / 1000);
            } catch (InterruptedException unused) {
                Thread.currentThread().interrupt();
            }
        }
        J();
        mediaCodec.releaseOutputBuffer(i10, true);
        this.f4860h.getClass();
        this.f4888a0 = true;
        Handler handler4 = this.f4867p;
        if (handler4 == null || this.U == null || this.Z) {
            z11 = true;
        } else {
            handler4.post(new z(this, this.Y));
            z11 = true;
            this.Z = true;
        }
        this.f4892e0 = 0;
        return z11;
    }

    @Override // c4.w
    public final boolean H() {
        Surface surface;
        return super.H() && (surface = this.Y) != null && surface.isValid();
    }

    public final void I() {
        Handler handler = this.f4867p;
        if (handler == null || this.U == null || this.f4891d0 == 0) {
            return;
        }
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        handler.post(new b(this.f4891d0, jElapsedRealtime - this.f4890c0));
        this.f4891d0 = 0;
        this.f4890c0 = jElapsedRealtime;
    }

    public final void J() {
        Handler handler = this.f4867p;
        if (handler != null && this.U != null) {
            int i10 = this.f4899l0;
            int i11 = this.f4895h0;
            if (i10 != i11 || this.f4900m0 != this.f4896i0 || this.f4901n0 != this.f4897j0 || this.o0 != this.f4898k0) {
                int i12 = this.f4896i0;
                int i13 = this.f4897j0;
                float f10 = this.f4898k0;
                handler.post(new a(i11, i12, i13, f10));
                this.f4899l0 = i11;
                this.f4900m0 = i12;
                this.f4901n0 = i13;
                this.o0 = f10;
            }
        }
    }

    @Override // c4.h0, c4.i
    public final void handleMessage(int i10, Object obj) throws h {
        Surface surface;
        if (i10 != 1 || this.Y == (surface = (Surface) obj)) {
            return;
        }
        this.Y = surface;
        this.Z = false;
        int i11 = this.f4793a;
        if (i11 == 2 || i11 == 3) {
            G();
            z();
        }
    }

    @Override // c4.w, c4.h0
    public final boolean i() {
        if (super.i() && (this.f4888a0 || this.f4870s == null || this.N == 2)) {
            this.f4889b0 = -1L;
            return true;
        }
        if (this.f4889b0 == -1) {
            return false;
        }
        if (SystemClock.elapsedRealtime() * 1000 < this.f4889b0) {
            return true;
        }
        this.f4889b0 = -1L;
        return false;
    }

    @Override // c4.w, c4.e0, c4.h0
    public final void k() throws h {
        this.f4895h0 = -1;
        this.f4896i0 = -1;
        this.f4898k0 = -1.0f;
        this.f4894g0 = -1.0f;
        this.f4899l0 = -1;
        this.f4900m0 = -1;
        this.o0 = -1.0f;
        i0 i0Var = this.T;
        if (i0Var.f4795b) {
            i0Var.f4794a.f4806b.sendEmptyMessage(2);
        }
        super.k();
    }

    @Override // c4.e0, c4.h0
    public final void l(int i10, long j, boolean z10) throws h {
        super.l(i10, j, z10);
        if (z10) {
            long j10 = this.V;
            if (j10 > 0) {
                this.f4889b0 = (SystemClock.elapsedRealtime() * 1000) + j10;
            }
        }
        i0 i0Var = this.T;
        i0Var.f4801h = false;
        if (i0Var.f4795b) {
            i0Var.f4794a.f4806b.sendEmptyMessage(1);
        }
    }

    @Override // c4.h0
    public final void n() {
        this.f4891d0 = 0;
        this.f4890c0 = SystemClock.elapsedRealtime();
    }

    @Override // c4.h0
    public final void o() {
        this.f4889b0 = -1L;
        I();
    }

    @Override // c4.w, c4.e0
    public final void s(long j) throws h {
        super.s(j);
        this.f4888a0 = false;
        this.f4892e0 = 0;
        this.f4889b0 = -1L;
    }

    @Override // c4.w
    public final boolean t(boolean z10, MediaFormat mediaFormat, MediaFormat mediaFormat2) {
        if (!mediaFormat2.f9386b.equals(mediaFormat.f9386b)) {
            return false;
        }
        if (z10) {
            return true;
        }
        return mediaFormat.f9392h == mediaFormat2.f9392h && mediaFormat.f9393i == mediaFormat2.f9393i;
    }

    @Override // c4.w
    public final void u(MediaCodec mediaCodec, boolean z10, android.media.MediaFormat mediaFormat, MediaCrypto mediaCrypto) {
        int i10;
        if (!mediaFormat.containsKey("max-input-size")) {
            int integer = mediaFormat.getInteger("height");
            if (z10 && mediaFormat.containsKey("max-height")) {
                integer = Math.max(integer, mediaFormat.getInteger("max-height"));
            }
            int integer2 = mediaFormat.getInteger("width");
            if (z10 && mediaFormat.containsKey("max-width")) {
                integer2 = Math.max(integer, mediaFormat.getInteger("max-width"));
            }
            String string = mediaFormat.getString("mime");
            string.getClass();
            int i11 = 4;
            switch (string) {
                case "video/3gpp":
                case "video/mp4v-es":
                case "video/x-vnd.on2.vp8":
                    i10 = integer2 * integer;
                    i11 = 2;
                    mediaFormat.setInteger("max-input-size", (i10 * 3) / (i11 * 2));
                    break;
                case "video/hevc":
                case "video/x-vnd.on2.vp9":
                    i10 = integer2 * integer;
                    mediaFormat.setInteger("max-input-size", (i10 * 3) / (i11 * 2));
                    break;
                case "video/avc":
                    if (!"BRAVIA 4K 2015".equals(b5.r.f4542d)) {
                        i10 = ((integer + 15) / 16) * ((integer2 + 15) / 16) * 256;
                        i11 = 2;
                        mediaFormat.setInteger("max-input-size", (i10 * 3) / (i11 * 2));
                        break;
                    }
                    break;
            }
        }
        mediaCodec.configure(mediaFormat, this.Y, mediaCrypto, 0);
    }

    @Override // c4.w
    public final boolean y(s.a aVar, MediaFormat mediaFormat) throws x.b {
        String str = mediaFormat.f9386b;
        if (b5.i.d(str).equals(MimeTypes.BASE_TYPE_VIDEO)) {
            if ("video/x-unknown".equals(str)) {
                return true;
            }
            aVar.getClass();
            if (x.a(str, false) != null) {
                return true;
            }
        }
        return false;
    }
}
