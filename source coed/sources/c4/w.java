package c4;

import android.media.MediaCodec;
import android.media.MediaCrypto;
import android.os.Handler;
import android.os.SystemClock;
import com.google.android.exoplayer.ColorInfo;
import com.google.android.exoplayer.MediaFormat;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public abstract class w extends e0 {
    public static final byte[] S = b5.r.f("0000016742C00BDA259000000168CE0F13200000016588840DCE7118A0002FBF1C31C3275D78");
    public boolean A;
    public boolean B;
    public boolean C;
    public ByteBuffer[] D;
    public ByteBuffer[] E;
    public long F;
    public int G;
    public int H;
    public boolean I;
    public int J;
    public int K;
    public boolean L;
    public boolean M;
    public int N;
    public boolean O;
    public boolean P;
    public boolean Q;
    public boolean R;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final c f4860h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final s.a f4861i;
    public final c0 j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final a0 f4862k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final ArrayList f4863l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final MediaCodec.BufferInfo f4864m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final b f4865n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final boolean f4866o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final Handler f4867p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public MediaFormat f4868q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public h4.a f4869r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public MediaCodec f4870s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public boolean f4871t;
    public boolean u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public boolean f4872v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public boolean f4873w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public boolean f4874x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public boolean f4875y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public boolean f4876z;

    public static class a extends Exception {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f4877a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final boolean f4878b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final String f4879c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final String f4880d;

        public a(MediaFormat mediaFormat, x.b bVar, boolean z10, int i10) {
            super("Decoder init failed: [" + i10 + "], " + mediaFormat, bVar);
            this.f4877a = mediaFormat.f9386b;
            this.f4878b = z10;
            this.f4879c = null;
            this.f4880d = "com.google.android.exoplayer.MediaCodecTrackRenderer_" + (i10 < 0 ? "neg_" : "") + Math.abs(i10);
        }

        public a(MediaFormat mediaFormat, Exception exc, boolean z10, String str) {
            super("Decoder init failed: " + str + ", " + mediaFormat, exc);
            this.f4877a = mediaFormat.f9386b;
            this.f4878b = z10;
            this.f4879c = str;
            String diagnosticInfo = null;
            if (b5.r.f4539a >= 21 && (exc instanceof MediaCodec.CodecException)) {
                diagnosticInfo = ((MediaCodec.CodecException) exc).getDiagnosticInfo();
            }
            this.f4880d = diagnosticInfo;
        }
    }

    public interface b {
        void c(long j, long j10, String str);

        void d(a aVar);

        void s(MediaCodec.CryptoException cryptoException);
    }

    public w(d0[] d0VarArr, boolean z10, Handler handler, b bVar) {
        super(d0VarArr);
        int i10 = b5.r.f4539a;
        a1.h.f(i10 >= 16);
        this.f4861i = s.f4851a;
        this.f4867p = handler;
        this.f4865n = bVar;
        this.f4866o = i10 <= 22 && "foster".equals(b5.r.f4540b) && "NVIDIA".equals(b5.r.f4541c);
        this.f4860h = new c();
        this.j = new c0(0);
        this.f4862k = new a0();
        this.f4863l = new ArrayList();
        this.f4864m = new MediaCodec.BufferInfo();
        this.J = 0;
        this.K = 0;
    }

    public final void A(a aVar) throws h {
        Handler handler = this.f4867p;
        if (handler != null && this.f4865n != null) {
            handler.post(new t(this, aVar));
        }
        throw new h(aVar);
    }

    public void B(a0 a0Var) throws h {
        MediaFormat mediaFormat = this.f4868q;
        MediaFormat mediaFormat2 = (MediaFormat) a0Var.f4745a;
        this.f4868q = mediaFormat2;
        h4.a aVar = (h4.a) a0Var.f4746b;
        this.f4869r = aVar;
        boolean z10 = false;
        boolean z11 = aVar != null;
        if (!b5.r.a(mediaFormat2, mediaFormat) || z11) {
            if (this.f4870s == null || z11 || !t(this.f4871t, mediaFormat, this.f4868q)) {
                if (this.L) {
                    this.K = 1;
                    return;
                } else {
                    G();
                    z();
                    return;
                }
            }
            this.I = true;
            this.J = 1;
            if (this.f4873w) {
                MediaFormat mediaFormat3 = this.f4868q;
                if (mediaFormat3.f9392h == mediaFormat.f9392h && mediaFormat3.f9393i == mediaFormat.f9393i) {
                    z10 = true;
                }
            }
            this.B = z10;
        }
    }

    public abstract void C(MediaCodec mediaCodec, android.media.MediaFormat mediaFormat) throws h;

    public void D() {
    }

    public final void E() throws h {
        if (this.K == 2) {
            G();
            z();
        } else {
            this.P = true;
            D();
        }
    }

    public abstract boolean F(long j, long j10, MediaCodec mediaCodec, ByteBuffer byteBuffer, MediaCodec.BufferInfo bufferInfo, int i10, boolean z10) throws h;

    public final void G() {
        if (this.f4870s != null) {
            this.F = -1L;
            this.G = -1;
            this.H = -1;
            this.Q = false;
            this.f4863l.clear();
            this.D = null;
            this.E = null;
            this.I = false;
            this.L = false;
            this.f4871t = false;
            this.u = false;
            this.f4872v = false;
            this.f4873w = false;
            this.f4874x = false;
            this.f4875y = false;
            this.A = false;
            this.B = false;
            this.C = false;
            this.M = false;
            this.J = 0;
            this.K = 0;
            this.f4860h.getClass();
            try {
                this.f4870s.stop();
                try {
                    this.f4870s.release();
                } finally {
                    this.f4870s = null;
                }
            } catch (Throwable th2) {
                try {
                    this.f4870s.release();
                    throw th2;
                } finally {
                    this.f4870s = null;
                }
            }
        }
    }

    public boolean H() {
        return this.f4870s == null && this.f4868q != null;
    }

    @Override // c4.h0
    public boolean h() {
        return this.P;
    }

    @Override // c4.h0
    public boolean i() {
        if (this.f4868q == null || this.Q) {
            return false;
        }
        return this.N != 0 || this.H >= 0 || SystemClock.elapsedRealtime() < this.F + 1000;
    }

    @Override // c4.e0, c4.h0
    public void k() throws h {
        this.f4868q = null;
        this.f4869r = null;
        try {
            G();
        } finally {
            super.k();
        }
    }

    /* JADX WARN: Code duplicated, block: B:115:0x00f7 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:116:0x00f2 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:18:0x0037 A[PHI: r1
      0x0037: PHI (r1v16 long) = (r1v4 long), (r1v17 long) binds: [B:90:0x0142, B:17:0x0035] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:33:0x006a  */
    /* JADX WARN: Code duplicated, block: B:40:0x0089  */
    /* JADX WARN: Code duplicated, block: B:42:0x008d  */
    /* JADX WARN: Code duplicated, block: B:46:0x009f  */
    /* JADX WARN: Code duplicated, block: B:48:0x00a2  */
    /* JADX WARN: Code duplicated, block: B:49:0x00ae A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:50:0x00b0  */
    /* JADX WARN: Code duplicated, block: B:57:0x00c1  */
    /* JADX WARN: Code duplicated, block: B:59:0x00c6  */
    /* JADX WARN: Code duplicated, block: B:60:0x00d0  */
    /* JADX WARN: Code duplicated, block: B:62:0x00d6  */
    /* JADX WARN: Code duplicated, block: B:63:0x00db  */
    /* JADX WARN: Code duplicated, block: B:65:0x00e4  */
    /* JADX WARN: Code duplicated, block: B:68:0x00f4 A[LOOP:2: B:64:0x00e2->B:68:0x00f4, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:84:0x0129  */
    /* JADX WARN: Code duplicated, block: B:86:0x0135  */
    /* JADX WARN: Code duplicated, block: B:88:0x013c  */
    /* JADX WARN: Code duplicated, block: B:91:0x0144 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:92:0x0146  */
    @Override // c4.e0
    public final void q(long j, long j10, boolean z10) throws h {
        int i10;
        int i11;
        long j11;
        int size;
        int i12;
        int i13;
        boolean z11;
        long j12;
        boolean zF;
        boolean z12;
        android.media.MediaFormat outputFormat;
        if (z10) {
            i10 = this.N;
            if (i10 == 0) {
                i10 = 1;
            }
        } else {
            i10 = 0;
        }
        this.N = i10;
        if (this.f4868q == null) {
            a0 a0Var = this.f4862k;
            if (this.f4765e.p(this.f4766f, j, a0Var, null) == -4) {
                B(a0Var);
            }
        }
        z();
        if (this.f4870s != null) {
            do {
                ArrayList arrayList = this.f4863l;
                c cVar = this.f4860h;
                MediaCodec.BufferInfo bufferInfo = this.f4864m;
                if (this.P) {
                    j12 = j;
                    z12 = false;
                } else if (this.H >= 0) {
                    i11 = this.H;
                    if (i11 == -2) {
                        outputFormat = this.f4870s.getOutputFormat();
                        if (!this.f4873w && outputFormat.getInteger("width") == 32 && outputFormat.getInteger("height") == 32) {
                            this.C = true;
                        } else {
                            if (this.A) {
                                outputFormat.setInteger("channel-count", 1);
                            }
                            C(this.f4870s, outputFormat);
                            cVar.getClass();
                        }
                    } else if (i11 == -3) {
                        this.E = this.f4870s.getOutputBuffers();
                        cVar.getClass();
                    } else if (i11 < 0) {
                        if (this.f4874x && (this.O || this.K == 2)) {
                            E();
                        }
                        j12 = j;
                        z12 = false;
                    } else {
                        if (this.C) {
                            this.C = false;
                            this.f4870s.releaseOutputBuffer(i11, false);
                            this.H = -1;
                        } else {
                            if ((bufferInfo.flags & 4) != 0) {
                                E();
                            } else {
                                j11 = bufferInfo.presentationTimeUs;
                                size = arrayList.size();
                                i12 = 0;
                                while (true) {
                                    if (i12 < size) {
                                        i13 = -1;
                                        break;
                                    } else {
                                        if (((Long) arrayList.get(i12)).longValue() == j11) {
                                            i13 = i12;
                                            break;
                                        }
                                        i12++;
                                    }
                                }
                                if (this.f4876z || !this.M) {
                                    MediaCodec mediaCodec = this.f4870s;
                                    ByteBuffer[] byteBufferArr = this.E;
                                    int i14 = this.H;
                                    ByteBuffer byteBuffer = byteBufferArr[i14];
                                    MediaCodec.BufferInfo bufferInfo2 = this.f4864m;
                                    if (i13 != -1) {
                                        z11 = true;
                                    } else {
                                        z11 = false;
                                    }
                                    j12 = j;
                                    zF = F(j12, j10, mediaCodec, byteBuffer, bufferInfo2, i14, z11);
                                } else {
                                    try {
                                        MediaCodec mediaCodec2 = this.f4870s;
                                        ByteBuffer[] byteBufferArr2 = this.E;
                                        int i15 = this.H;
                                        zF = F(j, j10, mediaCodec2, byteBufferArr2[i15], this.f4864m, i15, i13 != -1);
                                        j12 = j;
                                    } catch (IllegalStateException unused) {
                                        E();
                                        if (this.P) {
                                            G();
                                        }
                                        j12 = j;
                                    }
                                }
                                if (zF) {
                                    if (i13 != -1) {
                                        arrayList.remove(i13);
                                    }
                                    this.H = -1;
                                } else {
                                    z12 = false;
                                }
                            }
                            j12 = j;
                            z12 = false;
                        }
                        z12 = true;
                    }
                    j12 = j;
                    z12 = true;
                } else {
                    if (this.f4876z && this.M) {
                        try {
                            this.H = this.f4870s.dequeueOutputBuffer(bufferInfo, 0L);
                        } catch (IllegalStateException unused2) {
                            E();
                            if (this.P) {
                                G();
                            }
                        }
                    } else {
                        this.H = this.f4870s.dequeueOutputBuffer(bufferInfo, 0L);
                    }
                    i11 = this.H;
                    if (i11 == -2) {
                        outputFormat = this.f4870s.getOutputFormat();
                        if (!this.f4873w) {
                            if (this.A) {
                                outputFormat.setInteger("channel-count", 1);
                            }
                            C(this.f4870s, outputFormat);
                            cVar.getClass();
                        } else {
                            if (this.A) {
                                outputFormat.setInteger("channel-count", 1);
                            }
                            C(this.f4870s, outputFormat);
                            cVar.getClass();
                        }
                    } else if (i11 == -3) {
                        this.E = this.f4870s.getOutputBuffers();
                        cVar.getClass();
                    } else if (i11 < 0) {
                        if (this.f4874x) {
                            E();
                        }
                        j12 = j;
                        z12 = false;
                    } else {
                        if (this.C) {
                            this.C = false;
                            this.f4870s.releaseOutputBuffer(i11, false);
                            this.H = -1;
                        } else {
                            if ((bufferInfo.flags & 4) != 0) {
                                E();
                            } else {
                                j11 = bufferInfo.presentationTimeUs;
                                size = arrayList.size();
                                i12 = 0;
                                while (true) {
                                    if (i12 < size) {
                                        i13 = -1;
                                        break;
                                    } else {
                                        if (((Long) arrayList.get(i12)).longValue() == j11) {
                                            i13 = i12;
                                            break;
                                        }
                                        i12++;
                                    }
                                }
                                if (this.f4876z) {
                                    MediaCodec mediaCodec3 = this.f4870s;
                                    ByteBuffer[] byteBufferArr3 = this.E;
                                    int i16 = this.H;
                                    ByteBuffer byteBuffer2 = byteBufferArr3[i16];
                                    MediaCodec.BufferInfo bufferInfo3 = this.f4864m;
                                    if (i13 != -1) {
                                        z11 = true;
                                    } else {
                                        z11 = false;
                                    }
                                    j12 = j;
                                    zF = F(j12, j10, mediaCodec3, byteBuffer2, bufferInfo3, i16, z11);
                                } else {
                                    MediaCodec mediaCodec4 = this.f4870s;
                                    ByteBuffer[] byteBufferArr4 = this.E;
                                    int i17 = this.H;
                                    ByteBuffer byteBuffer3 = byteBufferArr4[i17];
                                    MediaCodec.BufferInfo bufferInfo4 = this.f4864m;
                                    if (i13 != -1) {
                                        z11 = true;
                                    } else {
                                        z11 = false;
                                    }
                                    j12 = j;
                                    zF = F(j12, j10, mediaCodec4, byteBuffer3, bufferInfo4, i17, z11);
                                }
                                if (zF) {
                                    if (i13 != -1) {
                                        arrayList.remove(i13);
                                    }
                                    this.H = -1;
                                } else {
                                    z12 = false;
                                }
                            }
                            j12 = j;
                            z12 = false;
                        }
                        z12 = true;
                    }
                    j12 = j;
                    z12 = true;
                }
            } while (z12);
            if (v(j12, true)) {
                while (v(j12, false)) {
                }
            }
        }
        synchronized (this.f4860h) {
        }
    }

    @Override // c4.e0
    public final boolean r(MediaFormat mediaFormat) throws x.b {
        return y(this.f4861i, mediaFormat);
    }

    @Override // c4.e0
    public void s(long j) throws h {
        this.N = 0;
        this.O = false;
        this.P = false;
        if (this.f4870s != null) {
            this.F = -1L;
            this.G = -1;
            this.H = -1;
            this.R = true;
            this.Q = false;
            this.f4863l.clear();
            this.B = false;
            this.C = false;
            if (this.f4872v || ((this.f4875y && this.M) || this.K != 0)) {
                G();
                z();
            } else {
                this.f4870s.flush();
                this.L = false;
            }
            if (!this.I || this.f4868q == null) {
                return;
            }
            this.J = 1;
        }
    }

    public boolean t(boolean z10, MediaFormat mediaFormat, MediaFormat mediaFormat2) {
        return false;
    }

    public abstract void u(MediaCodec mediaCodec, boolean z10, android.media.MediaFormat mediaFormat, MediaCrypto mediaCrypto);

    /* JADX WARN: Code duplicated, block: B:104:0x0170  */
    /* JADX WARN: Code duplicated, block: B:107:0x0185  */
    /* JADX WARN: Code duplicated, block: B:108:0x0187  */
    /* JADX WARN: Code duplicated, block: B:110:0x018a A[Catch: CryptoException -> 0x0194, TryCatch #1 {CryptoException -> 0x0194, blocks: (B:105:0x0172, B:110:0x018a, B:114:0x0198, B:121:0x01ae, B:123:0x01ce, B:117:0x019f, B:119:0x01a3, B:120:0x01a7, B:122:0x01c2), top: B:133:0x0172 }] */
    /* JADX WARN: Code duplicated, block: B:114:0x0198 A[Catch: CryptoException -> 0x0194, TryCatch #1 {CryptoException -> 0x0194, blocks: (B:105:0x0172, B:110:0x018a, B:114:0x0198, B:121:0x01ae, B:123:0x01ce, B:117:0x019f, B:119:0x01a3, B:120:0x01a7, B:122:0x01c2), top: B:133:0x0172 }] */
    /* JADX WARN: Code duplicated, block: B:116:0x019e  */
    /* JADX WARN: Code duplicated, block: B:117:0x019f A[Catch: CryptoException -> 0x0194, TryCatch #1 {CryptoException -> 0x0194, blocks: (B:105:0x0172, B:110:0x018a, B:114:0x0198, B:121:0x01ae, B:123:0x01ce, B:117:0x019f, B:119:0x01a3, B:120:0x01a7, B:122:0x01c2), top: B:133:0x0172 }] */
    /* JADX WARN: Code duplicated, block: B:119:0x01a3 A[Catch: CryptoException -> 0x0194, TryCatch #1 {CryptoException -> 0x0194, blocks: (B:105:0x0172, B:110:0x018a, B:114:0x0198, B:121:0x01ae, B:123:0x01ce, B:117:0x019f, B:119:0x01a3, B:120:0x01a7, B:122:0x01c2), top: B:133:0x0172 }] */
    /* JADX WARN: Code duplicated, block: B:122:0x01c2 A[Catch: CryptoException -> 0x0194, TryCatch #1 {CryptoException -> 0x0194, blocks: (B:105:0x0172, B:110:0x018a, B:114:0x0198, B:121:0x01ae, B:123:0x01ce, B:117:0x019f, B:119:0x01a3, B:120:0x01a7, B:122:0x01c2), top: B:133:0x0172 }] */
    /* JADX WARN: Code duplicated, block: B:131:0x00d5 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:135:0x0164 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:138:0x0162 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:15:0x0031  */
    /* JADX WARN: Code duplicated, block: B:18:0x0036  */
    /* JADX WARN: Code duplicated, block: B:21:0x004a  */
    /* JADX WARN: Code duplicated, block: B:23:0x004e  */
    /* JADX WARN: Code duplicated, block: B:25:0x0068  */
    /* JADX WARN: Code duplicated, block: B:27:0x006f  */
    /* JADX WARN: Code duplicated, block: B:28:0x0071  */
    /* JADX WARN: Code duplicated, block: B:30:0x0075  */
    /* JADX WARN: Code duplicated, block: B:33:0x0080 A[LOOP:1: B:31:0x0076->B:33:0x0080, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:43:0x00ac  */
    /* JADX WARN: Code duplicated, block: B:45:0x00af  */
    /* JADX WARN: Code duplicated, block: B:47:0x00b3  */
    /* JADX WARN: Code duplicated, block: B:50:0x00bc  */
    /* JADX WARN: Code duplicated, block: B:52:0x00c2  */
    /* JADX WARN: Code duplicated, block: B:54:0x00c6  */
    /* JADX WARN: Code duplicated, block: B:57:0x00d1  */
    /* JADX WARN: Code duplicated, block: B:61:0x00d9  */
    /* JADX WARN: Code duplicated, block: B:62:0x00db A[Catch: CryptoException -> 0x00ed, TRY_LEAVE, TryCatch #0 {CryptoException -> 0x00ed, blocks: (B:59:0x00d5, B:62:0x00db), top: B:131:0x00d5 }] */
    /* JADX WARN: Code duplicated, block: B:70:0x0100  */
    /* JADX WARN: Code duplicated, block: B:72:0x0104  */
    /* JADX WARN: Code duplicated, block: B:74:0x0109  */
    /* JADX WARN: Code duplicated, block: B:75:0x010c  */
    /* JADX WARN: Code duplicated, block: B:77:0x0113  */
    /* JADX WARN: Code duplicated, block: B:79:0x0116  */
    /* JADX WARN: Code duplicated, block: B:81:0x011b  */
    /* JADX WARN: Code duplicated, block: B:82:0x011d  */
    /* JADX WARN: Code duplicated, block: B:85:0x0124 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:89:0x0132  */
    /* JADX WARN: Code duplicated, block: B:91:0x013b  */
    /* JADX WARN: Code duplicated, block: B:92:0x013d  */
    /* JADX WARN: Code duplicated, block: B:95:0x015b A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:96:0x015d  */
    /* JADX WARN: Code duplicated, block: B:98:0x0161  */
    public final boolean v(long j, boolean z10) throws h {
        boolean z11;
        a0 a0Var;
        int iP;
        int i10;
        boolean z12;
        int iPosition;
        int i11;
        long j10;
        boolean z13;
        MediaCodec.CryptoInfo cryptoInfo;
        ByteBuffer byteBuffer;
        int iPosition2;
        int i12;
        int i13;
        int i14;
        int i15;
        if (!this.O && this.K != 2) {
            int i16 = this.G;
            c0 c0Var = this.j;
            if (i16 < 0) {
                int iDequeueInputBuffer = this.f4870s.dequeueInputBuffer(0L);
                this.G = iDequeueInputBuffer;
                if (iDequeueInputBuffer >= 0) {
                    c0Var.f4750b = this.D[iDequeueInputBuffer];
                    c0Var.a();
                    if (this.K == 1) {
                        if (!this.f4874x) {
                            this.M = true;
                            this.f4870s.queueInputBuffer(this.G, 0, 0, 0L, 4);
                            this.G = -1;
                        }
                        this.K = 2;
                        return false;
                    }
                    if (this.B) {
                        this.B = false;
                        ByteBuffer byteBuffer2 = c0Var.f4750b;
                        byte[] bArr = S;
                        byteBuffer2.put(bArr);
                        this.f4870s.queueInputBuffer(this.G, 0, bArr.length, 0L, 0);
                        this.G = -1;
                        this.L = true;
                        return true;
                    }
                    z11 = this.Q;
                    a0Var = this.f4862k;
                    if (z11) {
                        iP = -3;
                    } else {
                        if (this.J == 1) {
                            for (i10 = 0; i10 < this.f4868q.f9390f.size(); i10++) {
                                c0Var.f4750b.put(this.f4868q.f9390f.get(i10));
                            }
                            this.J = 2;
                        }
                        iP = this.f4765e.p(this.f4766f, j, a0Var, c0Var);
                        if (z10 && this.N == 1 && iP == -2) {
                            this.N = 2;
                        }
                    }
                    if (iP != -2) {
                        if (iP == -4) {
                            if (this.J == 2) {
                                c0Var.a();
                                this.J = 1;
                            }
                            B(a0Var);
                            return true;
                        }
                        b bVar = this.f4865n;
                        Handler handler = this.f4867p;
                        if (iP == -1) {
                            if (!this.R) {
                                if ((c0Var.f4752d & 2) != 0) {
                                    z12 = true;
                                } else {
                                    z12 = false;
                                }
                                this.Q = false;
                                if (this.u && !z12) {
                                    byteBuffer = c0Var.f4750b;
                                    iPosition2 = byteBuffer.position();
                                    i12 = 0;
                                    i13 = 0;
                                    while (true) {
                                        i14 = i12 + 1;
                                        if (i14 < iPosition2) {
                                            byteBuffer.clear();
                                            break;
                                        }
                                        i15 = byteBuffer.get(i12) & 255;
                                        if (i13 == 3) {
                                            if (i15 == 1 && (byteBuffer.get(i14) & 31) == 7) {
                                                ByteBuffer byteBufferDuplicate = byteBuffer.duplicate();
                                                byteBufferDuplicate.position(i12 - 3);
                                                byteBufferDuplicate.limit(iPosition2);
                                                byteBuffer.position(0);
                                                byteBuffer.put(byteBufferDuplicate);
                                                break;
                                            }
                                        } else if (i15 == 0) {
                                            i13++;
                                        }
                                        if (i15 != 0) {
                                            i13 = 0;
                                        }
                                        i12 = i14;
                                    }
                                    if (c0Var.f4750b.position() != 0) {
                                        this.u = false;
                                    }
                                }
                                try {
                                    iPosition = c0Var.f4750b.position();
                                    i11 = iPosition - c0Var.f4751c;
                                    j10 = c0Var.f4753e;
                                    if ((c0Var.f4752d & 134217728) != 0) {
                                        z13 = true;
                                    } else {
                                        z13 = false;
                                    }
                                    if (z13) {
                                        this.f4863l.add(Long.valueOf(j10));
                                    }
                                    if (z12) {
                                        cryptoInfo = c0Var.f4749a.f4758d;
                                        if (i11 != 0) {
                                            if (cryptoInfo.numBytesOfClearData == null) {
                                                cryptoInfo.numBytesOfClearData = new int[1];
                                            }
                                            int[] iArr = cryptoInfo.numBytesOfClearData;
                                            iArr[0] = iArr[0] + i11;
                                        }
                                        this.f4870s.queueSecureInputBuffer(this.G, 0, cryptoInfo, j10, 0);
                                    } else {
                                        this.f4870s.queueInputBuffer(this.G, 0, iPosition, j10, 0);
                                    }
                                    this.G = -1;
                                    this.L = true;
                                    this.J = 0;
                                    this.f4860h.getClass();
                                    return true;
                                } catch (MediaCodec.CryptoException e10) {
                                    if (handler != null && bVar != null) {
                                        handler.post(new u(this, e10));
                                    }
                                    throw new h(e10);
                                }
                            }
                            if ((c0Var.f4752d & 1) != 0) {
                                this.R = false;
                                if ((c0Var.f4752d & 2) != 0) {
                                    z12 = true;
                                } else {
                                    z12 = false;
                                }
                                this.Q = false;
                                if (this.u) {
                                    byteBuffer = c0Var.f4750b;
                                    iPosition2 = byteBuffer.position();
                                    i12 = 0;
                                    i13 = 0;
                                    while (true) {
                                        i14 = i12 + 1;
                                        if (i14 < iPosition2) {
                                            byteBuffer.clear();
                                            break;
                                        }
                                        i15 = byteBuffer.get(i12) & 255;
                                        if (i13 == 3) {
                                            if (i15 == 1) {
                                                ByteBuffer byteBufferDuplicate2 = byteBuffer.duplicate();
                                                byteBufferDuplicate2.position(i12 - 3);
                                                byteBufferDuplicate2.limit(iPosition2);
                                                byteBuffer.position(0);
                                                byteBuffer.put(byteBufferDuplicate2);
                                                break;
                                            }
                                        } else if (i15 == 0) {
                                            i13++;
                                        }
                                        if (i15 != 0) {
                                            i13 = 0;
                                        }
                                        i12 = i14;
                                    }
                                    if (c0Var.f4750b.position() != 0) {
                                        this.u = false;
                                    }
                                }
                                iPosition = c0Var.f4750b.position();
                                i11 = iPosition - c0Var.f4751c;
                                j10 = c0Var.f4753e;
                                if ((c0Var.f4752d & 134217728) != 0) {
                                    z13 = true;
                                } else {
                                    z13 = false;
                                }
                                if (z13) {
                                    this.f4863l.add(Long.valueOf(j10));
                                }
                                if (z12) {
                                    cryptoInfo = c0Var.f4749a.f4758d;
                                    if (i11 != 0) {
                                        if (cryptoInfo.numBytesOfClearData == null) {
                                            cryptoInfo.numBytesOfClearData = new int[1];
                                        }
                                        int[] iArr2 = cryptoInfo.numBytesOfClearData;
                                        iArr2[0] = iArr2[0] + i11;
                                    }
                                    this.f4870s.queueSecureInputBuffer(this.G, 0, cryptoInfo, j10, 0);
                                } else {
                                    this.f4870s.queueInputBuffer(this.G, 0, iPosition, j10, 0);
                                }
                                this.G = -1;
                                this.L = true;
                                this.J = 0;
                                this.f4860h.getClass();
                                return true;
                            }
                            c0Var.a();
                            if (this.J == 2) {
                                this.J = 1;
                                return true;
                            }
                            return true;
                        }
                        if (this.J == 2) {
                            c0Var.a();
                            this.J = 1;
                        }
                        this.O = true;
                        if (!this.L) {
                            E();
                            return false;
                        }
                        try {
                            if (this.f4874x) {
                                this.M = true;
                                this.f4870s.queueInputBuffer(this.G, 0, 0, 0L, 4);
                                this.G = -1;
                                return false;
                            }
                        } catch (MediaCodec.CryptoException e11) {
                            if (handler != null && bVar != null) {
                                handler.post(new u(this, e11));
                            }
                            throw new h(e11);
                        }
                    }
                }
            } else {
                if (this.K == 1) {
                    if (!this.f4874x) {
                        this.M = true;
                        this.f4870s.queueInputBuffer(this.G, 0, 0, 0L, 4);
                        this.G = -1;
                    }
                    this.K = 2;
                    return false;
                }
                if (this.B) {
                    this.B = false;
                    ByteBuffer byteBuffer3 = c0Var.f4750b;
                    byte[] bArr2 = S;
                    byteBuffer3.put(bArr2);
                    this.f4870s.queueInputBuffer(this.G, 0, bArr2.length, 0L, 0);
                    this.G = -1;
                    this.L = true;
                    return true;
                }
                z11 = this.Q;
                a0Var = this.f4862k;
                if (z11) {
                    iP = -3;
                } else {
                    if (this.J == 1) {
                        while (i10 < this.f4868q.f9390f.size()) {
                            c0Var.f4750b.put(this.f4868q.f9390f.get(i10));
                        }
                        this.J = 2;
                    }
                    iP = this.f4765e.p(this.f4766f, j, a0Var, c0Var);
                    if (z10) {
                        this.N = 2;
                    }
                }
                if (iP != -2) {
                    if (iP == -4) {
                        if (this.J == 2) {
                            c0Var.a();
                            this.J = 1;
                        }
                        B(a0Var);
                        return true;
                    }
                    b bVar2 = this.f4865n;
                    Handler handler2 = this.f4867p;
                    if (iP == -1) {
                        if (!this.R) {
                            if ((c0Var.f4752d & 2) != 0) {
                                z12 = true;
                            } else {
                                z12 = false;
                            }
                            this.Q = false;
                            if (this.u) {
                                byteBuffer = c0Var.f4750b;
                                iPosition2 = byteBuffer.position();
                                i12 = 0;
                                i13 = 0;
                                while (true) {
                                    i14 = i12 + 1;
                                    if (i14 < iPosition2) {
                                        byteBuffer.clear();
                                        break;
                                    }
                                    i15 = byteBuffer.get(i12) & 255;
                                    if (i13 == 3) {
                                        if (i15 == 1) {
                                            ByteBuffer byteBufferDuplicate3 = byteBuffer.duplicate();
                                            byteBufferDuplicate3.position(i12 - 3);
                                            byteBufferDuplicate3.limit(iPosition2);
                                            byteBuffer.position(0);
                                            byteBuffer.put(byteBufferDuplicate3);
                                            break;
                                        }
                                    } else if (i15 == 0) {
                                        i13++;
                                    }
                                    if (i15 != 0) {
                                        i13 = 0;
                                    }
                                    i12 = i14;
                                }
                                if (c0Var.f4750b.position() != 0) {
                                    this.u = false;
                                }
                            }
                            iPosition = c0Var.f4750b.position();
                            i11 = iPosition - c0Var.f4751c;
                            j10 = c0Var.f4753e;
                            if ((c0Var.f4752d & 134217728) != 0) {
                                z13 = true;
                            } else {
                                z13 = false;
                            }
                            if (z13) {
                                this.f4863l.add(Long.valueOf(j10));
                            }
                            if (z12) {
                                cryptoInfo = c0Var.f4749a.f4758d;
                                if (i11 != 0) {
                                    if (cryptoInfo.numBytesOfClearData == null) {
                                        cryptoInfo.numBytesOfClearData = new int[1];
                                    }
                                    int[] iArr3 = cryptoInfo.numBytesOfClearData;
                                    iArr3[0] = iArr3[0] + i11;
                                }
                                this.f4870s.queueSecureInputBuffer(this.G, 0, cryptoInfo, j10, 0);
                            } else {
                                this.f4870s.queueInputBuffer(this.G, 0, iPosition, j10, 0);
                            }
                            this.G = -1;
                            this.L = true;
                            this.J = 0;
                            this.f4860h.getClass();
                            return true;
                        }
                        if ((c0Var.f4752d & 1) != 0) {
                            this.R = false;
                            if ((c0Var.f4752d & 2) != 0) {
                                z12 = true;
                            } else {
                                z12 = false;
                            }
                            this.Q = false;
                            if (this.u) {
                                byteBuffer = c0Var.f4750b;
                                iPosition2 = byteBuffer.position();
                                i12 = 0;
                                i13 = 0;
                                while (true) {
                                    i14 = i12 + 1;
                                    if (i14 < iPosition2) {
                                        byteBuffer.clear();
                                        break;
                                    }
                                    i15 = byteBuffer.get(i12) & 255;
                                    if (i13 == 3) {
                                        if (i15 == 1) {
                                            ByteBuffer byteBufferDuplicate4 = byteBuffer.duplicate();
                                            byteBufferDuplicate4.position(i12 - 3);
                                            byteBufferDuplicate4.limit(iPosition2);
                                            byteBuffer.position(0);
                                            byteBuffer.put(byteBufferDuplicate4);
                                            break;
                                        }
                                    } else if (i15 == 0) {
                                        i13++;
                                    }
                                    if (i15 != 0) {
                                        i13 = 0;
                                    }
                                    i12 = i14;
                                }
                                if (c0Var.f4750b.position() != 0) {
                                    this.u = false;
                                }
                            }
                            iPosition = c0Var.f4750b.position();
                            i11 = iPosition - c0Var.f4751c;
                            j10 = c0Var.f4753e;
                            if ((c0Var.f4752d & 134217728) != 0) {
                                z13 = true;
                            } else {
                                z13 = false;
                            }
                            if (z13) {
                                this.f4863l.add(Long.valueOf(j10));
                            }
                            if (z12) {
                                cryptoInfo = c0Var.f4749a.f4758d;
                                if (i11 != 0) {
                                    if (cryptoInfo.numBytesOfClearData == null) {
                                        cryptoInfo.numBytesOfClearData = new int[1];
                                    }
                                    int[] iArr4 = cryptoInfo.numBytesOfClearData;
                                    iArr4[0] = iArr4[0] + i11;
                                }
                                this.f4870s.queueSecureInputBuffer(this.G, 0, cryptoInfo, j10, 0);
                            } else {
                                this.f4870s.queueInputBuffer(this.G, 0, iPosition, j10, 0);
                            }
                            this.G = -1;
                            this.L = true;
                            this.J = 0;
                            this.f4860h.getClass();
                            return true;
                        }
                        c0Var.a();
                        if (this.J == 2) {
                            this.J = 1;
                            return true;
                        }
                        return true;
                    }
                    if (this.J == 2) {
                        c0Var.a();
                        this.J = 1;
                    }
                    this.O = true;
                    if (!this.L) {
                        E();
                        return false;
                    }
                    if (this.f4874x) {
                        this.M = true;
                        this.f4870s.queueInputBuffer(this.G, 0, 0, 0L, 4);
                        this.G = -1;
                        return false;
                    }
                }
            }
        }
        return false;
    }

    public e w(s.a aVar, String str, boolean z10) throws x.b {
        aVar.getClass();
        return x.a(str, z10);
    }

    public final android.media.MediaFormat x(MediaFormat mediaFormat) {
        List<byte[]> list = mediaFormat.f9390f;
        if (mediaFormat.f9407y == null) {
            android.media.MediaFormat mediaFormat2 = new android.media.MediaFormat();
            mediaFormat2.setString("mime", mediaFormat.f9386b);
            String str = mediaFormat.f9404v;
            if (str != null) {
                mediaFormat2.setString("language", str);
            }
            MediaFormat.j(mediaFormat2, "max-input-size", mediaFormat.f9388d);
            MediaFormat.j(mediaFormat2, "width", mediaFormat.f9392h);
            MediaFormat.j(mediaFormat2, "height", mediaFormat.f9393i);
            MediaFormat.j(mediaFormat2, "rotation-degrees", mediaFormat.f9395l);
            MediaFormat.j(mediaFormat2, "max-width", mediaFormat.j);
            MediaFormat.j(mediaFormat2, "max-height", mediaFormat.f9394k);
            MediaFormat.j(mediaFormat2, "channel-count", mediaFormat.f9400q);
            MediaFormat.j(mediaFormat2, "sample-rate", mediaFormat.f9401r);
            MediaFormat.j(mediaFormat2, "encoder-delay", mediaFormat.f9403t);
            MediaFormat.j(mediaFormat2, "encoder-padding", mediaFormat.u);
            for (int i10 = 0; i10 < list.size(); i10++) {
                mediaFormat2.setByteBuffer(androidx.appcompat.view.menu.r.f(i10, "csd-"), ByteBuffer.wrap(list.get(i10)));
            }
            long j = mediaFormat.f9389e;
            if (j != -1) {
                mediaFormat2.setLong("durationUs", j);
            }
            ColorInfo colorInfo = mediaFormat.f9399p;
            if (colorInfo != null) {
                MediaFormat.j(mediaFormat2, "color-transfer", colorInfo.f9382c);
                MediaFormat.j(mediaFormat2, "color-standard", colorInfo.f9380a);
                MediaFormat.j(mediaFormat2, "color-range", colorInfo.f9381b);
                byte[] bArr = colorInfo.f9383d;
                if (bArr != null) {
                    mediaFormat2.setByteBuffer("hdr-static-info", ByteBuffer.wrap(bArr));
                }
            }
            mediaFormat.f9407y = mediaFormat2;
        }
        android.media.MediaFormat mediaFormat3 = mediaFormat.f9407y;
        if (this.f4866o) {
            mediaFormat3.setInteger("auto-frc", 0);
        }
        return mediaFormat3;
    }

    public abstract boolean y(s.a aVar, MediaFormat mediaFormat) throws x.b;

    /* JADX WARN: Code duplicated, block: B:63:0x00d3  */
    public final void z() throws h {
        boolean z10;
        w wVar;
        if (!H()) {
            return;
        }
        String str = this.f4868q.f9386b;
        if (this.f4869r != null) {
            throw new h("Media requires a DrmSessionManager");
        }
        try {
            e eVarW = w(this.f4861i, str, false);
            if (eVarW == null) {
                A(new a(this.f4868q, (x.b) null, false, -49999));
                throw null;
            }
            String str2 = eVarW.f4759a;
            boolean z11 = eVarW.f4761c;
            this.f4871t = z11 && !(b5.r.f4539a <= 19 && b5.r.f4542d.equals("ODROID-XU3") && ("OMX.Exynos.AVC.Decoder".equals(str2) || "OMX.Exynos.AVC.Decoder.secure".equals(str2)));
            MediaFormat mediaFormat = this.f4868q;
            int i10 = b5.r.f4539a;
            this.u = i10 < 21 && mediaFormat.f9390f.isEmpty() && "OMX.MTK.VIDEO.DECODER.AVC".equals(str2);
            this.f4872v = i10 < 18 || (i10 == 18 && ("OMX.SEC.avc.dec".equals(str2) || "OMX.SEC.avc.dec.secure".equals(str2))) || (i10 == 19 && b5.r.f4542d.startsWith("SM-G800") && ("OMX.Exynos.avc.dec".equals(str2) || "OMX.Exynos.avc.dec.secure".equals(str2)));
            if (i10 >= 24 || !("OMX.Nvidia.h264.decode".equals(str2) || "OMX.Nvidia.h264.decode.secure".equals(str2))) {
                z10 = false;
            } else {
                String str3 = b5.r.f4540b;
                if (str3.equals("flounder") || str3.equals("flounder_lte") || str3.equals("grouper") || str3.equals("tilapia")) {
                    z10 = true;
                } else {
                    z10 = false;
                }
            }
            this.f4873w = z10;
            this.f4874x = i10 <= 17 && ("OMX.rk.video_decoder.avc".equals(str2) || "OMX.allwinner.video.decoder.avc".equals(str2));
            this.f4875y = (i10 <= 23 && "OMX.google.vorbis.decoder".equals(str2)) || (i10 <= 19 && "hb2000".equals(b5.r.f4540b) && ("OMX.amlogic.avc.decoder.awesome".equals(str2) || "OMX.amlogic.avc.decoder.awesome.secure".equals(str2)));
            this.f4876z = i10 == 21 && "OMX.google.aac.decoder".equals(str2);
            this.A = i10 <= 18 && this.f4868q.f9400q == 1 && "OMX.MTK.AUDIO.DECODER.MP3".equals(str2);
            try {
                long jElapsedRealtime = SystemClock.elapsedRealtime();
                MediaCodec mediaCodecCreateByCodecName = MediaCodec.createByCodecName(str2);
                this.f4870s = mediaCodecCreateByCodecName;
                u(mediaCodecCreateByCodecName, z11, x(this.f4868q), null);
                this.f4870s.start();
                long jElapsedRealtime2 = SystemClock.elapsedRealtime();
                long j = jElapsedRealtime2 - jElapsedRealtime;
                Handler handler = this.f4867p;
                if (handler == null || this.f4865n == null) {
                    wVar = this;
                } else {
                    wVar = this;
                    try {
                        handler.post(new v(wVar, str2, jElapsedRealtime2, j));
                    } catch (Exception e10) {
                        e = e10;
                        A(new a(wVar.f4868q, e, false, str2));
                        throw null;
                    }
                }
                wVar.D = wVar.f4870s.getInputBuffers();
                wVar.E = wVar.f4870s.getOutputBuffers();
                wVar.F = wVar.f4793a == 3 ? SystemClock.elapsedRealtime() : -1L;
                wVar.G = -1;
                wVar.H = -1;
                wVar.R = true;
                wVar.f4860h.getClass();
            } catch (Exception e11) {
                e = e11;
                wVar = this;
            }
        } catch (x.b e12) {
            A(new a(this.f4868q, e12, false, -49998));
            throw null;
        }
    }
}
