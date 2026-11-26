package e5;

import android.media.AudioAttributes;
import android.media.AudioFormat;
import android.media.AudioTimestamp;
import android.media.AudioTrack;
import android.media.PlaybackParams;
import android.os.ConditionVariable;
import android.os.Handler;
import android.os.SystemClock;
import android.util.Pair;
import c5.f1;
import com.ctc.wstx.api.ReaderConfig;
import com.google.android.exoplayer2.Format;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import d7.j0;
import j$.util.Objects;
import java.lang.reflect.Method;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;

/* JADX INFO: loaded from: classes.dex */
public final class t implements m {
    public long A;
    public long B;
    public int C;
    public boolean D;
    public boolean E;
    public long F;
    public float G;
    public e5.g[] H;
    public ByteBuffer[] I;
    public ByteBuffer J;
    public int K;
    public ByteBuffer L;
    public byte[] M;
    public int N;
    public int O;
    public boolean P;
    public boolean Q;
    public boolean R;
    public boolean S;
    public int T;
    public p U;
    public boolean V;
    public long W;
    public boolean X;
    public boolean Y;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final e5.e f22265a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final c f22266b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean f22267c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final r f22268d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final c0 f22269e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final e5.g[] f22270f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final e5.g[] f22271g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ConditionVariable f22272h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final o f22273i;
    public final ArrayDeque<d> j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final boolean f22274k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public g f22275l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final e<m.b> f22276m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final e<m.e> f22277n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public m.c f22278o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public b f22279p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public b f22280q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public AudioTrack f22281r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public e5.d f22282s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public d f22283t;
    public d u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public f1 f22284v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public ByteBuffer f22285w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public int f22286x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public long f22287y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public long f22288z;

    public class a extends Thread {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ AudioTrack f22289a;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public a(AudioTrack audioTrack) {
            super("ExoPlayer:AudioTrackReleaseThread");
            this.f22289a = audioTrack;
        }

        @Override // java.lang.Thread, java.lang.Runnable
        public final void run() {
            t tVar = t.this;
            AudioTrack audioTrack = this.f22289a;
            try {
                audioTrack.flush();
                audioTrack.release();
            } finally {
                tVar.f22272h.open();
            }
        }
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Format f22291a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f22292b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f22293c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final int f22294d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final int f22295e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final int f22296f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final int f22297g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public final int f22298h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public final e5.g[] f22299i;

        public b(Format format, int i10, int i11, int i12, int i13, int i14, int i15, boolean z10, e5.g[] gVarArr) {
            int iK;
            this.f22291a = format;
            this.f22292b = i10;
            this.f22293c = i11;
            this.f22294d = i12;
            this.f22295e = i13;
            this.f22296f = i14;
            this.f22297g = i15;
            this.f22299i = gVarArr;
            if (i11 == 0) {
                float f10 = z10 ? 8.0f : 1.0f;
                int minBufferSize = AudioTrack.getMinBufferSize(i13, i14, i15);
                d7.a.d(minBufferSize != -2);
                iK = j0.k(minBufferSize * 4, ((int) ((250000 * ((long) i13)) / 1000000)) * i12, Math.max(minBufferSize, ((int) ((750000 * ((long) i13)) / 1000000)) * i12));
                if (f10 != 1.0f) {
                    iK = Math.round(iK * f10);
                }
            } else if (i11 == 1) {
                iK = c(50000000L);
            } else {
                if (i11 != 2) {
                    throw new IllegalStateException();
                }
                iK = c(250000L);
            }
            this.f22298h = iK;
        }

        public final AudioTrack a(boolean z10, e5.d dVar, int i10) throws m.b {
            int i11 = this.f22293c;
            try {
                AudioTrack audioTrackB = b(z10, dVar, i10);
                int state = audioTrackB.getState();
                if (state == 1) {
                    return audioTrackB;
                }
                try {
                    audioTrackB.release();
                } catch (Exception unused) {
                }
                throw new m.b(state, this.f22295e, this.f22296f, this.f22298h, this.f22291a, i11 == 1, null);
            } catch (IllegalArgumentException | UnsupportedOperationException e10) {
                throw new m.b(0, this.f22295e, this.f22296f, this.f22298h, this.f22291a, i11 == 1, e10);
            }
        }

        public final AudioTrack b(boolean z10, e5.d dVar, int i10) {
            int i11 = j0.f21513a;
            int i12 = this.f22297g;
            int i13 = this.f22296f;
            int i14 = this.f22295e;
            if (i11 >= 29) {
                return new AudioTrack.Builder().setAudioAttributes(z10 ? new AudioAttributes.Builder().setContentType(3).setFlags(16).setUsage(1).build() : dVar.a()).setAudioFormat(t.s(i14, i13, i12)).setTransferMode(1).setBufferSizeInBytes(this.f22298h).setSessionId(i10).setOffloadedPlayback(this.f22293c == 1).build();
            }
            if (i11 >= 21) {
                return new AudioTrack(z10 ? new AudioAttributes.Builder().setContentType(3).setFlags(16).setUsage(1).build() : dVar.a(), t.s(i14, i13, i12), this.f22298h, 1, i10);
            }
            dVar.getClass();
            if (i10 == 0) {
                return new AudioTrack(3, this.f22295e, this.f22296f, this.f22297g, this.f22298h, 1);
            }
            return new AudioTrack(3, this.f22295e, this.f22296f, this.f22297g, this.f22298h, 1, i10);
        }

        public final int c(long j) {
            int i10;
            int i11 = this.f22297g;
            switch (i11) {
                case 5:
                    i10 = 80000;
                    break;
                case 6:
                case 18:
                    i10 = 768000;
                    break;
                case 7:
                    i10 = 192000;
                    break;
                case 8:
                    i10 = 2250000;
                    break;
                case 9:
                    i10 = 40000;
                    break;
                case 10:
                    i10 = ReaderConfig.DEFAULT_MAX_ENTITY_COUNT;
                    break;
                case 11:
                    i10 = 16000;
                    break;
                case 12:
                    i10 = 7000;
                    break;
                case 13:
                default:
                    throw new IllegalArgumentException();
                case 14:
                    i10 = 3062500;
                    break;
                case 15:
                    i10 = aw.ck;
                    break;
                case 16:
                    i10 = 256000;
                    break;
                case 17:
                    i10 = 336000;
                    break;
            }
            if (i11 == 5) {
                i10 *= 2;
            }
            return (int) ((j * ((long) i10)) / 1000000);
        }
    }

    public static class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final e5.g[] f22300a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final z f22301b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final b0 f22302c;

