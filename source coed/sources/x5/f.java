package x5;

import android.annotation.TargetApi;
import android.media.MediaCodec;
import android.media.MediaCrypto;
import android.media.MediaCryptoException;
import android.media.MediaFormat;
import android.os.Bundle;
import android.os.SystemClock;
import androidx.appcompat.widget.x;
import c5.m;
import c5.p0;
import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.drm.DrmInitData;
import com.huawei.hms.ads.br;
import d7.f0;
import d7.j0;
import d7.p;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

/* JADX INFO: loaded from: classes.dex */
public abstract class f extends com.google.android.exoplayer2.a {

    /* JADX INFO: renamed from: u0, reason: collision with root package name */
    public static final byte[] f36726u0 = {0, 0, 1, 103, 66, -64, 11, -38, 37, -112, 0, 0, 1, 104, -50, 15, 19, 32, 0, 0, 1, 101, -120, -124, 13, -50, 113, 24, -96, 0, 47, -65, 28, 49, -61, 39, 93, 120};
    public Format A;
    public MediaFormat B;
    public boolean C;
    public float D;
    public ArrayDeque<e> E;
    public a F;
    public e G;
    public int H;
    public boolean I;
    public boolean J;
    public boolean K;
    public boolean L;
    public boolean M;
    public boolean N;
    public boolean O;
    public boolean P;
    public boolean Q;
    public boolean R;
    public b S;
    public long T;
    public int U;
    public int V;
    public ByteBuffer W;
    public boolean X;
    public boolean Y;
    public boolean Z;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final k.a f36727a;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public boolean f36728a0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final a9.b f36729b;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public boolean f36730b0;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean f36731c;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public boolean f36732c0;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final float f36733d;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public int f36734d0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final f5.g f36735e;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public int f36736e0;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final f5.g f36737f;

    /* JADX INFO: renamed from: f0, reason: collision with root package name */
    public int f36738f0;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final f5.g f36739g;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public boolean f36740g0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final x5.a f36741h;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public boolean f36742h0;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final f0<Format> f36743i;

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public boolean f36744i0;
    public final ArrayList<Long> j;

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public long f36745j0;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final MediaCodec.BufferInfo f36746k;

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    public long f36747k0;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final long[] f36748l;

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public boolean f36749l0;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final long[] f36750m;

    /* JADX INFO: renamed from: m0, reason: collision with root package name */
    public boolean f36751m0;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final long[] f36752n;

    /* JADX INFO: renamed from: n0, reason: collision with root package name */
    public boolean f36753n0;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public Format f36754o;
    public boolean o0;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public Format f36755p;

    /* JADX INFO: renamed from: p0, reason: collision with root package name */
    public m f36756p0;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public com.google.android.exoplayer2.drm.c f36757q;

    /* JADX INFO: renamed from: q0, reason: collision with root package name */
    public f5.e f36758q0;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public com.google.android.exoplayer2.drm.c f36759r;

    /* JADX INFO: renamed from: r0, reason: collision with root package name */
    public long f36760r0;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public MediaCrypto f36761s;

    /* JADX INFO: renamed from: s0, reason: collision with root package name */
    public long f36762s0;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public boolean f36763t;

    /* JADX INFO: renamed from: t0, reason: collision with root package name */
    public int f36764t0;
    public boolean u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public h5.a f36765v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public final long f36766w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public float f36767x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public float f36768y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public c f36769z;

    public static class a extends Exception {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f36770a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final boolean f36771b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final e f36772c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final String f36773d;

        public a(Format format, i.b bVar, boolean z10, int i10) {
            this("Decoder init failed: [" + i10 + "], " + format, bVar, format.f9425l, z10, null, "com.google.android.exoplayer2.mediacodec.MediaCodecRenderer_" + (i10 < 0 ? "neg_" : "") + Math.abs(i10));
        }

        public a(String str, Throwable th2, String str2, boolean z10, e eVar, String str3) {
            super(str, th2);
            this.f36770a = str2;
            this.f36771b = z10;
            this.f36772c = eVar;
            this.f36773d = str3;
        }
    }

    public f(boolean z10, int i10, float f10) {
        super(i10);
        this.f36727a = c.b.f36717a;
        this.f36729b = g.f36774a9;
        this.f36731c = z10;
        this.f36733d = f10;
        this.f36735e = new f5.g(0, 0);
        this.f36737f = new f5.g(0, 0);
        this.f36739g = new f5.g(2, 0);
        x5.a aVar = new x5.a(2, 0);
        aVar.f36709k = 32;
        this.f36741h = aVar;
        this.f36743i = new f0();
        this.j = new ArrayList<>();
        this.f36746k = new MediaCodec.BufferInfo();
        this.f36767x = 1.0f;
        this.f36768y = 1.0f;
        this.f36766w = -9223372036854775807L;
        this.f36748l = new long[10];
        this.f36750m = new long[10];
        this.f36752n = new long[10];
        this.f36760r0 = -9223372036854775807L;
        this.f36762s0 = -9223372036854775807L;
        aVar.i(0);
        aVar.f22713c.order(ByteOrder.nativeOrder());
        this.D = -1.0f;
        this.H = 0;
        this.f36734d0 = 0;
        this.U = -1;
        this.V = -1;
        this.T = -9223372036854775807L;
        this.f36745j0 = -9223372036854775807L;
        this.f36747k0 = -9223372036854775807L;
        this.f36736e0 = 0;
        this.f36738f0 = 0;
    }