        public c(e5.g... gVarArr) {
            z zVar = new z();
            b0 b0Var = new b0();
            b0Var.f22166c = 1.0f;
            b0Var.f22167d = 1.0f;
            e5.g.a aVar = e5.g.a.f22197e;
            b0Var.f22168e = aVar;
            b0Var.f22169f = aVar;
            b0Var.f22170g = aVar;
            b0Var.f22171h = aVar;
            ByteBuffer byteBuffer = e5.g.f22196a;
            b0Var.f22173k = byteBuffer;
            b0Var.f22174l = byteBuffer.asShortBuffer();
            b0Var.f22175m = byteBuffer;
            b0Var.f22165b = -1;
            e5.g[] gVarArr2 = new e5.g[gVarArr.length + 2];
            this.f22300a = gVarArr2;
            System.arraycopy(gVarArr, 0, gVarArr2, 0, gVarArr.length);
            this.f22301b = zVar;
            this.f22302c = b0Var;
            gVarArr2[gVarArr.length] = zVar;
            gVarArr2[gVarArr.length + 1] = b0Var;
        }
    }

    public static final class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final f1 f22303a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final boolean f22304b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final long f22305c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final long f22306d;

        public d(f1 f1Var, boolean z10, long j, long j10) {
            this.f22303a = f1Var;
            this.f22304b = z10;
            this.f22305c = j;
            this.f22306d = j10;
        }
    }

    public static final class e<T extends Exception> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public T f22307a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public long f22308b;

        /* JADX INFO: Thrown type has an unknown type hierarchy: T extends java.lang.Exception */
        public final void a(T t10) throws Exception {
            long jElapsedRealtime = SystemClock.elapsedRealtime();
            if (this.f22307a == null) {
                this.f22307a = t10;
                this.f22308b = 100 + jElapsedRealtime;
            }
            if (jElapsedRealtime >= this.f22308b) {
                T t11 = this.f22307a;
                if (t11 != t10) {
                    t11.addSuppressed(t10);
                }
                T t12 = this.f22307a;
                this.f22307a = null;
                throw t12;
            }
        }
    }

    public final class f {
        public f() {
        }
    }

    public final class g {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Handler f22310a = new Handler();

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final a f22311b = new a();

        public class a extends AudioTrack.StreamEventCallback {
            public a() {
            }

            @Override // android.media.AudioTrack.StreamEventCallback
            public final void onDataRequest(AudioTrack audioTrack, int i10) {
                d7.a.d(audioTrack == t.this.f22281r);
                t tVar = t.this;
                m.c cVar = tVar.f22278o;
                if (cVar == null || !tVar.R) {
                    return;
                }
                cVar.g();
            }

            @Override // android.media.AudioTrack.StreamEventCallback
            public final void onTearDown(AudioTrack audioTrack) {
                d7.a.d(audioTrack == t.this.f22281r);
                t tVar = t.this;
                m.c cVar = tVar.f22278o;
                if (cVar == null || !tVar.R) {
                    return;
                }
                cVar.g();
            }
        }

        public g() {
        }

        public final void a(AudioTrack audioTrack) {
            audioTrack.unregisterStreamEventCallback(this.f22311b);
            this.f22310a.removeCallbacksAndMessages(null);
        }
    }

    public t(e5.e eVar, c cVar) {
        this.f22265a = eVar;
        this.f22266b = cVar;
        int i10 = j0.f21513a;
        this.f22267c = false;
        this.f22274k = false;
        this.f22272h = new ConditionVariable(true);
        this.f22273i = new o(new f());
        r rVar = new r();
        this.f22268d = rVar;
        c0 c0Var = new c0();
        c0Var.f22186m = j0.f21518f;
        this.f22269e = c0Var;
        ArrayList arrayList = new ArrayList();
        Collections.addAll(arrayList, new y(), rVar, c0Var);
        Collections.addAll(arrayList, cVar.f22300a);
        this.f22270f = (e5.g[]) arrayList.toArray(new e5.g[0]);
        this.f22271g = new e5.g[]{new v()};
        this.G = 1.0f;
        this.f22282s = e5.d.f22189b;
        this.T = 0;
        this.U = new p();
        f1 f1Var = f1.f4992d;
        this.u = new d(f1Var, false, 0L, 0L);
        this.f22284v = f1Var;
        this.O = -1;
        this.H = new e5.g[0];
        this.I = new ByteBuffer[0];
        this.j = new ArrayDeque<>();
        this.f22276m = new e<>();
        this.f22277n = new e<>();
    }

    public t(e5.e eVar, e5.g[] gVarArr) {
        this(eVar, new c(gVarArr));
    }

    public static AudioFormat s(int i10, int i11, int i12) {
        return new AudioFormat.Builder().setSampleRate(i10).setChannelMask(i11).setEncoding(i12).build();
    }

    /* JADX WARN: Code duplicated, block: B:54:0x00b1  */
    public static Pair<Integer, Integer> t(Format format, e5.e eVar) {
        int i10;
        if (eVar != null) {
            int[] iArr = eVar.f22194a;
            String str = format.f9425l;
            str.getClass();
            int iC = d7.s.c(str, format.f9423i);
            int i11 = 6;
            if (iC == 5 || iC == 6 || iC == 18 || iC == 17 || iC == 7 || iC == 8 || iC == 14) {
                if (iC == 18 && Arrays.binarySearch(iArr, 18) < 0) {
                    iC = 6;
                } else if (iC == 8 && Arrays.binarySearch(iArr, 8) < 0) {
                    iC = 7;
                }
                if (Arrays.binarySearch(iArr, iC) < 0) {
                    return null;
                }
                if (iC != 18) {
                    i10 = format.f9437y;
                    if (i10 <= eVar.f22195b) {
                    }
                } else if (j0.f21513a >= 29) {
                    int i12 = format.f9438z;
                    AudioAttributes audioAttributesBuild = new AudioAttributes.Builder().setUsage(1).setContentType(3).build();
                    i10 = 8;
                    while (true) {
                        if (i10 <= 0) {
                            i10 = 0;
                            break;
                        }
                        if (AudioTrack.isDirectPlaybackSupported(new AudioFormat.Builder().setEncoding(18).setSampleRate(i12).setChannelMask(j0.p(i10)).build(), audioAttributesBuild)) {
                            break;
                        }
                        i10--;
                    }
                    if (i10 == 0) {
                        d7.p.f("DefaultAudioSink", "E-AC3 JOC encoding supported but no channel count supported");
                        return null;
                    }
                } else {
                    i10 = 6;
                }
                int i13 = j0.f21513a;
                if (i13 > 28) {
                    i11 = i10;
                } else if (i10 == 7) {
                    i11 = 8;
                } else if (i10 != 3 && i10 != 4 && i10 != 5) {
                    i11 = i10;
                }
                if (i13 <= 26 && "fugu".equals(j0.f21514b) && i11 == 1) {
                    i11 = 2;
                }
                int iP = j0.p(i11);
                if (iP != 0) {
                    return Pair.create(Integer.valueOf(iC), Integer.valueOf(iP));
                }
            }
        }
        return null;
    }

    public static boolean z(AudioTrack audioTrack) {
        return j0.f21513a >= 29 && audioTrack.isOffloadedPlayback();
    }

    public final void A() {
        if (this.Q) {
            return;
        }
        this.Q = true;
        long jW = w();
        o oVar = this.f22273i;
        oVar.f22255z = oVar.a();
        oVar.f22253x = SystemClock.elapsedRealtime() * 1000;
        oVar.A = jW;
        this.f22281r.stop();
        this.f22286x = 0;
    }

    public final void B(long j) throws Exception {
        ByteBuffer byteBuffer;
        int length = this.H.length;
        int i10 = length;
        while (i10 >= 0) {
            if (i10 > 0) {
                byteBuffer = this.I[i10 - 1];
            } else {
                byteBuffer = this.J;
                if (byteBuffer == null) {
                    byteBuffer = e5.g.f22196a;
                }
            }
            if (i10 == length) {
                G(byteBuffer, j);
            } else {
                e5.g gVar = this.H[i10];
                if (i10 > this.O) {
                    gVar.b(byteBuffer);
                }
                ByteBuffer byteBufferA = gVar.a();
                this.I[i10] = byteBufferA;
                if (byteBufferA.hasRemaining()) {
                    i10++;
                }
            }
            if (byteBuffer.hasRemaining()) {
                return;
            } else {
                i10--;
            }
        }
    }

    public final void C() {
        this.f22287y = 0L;
        this.f22288z = 0L;
        this.A = 0L;
        this.B = 0L;
        int i10 = 0;
        this.Y = false;
        this.C = 0;
        this.u = new d(u().f22303a, u().f22304b, 0L, 0L);
        this.F = 0L;
        this.f22283t = null;
        this.j.clear();
        this.J = null;
        this.K = 0;
        this.L = null;
        this.Q = false;
        this.P = false;
        this.O = -1;
        this.f22285w = null;
        this.f22286x = 0;
        this.f22269e.f22188o = 0L;
        while (true) {
            e5.g[] gVarArr = this.H;
            if (i10 >= gVarArr.length) {
                return;
            }
            e5.g gVar = gVarArr[i10];
            gVar.flush();
            this.I[i10] = gVar.a();
            i10++;
        }
    }

    public final void D(f1 f1Var, boolean z10) {
        d dVarU = u();
        if (f1Var.equals(dVarU.f22303a) && z10 == dVarU.f22304b) {
            return;
        }
        d dVar = new d(f1Var, z10, -9223372036854775807L, -9223372036854775807L);
        if (y()) {
            this.f22283t = dVar;
        } else {
            this.u = dVar;
        }
    }

    public final void E(f1 f1Var) {
        if (y()) {
            try {
                this.f22281r.setPlaybackParams(new PlaybackParams().allowDefaults().setSpeed(f1Var.f4993a).setPitch(f1Var.f4994b).setAudioFallbackMode(2));
            } catch (IllegalArgumentException e10) {
                d7.p.e(e10, "DefaultAudioSink", "Failed to set playback params");
            }
            f1Var = new f1(this.f22281r.getPlaybackParams().getSpeed(), this.f22281r.getPlaybackParams().getPitch());
            float f10 = f1Var.f4993a;
            o oVar = this.f22273i;
            oVar.j = f10;
            n nVar = oVar.f22237f;
            if (nVar != null) {
                nVar.a();
            }
        }
        this.f22284v = f1Var;
    }

    public final boolean F() {
        if (this.V || !"audio/raw".equals(this.f22280q.f22291a.f9425l)) {
            return false;
        }
        int i10 = this.f22280q.f22291a.A;
        if (!this.f22267c) {
            return true;
        }
        int i11 = j0.f21513a;
        return (i10 == 536870912 || i10 == 805306368 || i10 == 4) ? false : true;
    }

    public final void G(ByteBuffer byteBuffer, long j) throws Exception {
        ByteBuffer byteBuffer2;
        int iWrite;
        int iWrite2;
        if (byteBuffer.hasRemaining()) {
            ByteBuffer byteBuffer3 = this.L;
            if (byteBuffer3 != null) {
                d7.a.b(byteBuffer3 == byteBuffer);
            } else {
                this.L = byteBuffer;
                if (j0.f21513a < 21) {
                    int iRemaining = byteBuffer.remaining();
                    byte[] bArr = this.M;
                    if (bArr == null || bArr.length < iRemaining) {
                        this.M = new byte[iRemaining];
                    }
                    int iPosition = byteBuffer.position();
                    byteBuffer.get(this.M, 0, iRemaining);
                    byteBuffer.position(iPosition);
                    this.N = 0;
                }
            }
            int iRemaining2 = byteBuffer.remaining();
            int i10 = j0.f21513a;
            o oVar = this.f22273i;
            if (i10 < 21) {
                int iA = oVar.f22236e - ((int) (this.A - (oVar.a() * ((long) oVar.f22235d))));
                if (iA > 0) {
                    iWrite = this.f22281r.write(this.M, this.N, Math.min(iRemaining2, iA));
                    if (iWrite > 0) {
                        this.N += iWrite;
                        byteBuffer.position(byteBuffer.position() + iWrite);
                    }
                } else {
                    iWrite = 0;
                }
                byteBuffer2 = byteBuffer;
            } else if (this.V) {
                d7.a.d(j != -9223372036854775807L);
                AudioTrack audioTrack = this.f22281r;
                if (i10 >= 26) {
                    byteBuffer2 = byteBuffer;
                    iWrite2 = audioTrack.write(byteBuffer2, iRemaining2, 1, 1000 * j);
                } else {
                    byteBuffer2 = byteBuffer;
                    if (this.f22285w == null) {
                        ByteBuffer byteBufferAllocate = ByteBuffer.allocate(16);
                        this.f22285w = byteBufferAllocate;
                        byteBufferAllocate.order(ByteOrder.BIG_ENDIAN);
                        this.f22285w.putInt(1431633921);
                    }
                    if (this.f22286x == 0) {
                        this.f22285w.putInt(4, iRemaining2);
                        this.f22285w.putLong(8, j * 1000);
                        this.f22285w.position(0);
                        this.f22286x = iRemaining2;
                    }
                    int iRemaining3 = this.f22285w.remaining();
                    if (iRemaining3 > 0) {
                        iWrite = audioTrack.write(this.f22285w, iRemaining3, 1);
                        if (iWrite < 0) {
                            this.f22286x = 0;
                        } else if (iWrite < iRemaining3) {
                            iWrite = 0;
                        }
                    }
                    iWrite2 = audioTrack.write(byteBuffer2, iRemaining2, 1);
                    if (iWrite2 < 0) {
                        this.f22286x = 0;
                    } else {
                        this.f22286x -= iWrite2;
                    }
                }
                iWrite = iWrite2;
            } else {
                byteBuffer2 = byteBuffer;
                iWrite = this.f22281r.write(byteBuffer2, iRemaining2, 1);
            }
            this.W = SystemClock.elapsedRealtime();
            e<m.e> eVar = this.f22277n;
            if (iWrite < 0) {
                boolean z10 = (i10 >= 24 && iWrite == -6) || iWrite == -32;
                if (z10 && this.f22280q.f22293c == 1) {
                    this.X = true;
                }
                m.e eVar2 = new m.e(iWrite, this.f22280q.f22291a, z10);
                m.c cVar = this.f22278o;
                if (cVar != null) {
                    cVar.d(eVar2);
                }
                if (eVar2.f22219a) {
                    throw eVar2;
                }
                eVar.a(eVar2);
                return;
            }
            eVar.f22307a = null;
            if (z(this.f22281r)) {
                long j10 = this.B;
                if (j10 > 0) {
                    this.Y = false;
                }
                if (this.R && this.f22278o != null && iWrite < iRemaining2 && !this.Y) {
                    this.f22278o.b(c5.f.c(((j10 - oVar.a()) * 1000000) / ((long) oVar.f22238g)));
                }
            }
            int i11 = this.f22280q.f22293c;
            if (i11 == 0) {
                this.A += (long) iWrite;
            }
            if (iWrite == iRemaining2) {
                if (i11 != 0) {
                    d7.a.d(byteBuffer2 == this.J);
                    this.B += (long) (this.C * this.K);
                }
                this.L = null;
            }
        }
    }

    @Override // e5.m
    public final boolean a() {
        return y() && this.f22273i.b(w());
    }

    @Override // e5.m
    public final void b(p pVar) {
        if (this.U.equals(pVar)) {
            return;
        }
        pVar.getClass();
        if (this.f22281r != null) {
            this.U.getClass();
        }
        this.U = pVar;
    }

    @Override // e5.m
    public final void c(int i10) {
        if (this.T != i10) {
            this.T = i10;
            this.S = i10 != 0;
            flush();
        }
    }

    @Override // e5.m
    public final void d(Format format, int[] iArr) throws m.a {
        int iIntValue;
        int i10;
        int i11;
        int i12;
        e5.g[] gVarArr;
        int i13;
        int i14;
        int[] iArr2;
        String str = format.f9425l;
        int i15 = format.f9438z;
        int i16 = format.f9437y;
        int i17 = format.A;
        if ("audio/raw".equals(str)) {
            d7.a.b(j0.D(i17));
            int iX = j0.x(i17, i16);
            e5.g[] gVarArr2 = (this.f22267c && (i17 == 536870912 || i17 == 805306368 || i17 == 4)) ? this.f22271g : this.f22270f;
            int i18 = format.B;
            int i19 = format.C;
            c0 c0Var = this.f22269e;
            c0Var.f22183i = i18;
            c0Var.j = i19;
            if (j0.f21513a < 21 && i16 == 8 && iArr == null) {
                iArr2 = new int[6];
                for (int i20 = 0; i20 < 6; i20++) {
                    iArr2[i20] = i20;
                }
            } else {
                iArr2 = iArr;
            }
            this.f22268d.f22263i = iArr2;
            e5.g.a aVar = new e5.g.a(i15, i16, i17);
            for (e5.g gVar : gVarArr2) {
                try {
                    e5.g.a aVarC = gVar.c(aVar);
                    if (gVar.isActive()) {
                        aVar = aVarC;
                    }
                } catch (e5.g.b e10) {
                    throw new m.a(e10, format);
                }
            }
            int i21 = aVar.f22200c;
            int i22 = aVar.f22199b;
            int i23 = aVar.f22198a;
            iIntValue = j0.p(i22);
            int iX2 = j0.x(i21, i22);
            i13 = iX;
            i10 = iX2;
            i12 = i21;
            gVarArr = gVarArr2;
            i14 = i23;
            i11 = 0;
        } else {
            e5.g[] gVarArr3 = new e5.g[0];
            int i24 = j0.f21513a;
            Pair<Integer, Integer> pairT = t(format, this.f22265a);
            if (pairT == null) {
                throw new m.a("Unable to configure passthrough for: " + format, format);
            }
            int iIntValue2 = ((Integer) pairT.first).intValue();
            iIntValue = ((Integer) pairT.second).intValue();
            i10 = -1;
            i11 = 2;
            i12 = iIntValue2;
            gVarArr = gVarArr3;
            i13 = -1;
            i14 = i15;
        }
        if (i12 == 0) {
            throw new m.a("Invalid output encoding (mode=" + i11 + ") for: " + format, format);
        }
        if (iIntValue == 0) {
            throw new m.a("Invalid output channel config (mode=" + i11 + ") for: " + format, format);
        }
        this.X = false;
        b bVar = new b(format, i13, i11, i10, i14, iIntValue, i12, this.f22274k, gVarArr);
        if (y()) {
            this.f22279p = bVar;
        } else {
            this.f22280q = bVar;
        }
    }

    @Override // e5.m
    public final void e() {
        if (this.V) {
            this.V = false;
            flush();
        }
    }

    @Override // e5.m
    public final void f(m.c cVar) {
        this.f22278o = cVar;
    }

    @Override // e5.m
    public final void flush() {
        if (y()) {
            C();
            o oVar = this.f22273i;
            AudioTrack audioTrack = oVar.f22234c;
            audioTrack.getClass();
            if (audioTrack.getPlayState() == 3) {
                this.f22281r.pause();
            }
            if (z(this.f22281r)) {
                g gVar = this.f22275l;
                gVar.getClass();
                gVar.a(this.f22281r);
            }
            AudioTrack audioTrack2 = this.f22281r;
            this.f22281r = null;
            if (j0.f21513a < 21 && !this.S) {
                this.T = 0;
            }
            b bVar = this.f22279p;
            if (bVar != null) {
                this.f22280q = bVar;
                this.f22279p = null;
            }
            oVar.f22242l = 0L;
            oVar.f22252w = 0;
            oVar.f22251v = 0;
            oVar.f22243m = 0L;
            oVar.C = 0L;
            oVar.F = 0L;
            oVar.f22241k = false;
            oVar.f22234c = null;
            oVar.f22237f = null;
            this.f22272h.close();
            new a(audioTrack2).start();
        }
        this.f22277n.f22307a = null;
        this.f22276m.f22307a = null;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:67:0x0116  */
    /* JADX WARN: Code restructure failed: missing block: B:141:0x029c, code lost:
    
        if (r12 == 0) goto L142;
     */
    @Override // e5.m
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public final boolean g(java.nio.ByteBuffer r25, long r26, int r28) throws java.lang.Exception {
        /*
            Method dump skipped, instruction units count: 918
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: e5.t.g(java.nio.ByteBuffer, long, int):boolean");
    }

    @Override // e5.m
    public final f1 getPlaybackParameters() {
        return this.f22274k ? this.f22284v : u().f22303a;
    }

    @Override // e5.m
    public final int h(Format format) {
        String str = format.f9425l;
        int i10 = format.A;
        if (!"audio/raw".equals(str)) {
            if (!this.X) {
                int i11 = j0.f21513a;
            }
            if (t(format, this.f22265a) == null) {
                return 0;
            }
        } else {
            if (!j0.D(i10)) {
                a9.b.e(i10, "Invalid PCM encoding: ", "DefaultAudioSink");
                return 0;
            }
            if (i10 != 2 && (!this.f22267c || i10 != 4)) {
                return 1;
            }
        }
        return 2;
    }

    @Override // e5.m
    public final void i(e5.d dVar) {
        if (this.f22282s.equals(dVar)) {
            return;
        }
        this.f22282s = dVar;
        if (this.V) {
            return;
        }
        flush();
    }

    @Override // e5.m
    public final boolean isEnded() {
        if (y()) {
            return this.P && !a();
        }
        return true;
    }

    @Override // e5.m
    public final void j() {
        if (j0.f21513a < 25) {
            flush();
            return;
        }
        this.f22277n.f22307a = null;
        this.f22276m.f22307a = null;
        if (y()) {
            C();
            o oVar = this.f22273i;
            AudioTrack audioTrack = oVar.f22234c;
            audioTrack.getClass();
            if (audioTrack.getPlayState() == 3) {
                this.f22281r.pause();
            }
            this.f22281r.flush();
            oVar.f22242l = 0L;
            oVar.f22252w = 0;
            oVar.f22251v = 0;
            oVar.f22243m = 0L;
            oVar.C = 0L;
            oVar.F = 0L;
            oVar.f22241k = false;
            oVar.f22234c = null;
            oVar.f22237f = null;
            AudioTrack audioTrack2 = this.f22281r;
            b bVar = this.f22280q;
            this.f22273i.c(audioTrack2, bVar.f22293c == 2, bVar.f22297g, bVar.f22294d, bVar.f22298h);
            this.E = true;
        }
    }

    @Override // e5.m
    public final void k() throws m.e {
        if (!this.P && y() && r()) {
            A();
            this.P = true;
        }
    }

    /* JADX WARN: Code duplicated, block: B:67:0x012e  */
    /* JADX WARN: Code duplicated, block: B:68:0x0135 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:69:0x0137  */
    /* JADX WARN: Code duplicated, block: B:70:0x0141  */
    /* JADX WARN: Code duplicated, block: B:72:0x014b  */
    /* JADX WARN: Code duplicated, block: B:73:0x014e  */
    /* JADX WARN: Code duplicated, block: B:76:0x015c  */
    /* JADX WARN: Code duplicated, block: B:77:0x0196  */
    /* JADX WARN: Code duplicated, block: B:79:0x01ab  */
    /* JADX WARN: Code duplicated, block: B:81:0x01e4  */
    /* JADX WARN: Code duplicated, block: B:83:0x01e9  */
    /* JADX WARN: Code duplicated, block: B:86:0x01f1  */
    /* JADX WARN: Code duplicated, block: B:93:0x0223 A[Catch: Exception -> 0x0239, TRY_LEAVE, TryCatch #0 {Exception -> 0x0239, blocks: (B:91:0x01fe, B:93:0x0223), top: B:155:0x01fe }] */
    /* JADX WARN: Code duplicated, block: B:97:0x023e  */
    /* JADX WARN: Instruction removed from duplicated block: B:93:0x0223, please report this as an issue */
    @Override // e5.m
    public final long l(boolean z10) {
        o oVar;
        long j;
        long j10;
        long jA;
        ArrayDeque<d> arrayDeque;
        long jT;
        long jK;
        long j11;
        boolean timestamp;
        long j12;
        long j13;
        long j14;
        o oVar2;
        Method method;
        long jMax;
        if (!y() || this.E) {
            return Long.MIN_VALUE;
        }
        o oVar3 = this.f22273i;
        f fVar = oVar3.f22232a;
        f fVar2 = oVar3.f22232a;
        AudioTrack audioTrack = oVar3.f22234c;
        audioTrack.getClass();
        if (audioTrack.getPlayState() == 3) {
            long[] jArr = oVar3.f22233b;
            long jA2 = (oVar3.a() * 1000000) / ((long) oVar3.f22238g);
            if (jA2 == 0) {
                oVar = oVar3;
                j = 1000000;
                j10 = 1000;
            } else {
                j10 = 1000;
                long jNanoTime = System.nanoTime() / 1000;
                j = 1000000;
                if (jNanoTime - oVar3.f22243m >= 30000) {
                    int i10 = oVar3.f22251v;
                    jArr[i10] = jA2 - jNanoTime;
                    oVar3.f22251v = (i10 + 1) % 10;
                    int i11 = oVar3.f22252w;
                    if (i11 < 10) {
                        oVar3.f22252w = i11 + 1;
                    }
                    oVar3.f22243m = jNanoTime;
                    oVar3.f22242l = 0L;
                    int i12 = 0;
                    while (true) {
                        int i13 = oVar3.f22252w;
                        if (i12 >= i13) {
                            break;
                        }
                        oVar3.f22242l = (jArr[i12] / ((long) i13)) + oVar3.f22242l;
                        i12++;
                        jA2 = jA2;
                    }
                }
                long j15 = jA2;
                if (oVar3.f22239h) {
                    oVar = oVar3;
                } else {
                    n nVar = oVar3.f22237f;
                    nVar.getClass();
                    n.a aVar = nVar.f22221a;
                    if (aVar != null) {
                        AudioTimestamp audioTimestamp = aVar.f22228b;
                        j11 = 500000;
                        if (jNanoTime - nVar.f22225e >= nVar.f22224d) {
                            nVar.f22225e = jNanoTime;
                            timestamp = aVar.f22227a.getTimestamp(audioTimestamp);
                            if (timestamp) {
                                long j16 = audioTimestamp.framePosition;
                                if (aVar.f22230d > j16) {
                                    aVar.f22229c++;
                                }
                                aVar.f22230d = j16;
                                aVar.f22231e = j16 + (aVar.f22229c << 32);
                            }
                            int i14 = nVar.f22222b;
                            if (i14 != 0) {
                                if (i14 != 1) {
                                    if (i14 != 2) {
                                        if (i14 != 3) {
                                            if (i14 != 4) {
                                                throw new IllegalStateException();
                                            }
                                        } else if (timestamp) {
                                            nVar.a();
                                        }
                                    } else if (!timestamp) {
                                        nVar.a();
                                    }
                                } else if (!timestamp) {
                                    nVar.a();
                                } else if (aVar.f22231e > nVar.f22226f) {
                                    nVar.b(2);
                                }
                            } else if (timestamp) {
                                if (audioTimestamp.nanoTime / 1000 >= nVar.f22223c) {
                                    nVar.f22226f = aVar.f22231e;
                                    nVar.b(1);
                                }
                            } else if (jNanoTime - nVar.f22223c > 500000) {
                                nVar.b(3);
                            }
                        }
                        if (timestamp) {
                            if (aVar != null) {
                                j12 = 5000000;
                                j13 = aVar.f22228b.nanoTime / 1000;
                            } else {
                                j12 = 5000000;
                                j13 = -9223372036854775807L;
                            }
                            if (aVar != null) {
                                j14 = aVar.f22231e;
                            } else {
                                j14 = -1;
                            }
                            if (Math.abs(j13 - jNanoTime) > j12) {
                                StringBuilder sbD = com.applovin.impl.mediation.ads.d.d("Spurious audio timestamp (system clock mismatch): ", j14, ", ");
                                sbD.append(j13);
                                sbD.append(", ");
                                sbD.append(jNanoTime);
                                sbD.append(", ");
                                sbD.append(j15);
                                sbD.append(", ");
                                t tVar = t.this;
                                sbD.append(tVar.v());
                                sbD.append(", ");
                                sbD.append(tVar.w());
                                d7.p.f("DefaultAudioSink", sbD.toString());
                                nVar.b(4);
                                oVar = oVar3;
                            } else {
                                oVar2 = oVar3;
                                if (Math.abs(((j14 * 1000000) / ((long) oVar3.f22238g)) - j15) > j12) {
                                    StringBuilder sbD2 = com.applovin.impl.mediation.ads.d.d("Spurious audio timestamp (frame position mismatch): ", j14, ", ");
                                    sbD2.append(j13);
                                    sbD2.append(", ");
                                    sbD2.append(jNanoTime);
                                    sbD2.append(", ");
                                    sbD2.append(j15);
                                    sbD2.append(", ");
                                    t tVar2 = t.this;
                                    sbD2.append(tVar2.v());
                                    sbD2.append(", ");
                                    sbD2.append(tVar2.w());
                                    d7.p.f("DefaultAudioSink", sbD2.toString());
                                    nVar.b(4);
                                } else if (nVar.f22222b == 4) {
                                    nVar.a();
                                }
                            }
                            if (oVar.f22247q && (method = oVar.f22244n) != null && jNanoTime - oVar.f22248r >= j11) {
                                try {
                                    AudioTrack audioTrack2 = oVar.f22234c;
                                    audioTrack2.getClass();
                                    Integer num = (Integer) method.invoke(audioTrack2, null);
                                    int i15 = j0.f21513a;
                                    long jIntValue = (((long) num.intValue()) * 1000) - oVar.f22240i;
                                    oVar.f22245o = jIntValue;
                                    jMax = Math.max(jIntValue, 0L);
                                    oVar.f22245o = jMax;
                                    if (jMax > j12) {
                                        d7.p.f("DefaultAudioSink", "Ignoring impossibly large audio latency: " + jMax);
                                        oVar.f22245o = 0L;
                                    }
                                } catch (Exception unused) {
                                    oVar.f22244n = null;
                                }
                                oVar.f22248r = jNanoTime;
                            }
                        } else {
                            oVar2 = oVar3;
                            j12 = 5000000;
                        }
                        oVar = oVar2;
                        if (oVar.f22247q) {
                            AudioTrack audioTrack3 = oVar.f22234c;
                            audioTrack3.getClass();
                            Integer num2 = (Integer) method.invoke(audioTrack3, null);
                            int i16 = j0.f21513a;
                            long jIntValue2 = (((long) num2.intValue()) * 1000) - oVar.f22240i;
                            oVar.f22245o = jIntValue2;
                            jMax = Math.max(jIntValue2, 0L);
                            oVar.f22245o = jMax;
                            if (jMax > j12) {
                                d7.p.f("DefaultAudioSink", "Ignoring impossibly large audio latency: " + jMax);
                                oVar.f22245o = 0L;
                            }
                            oVar.f22248r = jNanoTime;
                        }
                    } else {
                        j11 = 500000;
                    }
                    timestamp = false;
                    if (timestamp) {
                        oVar2 = oVar3;
                        j12 = 5000000;
                    } else {
                        if (aVar != null) {
                            j12 = 5000000;
                            j13 = aVar.f22228b.nanoTime / 1000;
                        } else {
                            j12 = 5000000;
                            j13 = -9223372036854775807L;
                        }
                        if (aVar != null) {
                            j14 = aVar.f22231e;
                        } else {
                            j14 = -1;
                        }
                        if (Math.abs(j13 - jNanoTime) > j12) {
                            StringBuilder sbD3 = com.applovin.impl.mediation.ads.d.d("Spurious audio timestamp (system clock mismatch): ", j14, ", ");
                            sbD3.append(j13);
                            sbD3.append(", ");
                            sbD3.append(jNanoTime);
                            sbD3.append(", ");
                            sbD3.append(j15);
                            sbD3.append(", ");
                            t tVar3 = t.this;
                            sbD3.append(tVar3.v());
                            sbD3.append(", ");
                            sbD3.append(tVar3.w());
                            d7.p.f("DefaultAudioSink", sbD3.toString());
                            nVar.b(4);
                            oVar = oVar3;
                        } else {
                            oVar2 = oVar3;
                            if (Math.abs(((j14 * 1000000) / ((long) oVar3.f22238g)) - j15) > j12) {
                                StringBuilder sbD4 = com.applovin.impl.mediation.ads.d.d("Spurious audio timestamp (frame position mismatch): ", j14, ", ");
                                sbD4.append(j13);
                                sbD4.append(", ");
                                sbD4.append(jNanoTime);
                                sbD4.append(", ");
                                sbD4.append(j15);
                                sbD4.append(", ");
                                t tVar4 = t.this;
                                sbD4.append(tVar4.v());
                                sbD4.append(", ");
                                sbD4.append(tVar4.w());
                                d7.p.f("DefaultAudioSink", sbD4.toString());
                                nVar.b(4);
                            } else if (nVar.f22222b == 4) {
                                nVar.a();
                            }
                        }
                        if (oVar.f22247q) {
                            AudioTrack audioTrack4 = oVar.f22234c;
                            audioTrack4.getClass();
                            Integer num3 = (Integer) method.invoke(audioTrack4, null);
                            int i17 = j0.f21513a;
                            long jIntValue3 = (((long) num3.intValue()) * 1000) - oVar.f22240i;
                            oVar.f22245o = jIntValue3;
                            jMax = Math.max(jIntValue3, 0L);
                            oVar.f22245o = jMax;
                            if (jMax > j12) {
                                d7.p.f("DefaultAudioSink", "Ignoring impossibly large audio latency: " + jMax);
                                oVar.f22245o = 0L;
                            }
                            oVar.f22248r = jNanoTime;
                        }
                    }
                    oVar = oVar2;
                    if (oVar.f22247q) {
                        AudioTrack audioTrack5 = oVar.f22234c;
                        audioTrack5.getClass();
                        Integer num4 = (Integer) method.invoke(audioTrack5, null);
                        int i18 = j0.f21513a;
                        long jIntValue4 = (((long) num4.intValue()) * 1000) - oVar.f22240i;
                        oVar.f22245o = jIntValue4;
                        jMax = Math.max(jIntValue4, 0L);
                        oVar.f22245o = jMax;
                        if (jMax > j12) {
                            d7.p.f("DefaultAudioSink", "Ignoring impossibly large audio latency: " + jMax);
                            oVar.f22245o = 0L;
                        }
                        oVar.f22248r = jNanoTime;
                    }
                }
            }
        } else {
            oVar = oVar3;
            j = 1000000;
            j10 = 1000;
        }
        long jNanoTime2 = System.nanoTime() / j10;
        n nVar2 = oVar.f22237f;
        nVar2.getClass();
        boolean z11 = nVar2.f22222b == 2;
        if (z11) {
            n.a aVar2 = nVar2.f22221a;
            jA = j0.t(jNanoTime2 - (aVar2 != null ? aVar2.f22228b.nanoTime / j10 : -9223372036854775807L), oVar.j) + (((aVar2 != null ? aVar2.f22231e : -1L) * j) / ((long) oVar.f22238g));
        } else {
            jA = oVar.f22252w == 0 ? (oVar.a() * j) / ((long) oVar.f22238g) : oVar.f22242l + jNanoTime2;
            if (!z10) {
                jA = Math.max(0L, jA - oVar.f22245o);
            }
        }
        if (oVar.D != z11) {
            oVar.F = oVar.C;
            oVar.E = oVar.B;
        }
        long j17 = jNanoTime2 - oVar.F;
        if (j17 < j) {
            long jT2 = j0.t(j17, oVar.j) + oVar.E;
            long j18 = (j17 * j10) / j;
            jA = (((j10 - j18) * jT2) + (jA * j18)) / j10;
        }
        if (!oVar.f22241k) {
            long j19 = oVar.B;
            if (jA > j19) {
                oVar.f22241k = true;
                long jCurrentTimeMillis = System.currentTimeMillis() - c5.f.c(j0.y(c5.f.c(jA - j19), oVar.j));
                m.c cVar = t.this.f22278o;
                if (cVar != null) {
                    cVar.c(jCurrentTimeMillis);
                }
            }
        }
        oVar.C = jNanoTime2;
        oVar.B = jA;
        oVar.D = z11;
        long jMin = Math.min(jA, (w() * j) / ((long) this.f22280q.f22295e));
        while (true) {
            arrayDeque = this.j;
            if (arrayDeque.isEmpty() || jMin < arrayDeque.getFirst().f22306d) {
                break;
            }
            this.u = arrayDeque.remove();
        }
        d dVar = this.u;
        long j20 = jMin - dVar.f22306d;
        boolean zEquals = dVar.f22303a.equals(f1.f4992d);
        c cVar2 = this.f22266b;
        if (zEquals) {
            jT = this.u.f22305c + j20;
        } else if (arrayDeque.isEmpty()) {
            b0 b0Var = cVar2.f22302c;
            if (b0Var.f22177o >= 1024) {
                long j21 = b0Var.f22176n;
                a0 a0Var = b0Var.j;
                a0Var.getClass();
                long j22 = j21 - ((long) ((a0Var.f22143k * a0Var.f22135b) * 2));
                int i19 = b0Var.f22171h.f22198a;
                int i20 = b0Var.f22170g.f22198a;
                jK = i19 == i20 ? j0.K(j20, j22, b0Var.f22177o) : j0.K(j20, j22 * ((long) i19), b0Var.f22177o * ((long) i20));
            } else {
                jK = (long) (((double) b0Var.f22166c) * j20);
            }
            jT = jK + this.u.f22305c;
        } else {
            d first = arrayDeque.getFirst();
            jT = first.f22305c - j0.t(first.f22306d - jMin, this.u.f22303a.f4993a);
        }
        return ((cVar2.f22301b.f22348t * j) / ((long) this.f22280q.f22295e)) + jT;
    }

    @Override // e5.m
    public final void m() {
        this.D = true;
    }

    @Override // e5.m
    public final void n(float f10) {
        if (this.G != f10) {
            this.G = f10;
            if (y()) {
                if (j0.f21513a >= 21) {
                    this.f22281r.setVolume(this.G);
                    return;
                }
                AudioTrack audioTrack = this.f22281r;
                float f11 = this.G;
                audioTrack.setStereoVolume(f11, f11);
            }
        }
    }

    @Override // e5.m
    public final void o() {
        d7.a.d(j0.f21513a >= 21);
        d7.a.d(this.S);
        if (this.V) {
            return;
        }
        this.V = true;
        flush();
    }

    @Override // e5.m
    public final void p(boolean z10) {
        D(u().f22303a, z10);
    }

    @Override // e5.m
    public final void pause() {
        this.R = false;
        if (y()) {
            o oVar = this.f22273i;
            oVar.f22242l = 0L;
            oVar.f22252w = 0;
            oVar.f22251v = 0;
            oVar.f22243m = 0L;
            oVar.C = 0L;
            oVar.F = 0L;
            oVar.f22241k = false;
            if (oVar.f22253x == -9223372036854775807L) {
                n nVar = oVar.f22237f;
                nVar.getClass();
                nVar.a();
                this.f22281r.pause();
            }
        }
    }

    @Override // e5.m
    public final void play() {
        this.R = true;
        if (y()) {
            n nVar = this.f22273i.f22237f;
            nVar.getClass();
            nVar.a();
            this.f22281r.play();
        }
    }

    public final void q(long j) {
        f1 f1Var;
        boolean z10;
        boolean zF = F();
        c cVar = this.f22266b;
        if (zF) {
            f1Var = u().f22303a;
            b0 b0Var = cVar.f22302c;
            float f10 = f1Var.f4993a;
            if (b0Var.f22166c != f10) {
                b0Var.f22166c = f10;
                b0Var.f22172i = true;
            }
            float f11 = f1Var.f4994b;
            if (b0Var.f22167d != f11) {
                b0Var.f22167d = f11;
                b0Var.f22172i = true;
            }
        } else {
            f1Var = f1.f4992d;
        }
        f1 f1Var2 = f1Var;
        int i10 = 0;
        if (F()) {
            boolean z11 = u().f22304b;
            cVar.f22301b.f22341m = z11;
            z10 = z11;
        } else {
            z10 = false;
        }
        this.j.add(new d(f1Var2, z10, Math.max(0L, j), (w() * 1000000) / ((long) this.f22280q.f22295e)));
        e5.g[] gVarArr = this.f22280q.f22299i;
        ArrayList arrayList = new ArrayList();
        for (e5.g gVar : gVarArr) {
            if (gVar.isActive()) {
                arrayList.add(gVar);
            } else {
                gVar.flush();
            }
        }
        int size = arrayList.size();
        this.H = (e5.g[]) arrayList.toArray(new e5.g[size]);
        this.I = new ByteBuffer[size];
        while (true) {
            e5.g[] gVarArr2 = this.H;
            if (i10 >= gVarArr2.length) {
                break;
            }
            e5.g gVar2 = gVarArr2[i10];
            gVar2.flush();
            this.I[i10] = gVar2.a();
            i10++;
        }
        m.c cVar2 = this.f22278o;
        if (cVar2 != null) {
            cVar2.a(z10);
        }
    }

    /* JADX WARN: Code duplicated, block: B:11:0x001c  */
    /* JADX WARN: Code duplicated, block: B:15:0x0029  */
    /* JADX WARN: Code duplicated, block: B:9:0x0018  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:15:0x0029 -> B:5:0x0009). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public final boolean r() throws e5.m.e {
        /*
            r9 = this;
            int r0 = r9.O
            r1 = 1
            r2 = 0
            r3 = -1
            if (r0 != r3) goto Lb
            r9.O = r2
        L9:
            r0 = 1
            goto Lc
        Lb:
            r0 = 0
        Lc:
            int r4 = r9.O
            e5.g[] r5 = r9.H
            int r6 = r5.length
            r7 = -9223372036854775807(0x8000000000000001, double:-4.9E-324)
            if (r4 >= r6) goto L2f
            r4 = r5[r4]
            if (r0 == 0) goto L1f
            r4.d()
        L1f:
            r9.B(r7)
            boolean r0 = r4.isEnded()
            if (r0 != 0) goto L29
            goto L3a
        L29:
            int r0 = r9.O
            int r0 = r0 + r1
            r9.O = r0
            goto L9
        L2f:
            java.nio.ByteBuffer r0 = r9.L
            if (r0 == 0) goto L3b
            r9.G(r0, r7)
            java.nio.ByteBuffer r0 = r9.L
            if (r0 == 0) goto L3b
        L3a:
            return r2
        L3b:
            r9.O = r3
            return r1
        */
        throw new UnsupportedOperationException("Method not decompiled: e5.t.r():boolean");
    }

    @Override // e5.m
    public final void reset() {
        flush();
        for (e5.g gVar : this.f22270f) {
            gVar.reset();
        }
        for (e5.g gVar2 : this.f22271g) {
            gVar2.reset();
        }
        this.R = false;
        this.X = false;
    }

    @Override // e5.m
    public final void setPlaybackParameters(f1 f1Var) {
        f1 f1Var2 = new f1(j0.j(f1Var.f4993a, 0.1f, 8.0f), j0.j(f1Var.f4994b, 0.1f, 8.0f));
        if (!this.f22274k || j0.f21513a < 23) {
            D(f1Var2, u().f22304b);
        } else {
            E(f1Var2);
        }
    }

    @Override // e5.m
    public final boolean supportsFormat(Format format) {
        return h(format) != 0;
    }

    public final d u() {
        d dVar = this.f22283t;
        if (dVar != null) {
            return dVar;
        }
        ArrayDeque<d> arrayDeque = this.j;
        return !arrayDeque.isEmpty() ? arrayDeque.getLast() : this.u;
    }

    public final long v() {
        b bVar = this.f22280q;
        return bVar.f22293c == 0 ? this.f22287y / ((long) bVar.f22292b) : this.f22288z;
    }

    public final long w() {
        b bVar = this.f22280q;
        return bVar.f22293c == 0 ? this.A / ((long) bVar.f22294d) : this.B;
    }

    public final void x() throws m.b {
        this.f22272h.block();
        try {
            b bVar = this.f22280q;
            bVar.getClass();
            AudioTrack audioTrackA = bVar.a(this.V, this.f22282s, this.T);
            this.f22281r = audioTrackA;
            if (z(audioTrackA)) {
                AudioTrack audioTrack = this.f22281r;
                if (this.f22275l == null) {
                    this.f22275l = new g();
                }
                g gVar = this.f22275l;
                Handler handler = gVar.f22310a;
                Objects.requireNonNull(handler);
                audioTrack.registerStreamEventCallback(new androidx.mediarouter.media.a(handler), gVar.f22311b);
                AudioTrack audioTrack2 = this.f22281r;
                Format format = this.f22280q.f22291a;
                audioTrack2.setOffloadDelayPadding(format.B, format.C);
            }
            this.T = this.f22281r.getAudioSessionId();
            AudioTrack audioTrack3 = this.f22281r;
            b bVar2 = this.f22280q;
            this.f22273i.c(audioTrack3, bVar2.f22293c == 2, bVar2.f22297g, bVar2.f22294d, bVar2.f22298h);
            if (y()) {
                if (j0.f21513a >= 21) {
                    this.f22281r.setVolume(this.G);
                } else {
                    AudioTrack audioTrack4 = this.f22281r;
                    float f10 = this.G;
                    audioTrack4.setStereoVolume(f10, f10);
                }
            }
            this.U.getClass();
            this.E = true;
        } catch (m.b e10) {
            if (this.f22280q.f22293c == 1) {
                this.X = true;
            }
            m.c cVar = this.f22278o;
            if (cVar != null) {
                cVar.d(e10);
            }
            throw e10;
        }
    }

    public final boolean y() {
        return this.f22281r != null;
    }
}