    public final boolean A(int i10) throws m {
        p0 formatHolder = getFormatHolder();
        f5.g gVar = this.f36735e;
        gVar.f();
        int source = readSource(formatHolder, gVar, i10 | 4);
        if (source == -5) {
            v(formatHolder);
            return true;
        }
        if (source != -4 || !gVar.g(4)) {
            return false;
        }
        this.f36749l0 = true;
        processEndOfStream();
        return false;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void B() {
        try {
            c cVar = this.f36769z;
            if (cVar != null) {
                cVar.release();
                this.f36758q0.getClass();
                u(this.G.f36719a);
            }
            this.f36769z = null;
            try {
                MediaCrypto mediaCrypto = this.f36761s;
                if (mediaCrypto != null) {
                    mediaCrypto.release();
                }
            } finally {
                this.f36761s = null;
                F(null);
                E();
            }
        } catch (Throwable th2) {
            this.f36769z = null;
            try {
                MediaCrypto mediaCrypto2 = this.f36761s;
                if (mediaCrypto2 != null) {
                    mediaCrypto2.release();
                }
                throw th2;
            } finally {
                this.f36761s = null;
                F(null);
                E();
            }
        }
    }

    public void C() throws m {
    }

    public void D() {
        this.U = -1;
        this.f36737f.f22713c = null;
        this.V = -1;
        this.W = null;
        this.T = -9223372036854775807L;
        this.f36742h0 = false;
        this.f36740g0 = false;
        this.P = false;
        this.Q = false;
        this.X = false;
        this.Y = false;
        this.j.clear();
        this.f36745j0 = -9223372036854775807L;
        this.f36747k0 = -9223372036854775807L;
        b bVar = this.S;
        if (bVar != null) {
            bVar.f36710a = 0L;
            bVar.f36711b = 0L;
            bVar.f36712c = false;
        }
        this.f36736e0 = 0;
        this.f36738f0 = 0;
        this.f36734d0 = this.f36732c0 ? 1 : 0;
    }

    public final void E() {
        D();
        this.f36756p0 = null;
        this.S = null;
        this.E = null;
        this.G = null;
        this.A = null;
        this.B = null;
        this.C = false;
        this.f36744i0 = false;
        this.D = -1.0f;
        this.H = 0;
        this.I = false;
        this.J = false;
        this.K = false;
        this.L = false;
        this.M = false;
        this.N = false;
        this.O = false;
        this.R = false;
        this.f36732c0 = false;
        this.f36734d0 = 0;
        this.f36763t = false;
        this.u = false;
        this.f36765v = null;
    }

    public final void F(com.google.android.exoplayer2.drm.c cVar) {
        x.h(this.f36757q, cVar);
        this.f36757q = cVar;
    }

    public boolean G(e eVar) {
        return true;
    }

    public boolean H(Format format) {
        return false;
    }

    public abstract int I(a9.b bVar, Format format) throws i.b;

    public final boolean J(Format format) throws m {
        if (j0.f21513a >= 23 && this.f36769z != null && this.f36738f0 != 3 && getState() != 0) {
            float fK = k(this.f36768y, getStreamFormats());
            float f10 = this.D;
            if (f10 != fK) {
                if (fK == -1.0f) {
                    if (this.f36740g0) {
                        this.f36736e0 = 1;
                        this.f36738f0 = 3;
                        return false;
                    }
                    B();
                    q();
                    return false;
                }
                if (f10 != -1.0f || fK > this.f36733d) {
                    Bundle bundle = new Bundle();
                    bundle.putFloat("operating-rate", fK);
                    this.f36769z.g(bundle);
                    this.D = fK;
                }
            }
        }
        return true;
    }

    public final void K() throws m {
        try {
            this.f36761s.setMediaDrmSession(m(this.f36759r).f23840b);
            F(this.f36759r);
            this.f36736e0 = 0;
            this.f36738f0 = 0;
        } catch (MediaCryptoException e10) {
            throw createRendererException(e10, this.f36754o, 6006);
        }
    }

    public final void L(long j) throws m {
        Object objF;
        Format format = (Format) this.f36743i.e(j);
        if (format == null && this.C) {
            f0<Format> f0Var = this.f36743i;
            synchronized (f0Var) {
                objF = f0Var.f21493d == 0 ? null : f0Var.f();
            }
            format = (Format) objF;
        }
        if (format != null) {
            this.f36755p = format;
        } else if (!this.C || this.f36755p == null) {
            return;
        }
        w(this.f36755p, this.B);
        this.C = false;
    }

    public final boolean a(long j, long j10) throws m {
        x5.a aVar;
        d7.a.d(!this.f36751m0);
        x5.a aVar2 = this.f36741h;
        int i10 = aVar2.j;
        if (i10 > 0) {
            aVar = aVar2;
            if (!z(j, j10, null, aVar2.f22713c, this.V, 0, i10, aVar2.f22715e, aVar2.g(Integer.MIN_VALUE), aVar2.g(4), this.f36755p)) {
                return false;
            }
            x(aVar.f36708i);
            aVar.f();
        } else {
            aVar = aVar2;
        }
        if (this.f36749l0) {
            this.f36751m0 = true;
            return false;
        }
        boolean z10 = this.f36728a0;
        f5.g gVar = this.f36739g;
        if (z10) {
            d7.a.d(aVar.k(gVar));
            this.f36728a0 = false;
        }
        if (this.f36730b0) {
            if (aVar.j > 0) {
                return true;
            }
            d();
            this.f36730b0 = false;
            q();
            if (!this.Z) {
                return false;
            }
        }
        d7.a.d(!this.f36749l0);
        p0 formatHolder = getFormatHolder();
        gVar.f();
        while (true) {
            gVar.f();
            int source = readSource(formatHolder, gVar, 0);
            if (source == -5) {
                v(formatHolder);
                break;
            }
            if (source != -4) {
                if (source == -3) {
                    break;
                }
                throw new IllegalStateException();
            }
            if (gVar.g(4)) {
                this.f36749l0 = true;
                break;
            }
            if (this.f36753n0) {
                Format format = this.f36754o;
                format.getClass();
                this.f36755p = format;
                w(format, null);
                this.f36753n0 = false;
            }
            gVar.j();
            if (!aVar.k(gVar)) {
                this.f36728a0 = true;
                break;
            }
        }
        if (aVar.j > 0) {
            aVar.j();
        }
        return aVar.j > 0 || this.f36749l0 || this.f36730b0;
    }

    public abstract f5.h b(e eVar, Format format, Format format2);

    public d c(IllegalStateException illegalStateException, e eVar) {
        return new d(illegalStateException, eVar);
    }

    public final void d() {
        this.f36730b0 = false;
        this.f36741h.f();
        this.f36739g.f();
        this.f36728a0 = false;
        this.Z = false;
    }

    @TargetApi(23)
    public final boolean e() throws m {
        if (!this.f36740g0) {
            K();
            return true;
        }
        this.f36736e0 = 1;
        if (this.J || this.L) {
            this.f36738f0 = 3;
            return false;
        }
        this.f36738f0 = 2;
        return true;
    }

    public final boolean f(long j, long j10) throws m {
        MediaCodec.BufferInfo bufferInfo;
        boolean z10;
        boolean z11;
        boolean z12;
        int iK;
        boolean z13;
        int i10 = this.V;
        MediaCodec.BufferInfo bufferInfo2 = this.f36746k;
        if (i10 < 0) {
            if (this.M && this.f36742h0) {
                try {
                    iK = this.f36769z.k(bufferInfo2);
                } catch (IllegalStateException unused) {
                    processEndOfStream();
                    if (this.f36751m0) {
                        B();
                    }
                }
            } else {
                iK = this.f36769z.k(bufferInfo2);
            }
            if (iK < 0) {
                if (iK != -2) {
                    if (this.R && (this.f36749l0 || this.f36736e0 == 2)) {
                        processEndOfStream();
                        return false;
                    }
                    return false;
                }
                this.f36744i0 = true;
                MediaFormat mediaFormatA = this.f36769z.a();
                if (this.H != 0 && mediaFormatA.getInteger("width") == 32 && mediaFormatA.getInteger("height") == 32) {
                    this.Q = true;
                    return true;
                }
                if (this.O) {
                    mediaFormatA.setInteger("channel-count", 1);
                }
                this.B = mediaFormatA;
                this.C = true;
                return true;
            }
            if (this.Q) {
                this.Q = false;
                this.f36769z.l(iK, false);
                return true;
            }
            if (bufferInfo2.size == 0 && (bufferInfo2.flags & 4) != 0) {
                processEndOfStream();
                return false;
            }
            this.V = iK;
            ByteBuffer byteBufferM = this.f36769z.m(iK);
            this.W = byteBufferM;
            if (byteBufferM != null) {
                byteBufferM.position(bufferInfo2.offset);
                this.W.limit(bufferInfo2.offset + bufferInfo2.size);
            }
            if (this.N && bufferInfo2.presentationTimeUs == 0 && (bufferInfo2.flags & 4) != 0) {
                long j11 = this.f36745j0;
                if (j11 != -9223372036854775807L) {
                    bufferInfo2.presentationTimeUs = j11;
                }
            }
            long j12 = bufferInfo2.presentationTimeUs;
            ArrayList<Long> arrayList = this.j;
            int size = arrayList.size();
            int i11 = 0;
            while (true) {
                if (i11 >= size) {
                    z13 = false;
                    break;
                }
                if (arrayList.get(i11).longValue() == j12) {
                    arrayList.remove(i11);
                    z13 = true;
                    break;
                }
                i11++;
            }
            this.X = z13;
            long j13 = this.f36747k0;
            long j14 = bufferInfo2.presentationTimeUs;
            this.Y = j13 == j14;
            L(j14);
        }
        if (this.M && this.f36742h0) {
            try {
                bufferInfo = bufferInfo2;
                z10 = false;
                z11 = true;
                try {
                    z12 = z(j, j10, this.f36769z, this.W, this.V, bufferInfo2.flags, 1, bufferInfo2.presentationTimeUs, this.X, this.Y, this.f36755p);
                } catch (IllegalStateException unused2) {
                    processEndOfStream();
                    if (!this.f36751m0) {
                        return z10;
                    }
                    B();
                    return z10;
                }
            } catch (IllegalStateException unused3) {
                z10 = false;
            }
        } else {
            bufferInfo = bufferInfo2;
            z10 = false;
            z11 = true;
            z12 = z(j, j10, this.f36769z, this.W, this.V, bufferInfo.flags, 1, bufferInfo.presentationTimeUs, this.X, this.Y, this.f36755p);
        }
        if (!z12) {
            return z10;
        }
        x(bufferInfo.presentationTimeUs);
        boolean z14 = (bufferInfo.flags & 4) != 0;
        this.V = -1;
        this.W = null;
        if (!z14) {
            return z11;
        }
        processEndOfStream();
        return z10;
    }

    /* JADX WARN: Code duplicated, block: B:100:0x016c  */
    /* JADX WARN: Code duplicated, block: B:101:0x016e  */
    /* JADX WARN: Code duplicated, block: B:104:0x018c A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:105:0x018e  */
    /* JADX WARN: Code duplicated, block: B:107:0x0192  */
    /* JADX WARN: Code duplicated, block: B:113:0x01a2  */
    /* JADX WARN: Code duplicated, block: B:116:0x01aa  */
    /* JADX WARN: Code duplicated, block: B:118:0x01b4  */
    /* JADX WARN: Code duplicated, block: B:122:0x01c0  */
    /* JADX WARN: Code duplicated, block: B:124:0x01c9 A[LOOP:2: B:123:0x01c7->B:124:0x01c9, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:127:0x01db  */
    /* JADX WARN: Code duplicated, block: B:128:0x01ed  */
    /* JADX WARN: Code duplicated, block: B:130:0x022a  */
    /* JADX WARN: Code duplicated, block: B:133:0x0233  */
    /* JADX WARN: Code duplicated, block: B:136:0x0240  */
    /* JADX WARN: Code duplicated, block: B:139:0x025d  */
    /* JADX WARN: Code duplicated, block: B:142:0x0265 A[Catch: CryptoException -> 0x026e, TRY_ENTER, TryCatch #1 {CryptoException -> 0x026e, blocks: (B:142:0x0265, B:146:0x0270), top: B:158:0x0263 }] */
    /* JADX WARN: Code duplicated, block: B:146:0x0270 A[Catch: CryptoException -> 0x026e, TRY_LEAVE, TryCatch #1 {CryptoException -> 0x026e, blocks: (B:142:0x0265, B:146:0x0270), top: B:158:0x0263 }] */
    /* JADX WARN: Code duplicated, block: B:156:0x00d9 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:165:0x0196 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:168:0x0193 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:17:0x0034  */
    /* JADX WARN: Code duplicated, block: B:20:0x0039  */
    /* JADX WARN: Code duplicated, block: B:23:0x004d  */
    /* JADX WARN: Code duplicated, block: B:25:0x0051  */
    /* JADX WARN: Code duplicated, block: B:27:0x006d  */
    /* JADX WARN: Code duplicated, block: B:29:0x0071  */
    /* JADX WARN: Code duplicated, block: B:32:0x007c A[LOOP:0: B:30:0x0072->B:32:0x007c, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:38:0x00a6  */
    /* JADX WARN: Code duplicated, block: B:42:0x00af  */
    /* JADX WARN: Code duplicated, block: B:44:0x00b2  */
    /* JADX WARN: Code duplicated, block: B:46:0x00b6  */
    /* JADX WARN: Code duplicated, block: B:49:0x00bf  */
    /* JADX WARN: Code duplicated, block: B:51:0x00c6  */
    /* JADX WARN: Code duplicated, block: B:53:0x00ca  */
    /* JADX WARN: Code duplicated, block: B:56:0x00d5  */
    /* JADX WARN: Code duplicated, block: B:60:0x00dd  */
    /* JADX WARN: Code duplicated, block: B:61:0x00df A[Catch: CryptoException -> 0x00f1, TRY_LEAVE, TryCatch #0 {CryptoException -> 0x00f1, blocks: (B:58:0x00d9, B:61:0x00df), top: B:156:0x00d9 }] */
    /* JADX WARN: Code duplicated, block: B:66:0x0101  */
    /* JADX WARN: Code duplicated, block: B:74:0x0115  */
    /* JADX WARN: Code duplicated, block: B:76:0x011d A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:77:0x011f  */
    /* JADX WARN: Code duplicated, block: B:78:0x0123  */
    /* JADX WARN: Code duplicated, block: B:80:0x0127  */
    /* JADX WARN: Code duplicated, block: B:84:0x013a A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:94:0x0155 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:98:0x0163  */
    public final boolean feedInputBuffer() throws m {
        f5.c cVar;
        int iPosition;
        p0 formatHolder;
        int source;
        boolean zG;
        long jMax;
        b bVar;
        Format format;
        ByteBuffer byteBuffer;
        int i10;
        int i11;
        int iB;
        ByteBuffer byteBuffer2;
        int iPosition2;
        int i12;
        int i13;
        int i14;
        int i15;
        h5.a aVar;
        int i16;
        c cVar2 = this.f36769z;
        if (cVar2 != null && this.f36736e0 != 2 && !this.f36749l0) {
            int i17 = this.U;
            f5.g gVar = this.f36737f;
            if (i17 < 0) {
                int iJ = cVar2.j();
                this.U = iJ;
                if (iJ >= 0) {
                    gVar.f22713c = this.f36769z.c(iJ);
                    gVar.f();
                    if (this.f36736e0 == 1) {
                        if (!this.R) {
                            this.f36742h0 = true;
                            this.f36769z.h(0L, this.U, 0, 4);
                            this.U = -1;
                            gVar.f22713c = null;
                        }
                        this.f36736e0 = 2;
                        return false;
                    }
                    if (this.P) {
                        this.P = false;
                        gVar.f22713c.put(f36726u0);
                        this.f36769z.h(0L, this.U, 38, 0);
                        this.U = -1;
                        gVar.f22713c = null;
                        this.f36740g0 = true;
                        return true;
                    }
                    if (this.f36734d0 == 1) {
                        for (i16 = 0; i16 < this.A.f9427n.size(); i16++) {
                            gVar.f22713c.put(this.A.f9427n.get(i16));
                        }
                        this.f36734d0 = 2;
                    }
                    ByteBuffer byteBuffer3 = gVar.f22713c;
                    cVar = gVar.f22712b;
                    iPosition = byteBuffer3.position();
                    formatHolder = getFormatHolder();
                    try {
                        source = readSource(formatHolder, gVar, 0);
                        if (hasReadStreamToEnd()) {
                            this.f36747k0 = this.f36745j0;
                        }
                        if (source != -3) {
                            if (source == -5) {
                                if (this.f36734d0 == 2) {
                                    gVar.f();
                                    this.f36734d0 = 1;
                                }
                                v(formatHolder);
                                return true;
                            }
                            if (gVar.g(4)) {
                                if (!this.f36740g0 || gVar.g(1)) {
                                    zG = gVar.g(1073741824);
                                    if (zG) {
                                        if (iPosition == 0) {
                                            cVar.getClass();
                                        } else {
                                            if (cVar.f22702c == null) {
                                                int[] iArr = new int[1];
                                                cVar.f22702c = iArr;
                                                cVar.f22707h.numBytesOfClearData = iArr;
                                            }
                                            int[] iArr2 = cVar.f22702c;
                                            iArr2[0] = iArr2[0] + iPosition;
                                        }
                                    }
                                    if (this.u && zG && (aVar = this.f36765v) != null) {
                                        try {
                                            aVar.b(gVar.f22713c, cVar);
                                            zG = false;
                                        } catch (h5.b e10) {
                                            throw createRendererException(e10, this.f36754o, 6006);
                                        }
                                    }
                                    if (this.I && !zG) {
                                        byteBuffer2 = gVar.f22713c;
                                        iPosition2 = byteBuffer2.position();
                                        i12 = 0;
                                        i13 = 0;
                                        while (true) {
                                            i14 = i12 + 1;
                                            if (i14 >= iPosition2) {
                                                byteBuffer2.clear();
                                                break;
                                            }
                                            i15 = byteBuffer2.get(i12) & 255;
                                            if (i13 == 3) {
                                                if (i15 == 1 && (byteBuffer2.get(i14) & 31) == 7) {
                                                    ByteBuffer byteBufferDuplicate = byteBuffer2.duplicate();
                                                    byteBufferDuplicate.position(i12 - 3);
                                                    byteBufferDuplicate.limit(iPosition2);
                                                    byteBuffer2.position(0);
                                                    byteBuffer2.put(byteBufferDuplicate);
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
                                        if (gVar.f22713c.position() != 0) {
                                            this.I = false;
                                        }
                                    }
                                    jMax = gVar.f22715e;
                                    bVar = this.S;
                                    if (bVar != null) {
                                        format = this.f36754o;
                                        if (bVar.f36711b == 0) {
                                            bVar.f36710a = jMax;
                                        }
                                        if (!bVar.f36712c) {
                                            byteBuffer = gVar.f22713c;
                                            byteBuffer.getClass();
                                            i11 = 0;
                                            for (i10 = 0; i10 < 4; i10++) {
                                                i11 = (i11 << 8) | (byteBuffer.get(i10) & 255);
                                            }
                                            iB = e5.x.b(i11);
                                            if (iB == -1) {
                                                bVar.f36712c = true;
                                                bVar.f36711b = 0L;
                                                bVar.f36710a = gVar.f22715e;
                                                p.f("C2Mp3TimestampTracker", "MPEG audio header is invalid.");
                                                jMax = gVar.f22715e;
                                            } else {
                                                jMax = Math.max(0L, ((bVar.f36711b - 529) * 1000000) / ((long) format.f9438z)) + bVar.f36710a;
                                                bVar.f36711b += (long) iB;
                                            }
                                        }
                                        long j = this.f36745j0;
                                        b bVar2 = this.S;
                                        Format format2 = this.f36754o;
                                        bVar2.getClass();
                                        this.f36745j0 = Math.max(j, Math.max(0L, ((bVar2.f36711b - 529) * 1000000) / ((long) format2.f9438z)) + bVar2.f36710a);
                                    }
                                    if (gVar.g(Integer.MIN_VALUE)) {
                                        this.j.add(Long.valueOf(jMax));
                                    }
                                    if (this.f36753n0) {
                                        this.f36743i.a(this.f36754o, jMax);
                                        this.f36753n0 = false;
                                    }
                                    this.f36745j0 = Math.max(this.f36745j0, jMax);
                                    gVar.j();
                                    if (gVar.g(268435456)) {
                                        o(gVar);
                                    }
                                    onQueueInputBuffer(gVar);
                                    try {
                                        if (zG) {
                                            this.f36769z.f(this.U, cVar, jMax);
                                        } else {
                                            this.f36769z.h(jMax, this.U, gVar.f22713c.limit(), 0);
                                        }
                                        this.U = -1;
                                        gVar.f22713c = null;
                                        this.f36740g0 = true;
                                        this.f36734d0 = 0;
                                        this.f36758q0.getClass();
                                        return true;
                                    } catch (MediaCodec.CryptoException e11) {
                                        throw createRendererException(e11, this.f36754o, c5.f.a(e11.getErrorCode()));
                                    }
                                }
                                gVar.f();
                                if (this.f36734d0 == 2) {
                                    this.f36734d0 = 1;
                                    return true;
                                }
                                return true;
                            }
                            if (this.f36734d0 == 2) {
                                gVar.f();
                                this.f36734d0 = 1;
                            }
                            this.f36749l0 = true;
                            if (!this.f36740g0) {
                                processEndOfStream();
                                return false;
                            }
                            try {
                                if (this.R) {
                                    this.f36742h0 = true;
                                    this.f36769z.h(0L, this.U, 0, 4);
                                    this.U = -1;
                                    gVar.f22713c = null;
                                    return false;
                                }
                            } catch (MediaCodec.CryptoException e12) {
                                throw createRendererException(e12, this.f36754o, c5.f.a(e12.getErrorCode()));
                            }
                        }
                    } catch (f5.g.a e13) {
                        s(e13);
                        A(0);
                        g();
                        return true;
                    }
                }
            } else {
                if (this.f36736e0 == 1) {
                    if (!this.R) {
                        this.f36742h0 = true;
                        this.f36769z.h(0L, this.U, 0, 4);
                        this.U = -1;
                        gVar.f22713c = null;
                    }
                    this.f36736e0 = 2;
                    return false;
                }
                if (this.P) {
                    this.P = false;
                    gVar.f22713c.put(f36726u0);
                    this.f36769z.h(0L, this.U, 38, 0);
                    this.U = -1;
                    gVar.f22713c = null;
                    this.f36740g0 = true;
                    return true;
                }
                if (this.f36734d0 == 1) {
                    while (i16 < this.A.f9427n.size()) {
                        gVar.f22713c.put(this.A.f9427n.get(i16));
                    }
                    this.f36734d0 = 2;
                }
                ByteBuffer byteBuffer4 = gVar.f22713c;
                cVar = gVar.f22712b;
                iPosition = byteBuffer4.position();
                formatHolder = getFormatHolder();
                source = readSource(formatHolder, gVar, 0);
                if (hasReadStreamToEnd()) {
                    this.f36747k0 = this.f36745j0;
                }
                if (source != -3) {
                    if (source == -5) {
                        if (this.f36734d0 == 2) {
                            gVar.f();
                            this.f36734d0 = 1;
                        }
                        v(formatHolder);
                        return true;
                    }
                    if (gVar.g(4)) {
                        if (this.f36740g0) {
                            zG = gVar.g(1073741824);
                            if (zG) {
                                if (iPosition == 0) {
                                    cVar.getClass();
                                } else {
                                    if (cVar.f22702c == null) {
                                        int[] iArr3 = new int[1];
                                        cVar.f22702c = iArr3;
                                        cVar.f22707h.numBytesOfClearData = iArr3;
                                    }
                                    int[] iArr4 = cVar.f22702c;
                                    iArr4[0] = iArr4[0] + iPosition;
                                }
                            }
                            if (this.u) {
                                aVar.b(gVar.f22713c, cVar);
                                zG = false;
                            }
                            if (this.I) {
                                byteBuffer2 = gVar.f22713c;
                                iPosition2 = byteBuffer2.position();
                                i12 = 0;
                                i13 = 0;
                                while (true) {
                                    i14 = i12 + 1;
                                    if (i14 >= iPosition2) {
                                        byteBuffer2.clear();
                                        break;
                                    }
                                    i15 = byteBuffer2.get(i12) & 255;
                                    if (i13 == 3) {
                                        if (i15 == 1) {
                                            ByteBuffer byteBufferDuplicate2 = byteBuffer2.duplicate();
                                            byteBufferDuplicate2.position(i12 - 3);
                                            byteBufferDuplicate2.limit(iPosition2);
                                            byteBuffer2.position(0);
                                            byteBuffer2.put(byteBufferDuplicate2);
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
                                if (gVar.f22713c.position() != 0) {
                                    this.I = false;
                                }
                            }
                            jMax = gVar.f22715e;
                            bVar = this.S;
                            if (bVar != null) {
                                format = this.f36754o;
                                if (bVar.f36711b == 0) {
                                    bVar.f36710a = jMax;
                                }
                                if (!bVar.f36712c) {
                                    byteBuffer = gVar.f22713c;
                                    byteBuffer.getClass();
                                    i11 = 0;
                                    while (i10 < 4) {
                                        i11 = (i11 << 8) | (byteBuffer.get(i10) & 255);
                                    }
                                    iB = e5.x.b(i11);
                                    if (iB == -1) {
                                        bVar.f36712c = true;
                                        bVar.f36711b = 0L;
                                        bVar.f36710a = gVar.f22715e;
                                        p.f("C2Mp3TimestampTracker", "MPEG audio header is invalid.");
                                        jMax = gVar.f22715e;
                                    } else {
                                        jMax = Math.max(0L, ((bVar.f36711b - 529) * 1000000) / ((long) format.f9438z)) + bVar.f36710a;
                                        bVar.f36711b += (long) iB;
                                    }
                                }
                                long j10 = this.f36745j0;
                                b bVar3 = this.S;
                                Format format3 = this.f36754o;
                                bVar3.getClass();
                                this.f36745j0 = Math.max(j10, Math.max(0L, ((bVar3.f36711b - 529) * 1000000) / ((long) format3.f9438z)) + bVar3.f36710a);
                            }
                            if (gVar.g(Integer.MIN_VALUE)) {
                                this.j.add(Long.valueOf(jMax));
                            }
                            if (this.f36753n0) {
                                this.f36743i.a(this.f36754o, jMax);
                                this.f36753n0 = false;
                            }
                            this.f36745j0 = Math.max(this.f36745j0, jMax);
                            gVar.j();
                            if (gVar.g(268435456)) {
                                o(gVar);
                            }
                            onQueueInputBuffer(gVar);
                            if (zG) {
                                this.f36769z.f(this.U, cVar, jMax);
                            } else {
                                this.f36769z.h(jMax, this.U, gVar.f22713c.limit(), 0);
                            }
                            this.U = -1;
                            gVar.f22713c = null;
                            this.f36740g0 = true;
                            this.f36734d0 = 0;
                            this.f36758q0.getClass();
                            return true;
                        }
                        zG = gVar.g(1073741824);
                        if (zG) {
                            if (iPosition == 0) {
                                cVar.getClass();
                            } else {
                                if (cVar.f22702c == null) {
                                    int[] iArr5 = new int[1];
                                    cVar.f22702c = iArr5;
                                    cVar.f22707h.numBytesOfClearData = iArr5;
                                }
                                int[] iArr6 = cVar.f22702c;
                                iArr6[0] = iArr6[0] + iPosition;
                            }
                        }
                        if (this.u) {
                            aVar.b(gVar.f22713c, cVar);
                            zG = false;
                        }
                        if (this.I) {
                            byteBuffer2 = gVar.f22713c;
                            iPosition2 = byteBuffer2.position();
                            i12 = 0;
                            i13 = 0;
                            while (true) {
                                i14 = i12 + 1;
                                if (i14 >= iPosition2) {
                                    byteBuffer2.clear();
                                    break;
                                }
                                i15 = byteBuffer2.get(i12) & 255;
                                if (i13 == 3) {
                                    if (i15 == 1) {
                                        ByteBuffer byteBufferDuplicate3 = byteBuffer2.duplicate();
                                        byteBufferDuplicate3.position(i12 - 3);
                                        byteBufferDuplicate3.limit(iPosition2);
                                        byteBuffer2.position(0);
                                        byteBuffer2.put(byteBufferDuplicate3);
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
                            if (gVar.f22713c.position() != 0) {
                                this.I = false;
                            }
                        }
                        jMax = gVar.f22715e;
                        bVar = this.S;
                        if (bVar != null) {
                            format = this.f36754o;
                            if (bVar.f36711b == 0) {
                                bVar.f36710a = jMax;
                            }
                            if (!bVar.f36712c) {
                                byteBuffer = gVar.f22713c;
                                byteBuffer.getClass();
                                i11 = 0;
                                while (i10 < 4) {
                                    i11 = (i11 << 8) | (byteBuffer.get(i10) & 255);
                                }
                                iB = e5.x.b(i11);
                                if (iB == -1) {
                                    bVar.f36712c = true;
                                    bVar.f36711b = 0L;
                                    bVar.f36710a = gVar.f22715e;
                                    p.f("C2Mp3TimestampTracker", "MPEG audio header is invalid.");
                                    jMax = gVar.f22715e;
                                } else {
                                    jMax = Math.max(0L, ((bVar.f36711b - 529) * 1000000) / ((long) format.f9438z)) + bVar.f36710a;
                                    bVar.f36711b += (long) iB;
                                }
                            }
                            long j11 = this.f36745j0;
                            b bVar4 = this.S;
                            Format format4 = this.f36754o;
                            bVar4.getClass();
                            this.f36745j0 = Math.max(j11, Math.max(0L, ((bVar4.f36711b - 529) * 1000000) / ((long) format4.f9438z)) + bVar4.f36710a);
                        }
                        if (gVar.g(Integer.MIN_VALUE)) {
                            this.j.add(Long.valueOf(jMax));
                        }
                        if (this.f36753n0) {
                            this.f36743i.a(this.f36754o, jMax);
                            this.f36753n0 = false;
                        }
                        this.f36745j0 = Math.max(this.f36745j0, jMax);
                        gVar.j();
                        if (gVar.g(268435456)) {
                            o(gVar);
                        }
                        onQueueInputBuffer(gVar);
                        if (zG) {
                            this.f36769z.f(this.U, cVar, jMax);
                        } else {
                            this.f36769z.h(jMax, this.U, gVar.f22713c.limit(), 0);
                        }
                        this.U = -1;
                        gVar.f22713c = null;
                        this.f36740g0 = true;
                        this.f36734d0 = 0;
                        this.f36758q0.getClass();
                        return true;
                        return true;
                    }
                    if (this.f36734d0 == 2) {
                        gVar.f();
                        this.f36734d0 = 1;
                    }
                    this.f36749l0 = true;
                    if (!this.f36740g0) {
                        processEndOfStream();
                        return false;
                    }
                    if (this.R) {
                        this.f36742h0 = true;
                        this.f36769z.h(0L, this.U, 0, 4);
                        this.U = -1;
                        gVar.f22713c = null;
                        return false;
                    }
                }
            }
        }
        return false;
    }

    public final void g() {
        try {
            this.f36769z.flush();
        } finally {
            D();
        }
    }

    public final boolean h() {
        if (this.f36769z == null) {
            return false;
        }
        if (this.f36738f0 == 3 || this.J || ((this.K && !this.f36744i0) || (this.L && this.f36742h0))) {
            B();
            return true;
        }
        g();
        return false;
    }

    public final List<e> i(boolean z10) throws i.b {
        Format format = this.f36754o;
        a9.b bVar = this.f36729b;
        List<e> listL = l(bVar, format, z10);
        if (!listL.isEmpty() || !z10) {
            return listL;
        }
        List<e> listL2 = l(bVar, this.f36754o, false);
        if (!listL2.isEmpty()) {
            p.f("MediaCodecRenderer", "Drm session requires secure decoder for " + this.f36754o.f9425l + ", but no secure decoder available. Trying to proceed with " + listL2 + ".");
        }
        return listL2;
    }

    @Override // com.google.android.exoplayer2.a, c5.j1
    public boolean isEnded() {
        return this.f36751m0;
    }

    @Override // c5.j1
    public boolean isReady() {
        if (this.f36754o == null) {
            return false;
        }
        if (isSourceReady() || this.V >= 0) {
            return true;
        }
        return this.T != -9223372036854775807L && SystemClock.elapsedRealtime() < this.T;
    }

    public boolean j() {
        return false;
    }

    public abstract float k(float f10, Format[] formatArr);

    public abstract List<e> l(g gVar, Format format, boolean z10) throws i.b;

    public final h5.j m(com.google.android.exoplayer2.drm.c cVar) throws m {
        h5.i iVarE = cVar.e();
        if (iVarE == null || (iVarE instanceof h5.j)) {
            return (h5.j) iVarE;
        }
        throw createRendererException(new IllegalArgumentException("Expecting FrameworkMediaCrypto but found: " + iVarE), this.f36754o, 6001);
    }

    public abstract c.a n(e eVar, Format format, MediaCrypto mediaCrypto, float f10);

    public void o(f5.g gVar) throws m {
    }

    @Override // com.google.android.exoplayer2.a
    public void onDisabled() {
        this.f36754o = null;
        this.f36760r0 = -9223372036854775807L;
        this.f36762s0 = -9223372036854775807L;
        this.f36764t0 = 0;
        h();
    }

    @Override // com.google.android.exoplayer2.a
    public void onEnabled(boolean z10, boolean z11) throws m {
        this.f36758q0 = new f5.e();
    }

    @Override // com.google.android.exoplayer2.a
    public void onPositionReset(long j, boolean z10) throws m {
        int i10;
        this.f36749l0 = false;
        this.f36751m0 = false;
        this.o0 = false;
        if (this.Z) {
            this.f36741h.f();
            this.f36739g.f();
            this.f36728a0 = false;
        } else if (h()) {
            q();
        }
        f0<Format> f0Var = this.f36743i;
        synchronized (f0Var) {
            i10 = f0Var.f21493d;
        }
        if (i10 > 0) {
            this.f36753n0 = true;
        }
        this.f36743i.b();
        int i11 = this.f36764t0;
        if (i11 != 0) {
            int i12 = i11 - 1;
            this.f36762s0 = this.f36750m[i12];
            this.f36760r0 = this.f36748l[i12];
            this.f36764t0 = 0;
        }
    }

    public abstract void onQueueInputBuffer(f5.g gVar) throws m;

    @Override // com.google.android.exoplayer2.a
    public void onReset() {
        try {
            d();
            B();
        } finally {
            x.h(this.f36759r, null);
            this.f36759r = null;
        }
    }

    @Override // com.google.android.exoplayer2.a
    public final void onStreamChanged(Format[] formatArr, long j, long j10) throws m {
        if (this.f36762s0 == -9223372036854775807L) {
            d7.a.d(this.f36760r0 == -9223372036854775807L);
            this.f36760r0 = j;
            this.f36762s0 = j10;
            return;
        }
        int i10 = this.f36764t0;
        long[] jArr = this.f36750m;
        if (i10 == jArr.length) {
            p.f("MediaCodecRenderer", "Too many stream changes, so dropping offset: " + jArr[this.f36764t0 - 1]);
        } else {
            this.f36764t0 = i10 + 1;
        }
        int i11 = this.f36764t0;
        this.f36748l[i11 - 1] = j;
        jArr[i11 - 1] = j10;
        this.f36752n[i11 - 1] = this.f36745j0;
    }

    /* JADX WARN: Code duplicated, block: B:112:0x01d4  */
    /* JADX WARN: Code duplicated, block: B:25:0x00ab  */
    /* JADX WARN: Code duplicated, block: B:40:0x00e3  */
    /* JADX WARN: Code duplicated, block: B:85:0x0178  */
    public final void p(e eVar, MediaCrypto mediaCrypto) throws Exception {
        int i10;
        boolean z10;
        boolean z11;
        String str = eVar.f36719a;
        int i11 = j0.f21513a;
        float fK = i11 < 23 ? -1.0f : k(this.f36768y, getStreamFormats());
        float f10 = fK > this.f36733d ? fK : -1.0f;
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        a4.c.c("createCodec:" + str);
        c.a aVarN = n(eVar, this.f36754o, mediaCrypto, f10);
        this.f36727a.getClass();
        MediaCodec mediaCodecA = null;
        try {
            mediaCodecA = k.a.a(aVarN);
            a4.c.c("configureCodec");
            mediaCodecA.configure(aVarN.f36714b, aVarN.f36715c, aVarN.f36716d, 0);
            a4.c.h();
            a4.c.c("startCodec");
            mediaCodecA.start();
            a4.c.h();
            k kVar = new k(mediaCodecA);
            long jElapsedRealtime2 = SystemClock.elapsedRealtime();
            this.f36769z = kVar;
            this.G = eVar;
            this.D = f10;
            this.A = this.f36754o;
            if (i11 <= 25 && "OMX.Exynos.avc.dec.secure".equals(str)) {
                String str2 = j0.f21516d;
                if (str2.startsWith("SM-T585") || str2.startsWith("SM-A510") || str2.startsWith("SM-A520") || str2.startsWith("SM-J700")) {
                    i10 = 2;
                } else if (i11 < 24) {
                    i10 = 0;
                } else {
                    i10 = 0;
                }
            } else if (i11 < 24 || !("OMX.Nvidia.h264.decode".equals(str) || "OMX.Nvidia.h264.decode.secure".equals(str))) {
                i10 = 0;
            } else {
                String str3 = j0.f21514b;
                if ("flounder".equals(str3) || "flounder_lte".equals(str3) || "grouper".equals(str3) || "tilapia".equals(str3)) {
                    i10 = 1;
                } else {
                    i10 = 0;
                }
            }
            this.H = i10;
            this.I = i11 < 21 && this.A.f9427n.isEmpty() && "OMX.MTK.VIDEO.DECODER.AVC".equals(str);
            this.J = i11 < 18 || (i11 == 18 && ("OMX.SEC.avc.dec".equals(str) || "OMX.SEC.avc.dec.secure".equals(str))) || (i11 == 19 && j0.f21516d.startsWith("SM-G800") && ("OMX.Exynos.avc.dec".equals(str) || "OMX.Exynos.avc.dec.secure".equals(str)));
            this.K = i11 == 29 && "c2.android.aac.decoder".equals(str);
            if (i11 > 23 || !"OMX.google.vorbis.decoder".equals(str)) {
                if (i11 <= 19) {
                    String str4 = j0.f21514b;
                    z10 = ("hb2000".equals(str4) || "stvm8".equals(str4)) && ("OMX.amlogic.avc.decoder.awesome".equals(str) || "OMX.amlogic.avc.decoder.awesome.secure".equals(str));
                }
            }
            this.L = z10;
            this.M = i11 == 21 && "OMX.google.aac.decoder".equals(str);
            if (i11 < 21 && "OMX.SEC.mp3.dec".equals(str) && "samsung".equals(j0.f21515c)) {
                String str5 = j0.f21514b;
                if (str5.startsWith("baffin") || str5.startsWith("grand") || str5.startsWith("fortuna") || str5.startsWith("gprimelte") || str5.startsWith("j2y18lte") || str5.startsWith("ms01")) {
                    z11 = true;
                } else {
                    z11 = false;
                }
            } else {
                z11 = false;
            }
            this.N = z11;
            this.O = i11 <= 18 && this.A.f9437y == 1 && "OMX.MTK.AUDIO.DECODER.MP3".equals(str);
            this.R = (i11 <= 25 && "OMX.rk.video_decoder.avc".equals(str)) || (i11 <= 17 && "OMX.allwinner.video.decoder.avc".equals(str)) || ((i11 <= 29 && ("OMX.broadcom.video_decoder.tunnel".equals(str) || "OMX.broadcom.video_decoder.tunnel.secure".equals(str))) || (("Amazon".equals(j0.f21515c) && "AFTS".equals(j0.f21516d) && eVar.f36724f) || j()));
            if ("c2.android.mp3.decoder".equals(str)) {
                this.S = new b();
            }
            if (getState() == 2) {
                this.T = SystemClock.elapsedRealtime() + 1000;
            }
            this.f36758q0.getClass();
            t(jElapsedRealtime2, jElapsedRealtime2 - jElapsedRealtime, str);
        } catch (IOException | RuntimeException e10) {
            if (mediaCodecA != null) {
                mediaCodecA.release();
            }
            throw e10;
        }
    }

    @TargetApi(23)
    public final void processEndOfStream() throws m {
        int i10 = this.f36738f0;
        if (i10 == 1) {
            g();
            return;
        }
        if (i10 == 2) {
            g();
            K();
        } else if (i10 != 3) {
            this.f36751m0 = true;
            C();
        } else {
            B();
            q();
        }
    }

    public final void q() throws m {
        Format format;
        DrmInitData drmInitData;
        byte[] bArr;
        if (this.f36769z != null || this.Z || (format = this.f36754o) == null) {
            return;
        }
        if (this.f36759r == null && H(format)) {
            Format format2 = this.f36754o;
            d();
            String str = format2.f9425l;
            boolean zEquals = "audio/mp4a-latm".equals(str);
            x5.a aVar = this.f36741h;
            if (zEquals || "audio/mpeg".equals(str) || "audio/opus".equals(str)) {
                aVar.getClass();
                aVar.f36709k = 32;
            } else {
                aVar.getClass();
                aVar.f36709k = 1;
            }
            this.Z = true;
            return;
        }
        F(this.f36759r);
        String str2 = this.f36754o.f9425l;
        com.google.android.exoplayer2.drm.c cVar = this.f36757q;
        if (cVar != null) {
            if (this.f36761s == null) {
                h5.j jVarM = m(cVar);
                if (jVarM != null) {
                    UUID uuid = jVarM.f23839a;
                    boolean z10 = false;
                    if (c5.f.f4987c.equals(uuid) && (drmInitData = this.f36754o.f9428o) != null && "cbcs".equals(drmInitData.f9465c) && (bArr = h5.a.f23831b.get()) != null) {
                        this.u = true;
                        this.f36765v = new h5.a(bArr);
                        try {
                            r(null, false);
                            return;
                        } catch (a e10) {
                            throw createRendererException(e10, this.f36754o, br.f12687i);
                        }
                    }
                    try {
                        MediaCrypto mediaCrypto = new MediaCrypto(uuid, jVarM.f23840b);
                        this.f36761s = mediaCrypto;
                        if (!jVarM.f23841c && mediaCrypto.requiresSecureDecoderComponent(str2)) {
                            z10 = true;
                        }
                        this.f36763t = z10;
                    } catch (MediaCryptoException e11) {
                        throw createRendererException(e11, this.f36754o, 6006);
                    }
                } else if (this.f36757q.getError() == null) {
                    return;
                }
            }
            if (h5.j.f23838d) {
                int state = this.f36757q.getState();
                if (state == 1) {
                    com.google.android.exoplayer2.drm.c.a error = this.f36757q.getError();
                    error.getClass();
                    throw createRendererException(error, this.f36754o, error.f9527a);
                }
                if (state != 4) {
                    return;
                }
            }
        }
        try {
            r(this.f36761s, this.f36763t);
        } catch (a e12) {
            throw createRendererException(e12, this.f36754o, br.f12687i);
        }
    }

    public final void r(MediaCrypto mediaCrypto, boolean z10) throws a {
        String diagnosticInfo;
        if (this.E == null) {
            try {
                List<e> listI = i(z10);
                ArrayDeque<e> arrayDeque = new ArrayDeque<>();
                this.E = arrayDeque;
                if (this.f36731c) {
                    arrayDeque.addAll(listI);
                } else if (!listI.isEmpty()) {
                    this.E.add(listI.get(0));
                }
                this.F = null;
            } catch (i.b e10) {
                throw new a(this.f36754o, e10, z10, -49998);
            }
        }
        if (this.E.isEmpty()) {
            throw new a(this.f36754o, null, z10, -49999);
        }
        while (this.f36769z == null) {
            e eVarPeekFirst = this.E.peekFirst();
            if (!G(eVarPeekFirst)) {
                return;
            }
            try {
                p(eVarPeekFirst, mediaCrypto);
            } catch (Exception e11) {
                p.e(e11, "MediaCodecRenderer", "Failed to initialize decoder: " + eVarPeekFirst);
                this.E.removeFirst();
                Format format = this.f36754o;
                String str = "Decoder init failed: " + eVarPeekFirst.f36719a + ", " + format;
                String str2 = format.f9425l;
                if (j0.f21513a >= 21) {
                    diagnosticInfo = e11 instanceof MediaCodec.CodecException ? ((MediaCodec.CodecException) e11).getDiagnosticInfo() : null;
                } else {
                    diagnosticInfo = null;
                }
                a aVar = new a(str, e11, str2, z10, eVarPeekFirst, diagnosticInfo);
                s(aVar);
                a aVar2 = this.F;
                if (aVar2 == null) {
                    this.F = aVar;
                } else {
                    this.F = new a(aVar2.getMessage(), aVar2.getCause(), aVar2.f36770a, aVar2.f36771b, aVar2.f36772c, aVar2.f36773d);
                }
                if (this.E.isEmpty()) {
                    throw this.F;
                }
            }
        }
        this.E = null;
    }

    @Override // c5.j1
    public final void render(long j, long j10) throws m {
        boolean z10 = false;
        if (this.o0) {
            this.o0 = false;
            processEndOfStream();
        }
        m mVar = this.f36756p0;
        if (mVar != null) {
            this.f36756p0 = null;
            throw mVar;
        }
        try {
            if (this.f36751m0) {
                C();
                return;
            }
            if (this.f36754o != null || A(2)) {
                q();
                if (this.Z) {
                    a4.c.c("bypassRender");
                    while (a(j, j10)) {
                    }
                    a4.c.h();
                } else if (this.f36769z != null) {
                    long jElapsedRealtime = SystemClock.elapsedRealtime();
                    a4.c.c("drainAndFeed");
                    while (f(j, j10)) {
                        long j11 = this.f36766w;
                        if (!(j11 == -9223372036854775807L || SystemClock.elapsedRealtime() - jElapsedRealtime < j11)) {
                            break;
                        }
                    }
                    while (feedInputBuffer()) {
                        long j12 = this.f36766w;
                        if (!(j12 == -9223372036854775807L || SystemClock.elapsedRealtime() - jElapsedRealtime < j12)) {
                            break;
                        }
                    }
                    a4.c.h();
                } else {
                    this.f36758q0.getClass();
                    skipSource(j);
                    A(1);
                }
                synchronized (this.f36758q0) {
                }
            }
        } catch (IllegalStateException e10) {
            int i10 = j0.f21513a;
            if (i10 < 21 || !(e10 instanceof MediaCodec.CodecException)) {
                StackTraceElement[] stackTrace = e10.getStackTrace();
                if (stackTrace.length <= 0 || !stackTrace[0].getClassName().equals("android.media.MediaCodec")) {
                    throw e10;
                }
            }
            s(e10);
            if (i10 >= 21) {
                if (e10 instanceof MediaCodec.CodecException ? ((MediaCodec.CodecException) e10).isRecoverable() : false) {
                    z10 = true;
                }
            }
            if (z10) {
                B();
            }
            throw createRendererException(c(e10, this.G), this.f36754o, z10, 4003);
        }
    }

    public abstract void s(Exception exc);

    @Override // com.google.android.exoplayer2.a, c5.j1
    public void setPlaybackSpeed(float f10, float f11) throws m {
        this.f36767x = f10;
        this.f36768y = f11;
        J(this.A);
    }

    @Override // c5.k1
    public final int supportsFormat(Format format) throws m {
        try {
            return I(this.f36729b, format);
        } catch (i.b e10) {
            throw createRendererException(e10, format, 4002);
        }
    }

    @Override // com.google.android.exoplayer2.a, c5.k1
    public final int supportsMixedMimeTypeAdaptation() {
        return 8;
    }

    public abstract void t(long j, long j10, String str);

    public abstract void u(String str);

    /* JADX WARN: Code duplicated, block: B:72:0x00d8  */
    /* JADX WARN: Code duplicated, block: B:77:0x00e6  */
    public f5.h v(p0 p0Var) throws m {
        boolean z10;
        h5.j jVarM;
        boolean zRequiresSecureDecoderComponent;
        boolean z11 = true;
        this.f36753n0 = true;
        Format format = p0Var.f5201b;
        format.getClass();
        String str = format.f9425l;
        if (str == null) {
            throw createRendererException(new IllegalArgumentException(), format, 4005);
        }
        com.google.android.exoplayer2.drm.c cVar = p0Var.f5200a;
        x.h(this.f36759r, cVar);
        this.f36759r = cVar;
        this.f36754o = format;
        if (this.Z) {
            this.f36730b0 = true;
            return null;
        }
        c cVar2 = this.f36769z;
        if (cVar2 == null) {
            this.E = null;
            q();
            return null;
        }
        e eVar = this.G;
        Format format2 = this.A;
        com.google.android.exoplayer2.drm.c cVar3 = this.f36757q;
        int i10 = 0;
        if (cVar3 != cVar) {
            if (cVar != null && cVar3 != null) {
                if (this.u) {
                    F(cVar);
                } else if (j0.f21513a >= 23) {
                    UUID uuid = c5.f.f4989e;
                    if (!uuid.equals(cVar3.c()) && !uuid.equals(cVar.c()) && (jVarM = m(cVar)) != null) {
                        if (!eVar.f36724f) {
                            if (jVarM.f23841c) {
                                zRequiresSecureDecoderComponent = false;
                            } else {
                                try {
                                    MediaCrypto mediaCrypto = new MediaCrypto(jVarM.f23839a, jVarM.f23840b);
                                    try {
                                        zRequiresSecureDecoderComponent = mediaCrypto.requiresSecureDecoderComponent(str);
                                        mediaCrypto.release();
                                    } catch (Throwable th2) {
                                        mediaCrypto.release();
                                        throw th2;
                                    }
                                } catch (MediaCryptoException unused) {
                                    zRequiresSecureDecoderComponent = true;
                                }
                            }
                            if (zRequiresSecureDecoderComponent) {
                            }
                        }
                    }
                }
                z10 = false;
            }
            z10 = true;
        } else {
            z10 = false;
        }
        if (z10) {
            if (this.f36740g0) {
                this.f36736e0 = 1;
                this.f36738f0 = 3;
            } else {
                B();
                q();
            }
            return new f5.h(eVar.f36719a, format2, format, 0, 128);
        }
        boolean z12 = this.f36759r != this.f36757q;
        d7.a.d(!z12 || j0.f21513a >= 23);
        f5.h hVarB = b(eVar, format2, format);
        int i11 = hVarB.f22722d;
        if (i11 != 0) {
            if (i11 != 1) {
                if (i11 != 2) {
                    if (i11 != 3) {
                        throw new IllegalStateException();
                    }
                    if (J(format)) {
                        this.A = format;
                        if (z12 && !e()) {
                            i10 = 2;
                        }
                    } else {
                        i10 = 16;
                    }
                } else if (J(format)) {
                    this.f36732c0 = true;
                    this.f36734d0 = 1;
                    int i12 = this.H;
                    if (i12 != 2 && (i12 != 1 || format.f9430q != format2.f9430q || format.f9431r != format2.f9431r)) {
                        z11 = false;
                    }
                    this.P = z11;
                    this.A = format;
                    if (z12 && !e()) {
                        i10 = 2;
                    }
                } else {
                    i10 = 16;
                }
            } else if (J(format)) {
                this.A = format;
                if (!z12) {
                    if (this.f36740g0) {
                        this.f36736e0 = 1;
                        if (this.J || this.L) {
                            this.f36738f0 = 3;
                            z11 = false;
                        } else {
                            this.f36738f0 = 1;
                        }
                    }
                    if (!z11) {
                        i10 = 2;
                    }
                } else if (!e()) {
                    i10 = 2;
                }
            } else {
                i10 = 16;
            }
        } else if (this.f36740g0) {
            this.f36736e0 = 1;
            this.f36738f0 = 3;
        } else {
            B();
            q();
        }
        return (i11 == 0 || (this.f36769z == cVar2 && this.f36738f0 != 3)) ? hVarB : new f5.h(eVar.f36719a, format2, format, 0, i10);
    }

    public abstract void w(Format format, MediaFormat mediaFormat) throws m;

    public void x(long j) {
        while (true) {
            int i10 = this.f36764t0;
            if (i10 == 0) {
                return;
            }
            long[] jArr = this.f36752n;
            if (j < jArr[0]) {
                return;
            }
            long[] jArr2 = this.f36748l;
            this.f36760r0 = jArr2[0];
            long[] jArr3 = this.f36750m;
            this.f36762s0 = jArr3[0];
            int i11 = i10 - 1;
            this.f36764t0 = i11;
            System.arraycopy(jArr2, 1, jArr2, 0, i11);
            System.arraycopy(jArr3, 1, jArr3, 0, this.f36764t0);
            System.arraycopy(jArr, 1, jArr, 0, this.f36764t0);
            y();
        }
    }

    public abstract void y();

    public abstract boolean z(long j, long j10, c cVar, ByteBuffer byteBuffer, int i10, int i11, int i12, long j11, boolean z10, boolean z11, Format format) throws m;
}
