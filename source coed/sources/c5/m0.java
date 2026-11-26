package c5;

import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.os.Message;
import android.os.SystemClock;
import android.util.Pair;
import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.metadata.Metadata;
import com.google.android.exoplayer2.source.TrackGroupArray;
import com.huawei.hms.ads.br;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: loaded from: classes.dex */
public final class m0 implements Handler.Callback, g6.o.a, h1.a {
    public boolean A;
    public boolean B;
    public boolean C;
    public int D;
    public boolean E;
    public boolean F;
    public boolean G;
    public boolean H;
    public int I;
    public f J;
    public long K;
    public int L;
    public boolean M;
    public m N;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final j1[] f5099a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final k1[] f5100b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final b7.h f5101c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final b7.i f5102d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final j f5103e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final c7.d f5104f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final d7.k f5105g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HandlerThread f5106h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Looper f5107i;
    public final q1.c j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final q1.b f5108k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final long f5109l;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final k f5111n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final ArrayList<c> f5112o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final d7.b f5113p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final v f5114q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final y0 f5115r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final b1 f5116s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final s0 f5117t;
    public final long u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public m1 f5118v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public e1 f5119w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public d f5120x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public boolean f5121y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public boolean f5122z = false;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final boolean f5110m = false;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final ArrayList f5123a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final g6.c0 f5124b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f5125c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final long f5126d;

        public a() {
            throw null;
        }

        public a(ArrayList arrayList, g6.c0 c0Var, int i10, long j) {
            this.f5123a = arrayList;
            this.f5124b = c0Var;
            this.f5125c = i10;
            this.f5126d = j;
        }
    }

    public static class b {
    }

    public static final class c implements Comparable<c> {
        @Override // java.lang.Comparable
        public final int compareTo(c cVar) {
            cVar.getClass();
            return 0;
        }
    }

    public static final class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public boolean f5127a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public e1 f5128b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f5129c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public boolean f5130d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f5131e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public boolean f5132f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public int f5133g;

        public d(e1 e1Var) {
            this.f5128b = e1Var;
        }

        public final void a(int i10) {
            this.f5127a |= i10 > 0;
            this.f5129c += i10;
        }
    }

    public static final class e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final g6.q.a f5134a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final long f5135b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final long f5136c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final boolean f5137d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final boolean f5138e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final boolean f5139f;

        public e(g6.q.a aVar, long j, long j10, boolean z10, boolean z11, boolean z12) {
            this.f5134a = aVar;
            this.f5135b = j;
            this.f5136c = j10;
            this.f5137d = z10;
            this.f5138e = z11;
            this.f5139f = z12;
        }
    }

    public static final class f {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final q1 f5140a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f5141b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final long f5142c;

        public f(q1 q1Var, int i10, long j) {
            this.f5140a = q1Var;
            this.f5141b = i10;
            this.f5142c = j;
        }
    }

    public m0(j1[] j1VarArr, b7.h hVar, b7.i iVar, j jVar, c7.d dVar, int i10, boolean z10, d5.a aVar, m1 m1Var, s0 s0Var, long j, Looper looper, d7.b bVar, v vVar) {
        this.f5114q = vVar;
        this.f5099a = j1VarArr;
        this.f5101c = hVar;
        this.f5102d = iVar;
        this.f5103e = jVar;
        this.f5104f = dVar;
        this.D = i10;
        this.E = z10;
        this.f5118v = m1Var;
        this.f5117t = s0Var;
        this.u = j;
        this.f5113p = bVar;
        this.f5109l = jVar.f5074g;
        e1 e1VarI = e1.i(iVar);
        this.f5119w = e1VarI;
        this.f5120x = new d(e1VarI);
        this.f5100b = new k1[j1VarArr.length];
        for (int i11 = 0; i11 < j1VarArr.length; i11++) {
            j1VarArr[i11].setIndex(i11);
            this.f5100b[i11] = j1VarArr[i11].getCapabilities();
        }
        this.f5111n = new k(this, bVar);
        this.f5112o = new ArrayList<>();
        this.j = new q1.c();
        this.f5108k = new q1.b();
        hVar.f4559a = this;
        hVar.f4560b = dVar;
        this.M = true;
        Handler handler = new Handler(looper);
        this.f5115r = new y0(aVar, handler);
        this.f5116s = new b1(this, aVar, handler);
        HandlerThread handlerThread = new HandlerThread("ExoPlayer:Playback", -16);
        this.f5106h = handlerThread;
        handlerThread.start();
        Looper looper2 = handlerThread.getLooper();
        this.f5107i = looper2;
        this.f5105g = bVar.b(looper2, this);
    }

    public static Pair<Object, Long> G(q1 q1Var, f fVar, boolean z10, int i10, boolean z11, q1.c cVar, q1.b bVar) {
        Object objH;
        q1 q1Var2 = fVar.f5140a;
        if (q1Var.p()) {
            return null;
        }
        q1 q1Var3 = q1Var2.p() ? q1Var : q1Var2;
        try {
            Pair<Object, Long> pairI = q1Var3.i(cVar, bVar, fVar.f5141b, fVar.f5142c);
            if (!q1Var.equals(q1Var3)) {
                if (q1Var.b(pairI.first) == -1) {
                    if (!z10 || (objH = H(cVar, bVar, i10, z11, pairI.first, q1Var3, q1Var)) == null) {
                        return null;
                    }
                    return q1Var.i(cVar, bVar, q1Var.g(objH, bVar).f5216c, -9223372036854775807L);
                }
                if (q1Var3.g(pairI.first, bVar).f5219f && q1Var3.m(bVar.f5216c, cVar, 0L).f5236o == q1Var3.b(pairI.first)) {
                    return q1Var.i(cVar, bVar, q1Var.g(pairI.first, bVar).f5216c, fVar.f5142c);
                }
            }
            return pairI;
        } catch (IndexOutOfBoundsException unused) {
            return null;
        }
    }

    public static Object H(q1.c cVar, q1.b bVar, int i10, boolean z10, Object obj, q1 q1Var, q1 q1Var2) {
        int iB = q1Var.b(obj);
        int iH = q1Var.h();
        int i11 = 0;
        int iD = iB;
        int iB2 = -1;
        while (i11 < iH && iB2 == -1) {
            q1.c cVar2 = cVar;
            q1.b bVar2 = bVar;
            int i12 = i10;
            boolean z11 = z10;
            q1 q1Var3 = q1Var;
            iD = q1Var3.d(iD, bVar2, cVar2, i12, z11);
            if (iD == -1) {
                break;
            }
            iB2 = q1Var2.b(q1Var3.l(iD));
            i11++;
            q1Var = q1Var3;
            bVar = bVar2;
            cVar = cVar2;
            i10 = i12;
            z10 = z11;
        }
        if (iB2 == -1) {
            return null;
        }
        return q1Var2.l(iB2);
    }

    public static void N(j1 j1Var, long j) {
        j1Var.setCurrentStreamFinal();
        if (j1Var instanceof r6.k) {
            r6.k kVar = (r6.k) j1Var;
            d7.a.d(kVar.isCurrentStreamFinal());
            kVar.f32098o = j;
        }
    }

    public static boolean r(j1 j1Var) {
        return j1Var.getState() != 0;
    }

    public final void A(int i10, int i11, g6.c0 c0Var) throws Throwable {
        this.f5120x.a(1);
        b1 b1Var = this.f5116s;
        b1Var.getClass();
        d7.a.b(i10 >= 0 && i10 <= i11 && i11 <= b1Var.f4924a.size());
        b1Var.f4932i = c0Var;
        b1Var.g(i10, i11);
        m(b1Var.b(), false);
    }

    public final void B() throws m {
        int i10;
        float f10 = this.f5111n.getPlaybackParameters().f4993a;
        y0 y0Var = this.f5115r;
        v0 v0Var = y0Var.f5348h;
        v0 v0Var2 = y0Var.f5349i;
        boolean z10 = true;
        for (v0 v0Var3 = v0Var; v0Var3 != null && v0Var3.f5312d; v0Var3 = v0Var3.f5319l) {
            b7.i iVarG = v0Var3.g(f10, this.f5119w.f4967a);
            b7.i iVar = v0Var3.f5321n;
            com.google.android.exoplayer2.trackselection.b[] bVarArr = iVarG.f4563c;
            if (iVar != null && iVar.f4563c.length == bVarArr.length) {
                int i11 = 0;
                while (true) {
                    if (i11 >= bVarArr.length) {
                        if (v0Var3 == v0Var2) {
                            z10 = false;
                        }
                    } else if (iVarG.a(iVar, i11)) {
                        i11++;
                    }
                }
            }
            if (z10) {
                y0 y0Var2 = this.f5115r;
                v0 v0Var4 = y0Var2.f5348h;
                boolean zK = y0Var2.k(v0Var4);
                boolean[] zArr = new boolean[this.f5099a.length];
                long jA = v0Var4.a(iVarG, this.f5119w.f4984s, zK, zArr);
                e1 e1Var = this.f5119w;
                boolean z11 = (e1Var.f4971e == 4 || jA == e1Var.f4984s) ? false : true;
                e1 e1Var2 = this.f5119w;
                i10 = 4;
                this.f5119w = p(e1Var2.f4968b, jA, e1Var2.f4969c, e1Var2.f4970d, z11, 5);
                if (z11) {
                    E(jA);
                }
                boolean[] zArr2 = new boolean[this.f5099a.length];
                int i12 = 0;
                while (true) {
                    j1[] j1VarArr = this.f5099a;
                    if (i12 >= j1VarArr.length) {
                        break;
                    }
                    j1 j1Var = j1VarArr[i12];
                    boolean zR = r(j1Var);
                    zArr2[i12] = zR;
                    g6.a0 a0Var = v0Var4.f5311c[i12];
                    if (zR) {
                        if (a0Var != j1Var.getStream()) {
                            c(j1Var);
                        } else if (zArr[i12]) {
                            j1Var.resetPosition(this.K);
                        }
                    }
                    i12++;
                }
                f(zArr2);
            } else {
                i10 = 4;
                this.f5115r.k(v0Var3);
                if (v0Var3.f5312d) {
                    v0Var3.a(iVarG, Math.max(v0Var3.f5314f.f5325b, this.K - v0Var3.f5322o), false, new boolean[v0Var3.f5317i.length]);
                }
            }
            l(true);
            if (this.f5119w.f4971e != i10) {
                t();
                f0();
                this.f5105g.k(2);
                return;
            }
            return;
        }
    }

    /* JADX WARN: Code duplicated, block: B:33:0x0084  */
    /* JADX WARN: Code duplicated, block: B:39:0x00b3 A[PHI: r4 r5 r7
      0x00b3: PHI (r4v4 g6.q$a) = (r4v3 g6.q$a), (r4v10 g6.q$a) binds: [B:34:0x0088, B:36:0x00ad] A[DONT_GENERATE, DONT_INLINE]
      0x00b3: PHI (r5v2 long) = (r5v1 long), (r5v8 long) binds: [B:34:0x0088, B:36:0x00ad] A[DONT_GENERATE, DONT_INLINE]
      0x00b3: PHI (r7v3 long) = (r7v2 long), (r7v6 long) binds: [B:34:0x0088, B:36:0x00ad] A[DONT_GENERATE, DONT_INLINE]] */
    public final void C(boolean z10, boolean z11, boolean z12, boolean z13) {
        long j;
        long j10;
        boolean z14;
        List list;
        this.f5105g.h();
        this.N = null;
        this.B = false;
        k kVar = this.f5111n;
        kVar.f5083f = false;
        d7.c0 c0Var = kVar.f5078a;
        if (c0Var.f21474b) {
            c0Var.a(c0Var.getPositionUs());
            c0Var.f21474b = false;
        }
        this.K = 0L;
        for (j1 j1Var : this.f5099a) {
            try {
                c(j1Var);
            } catch (m | RuntimeException e10) {
                d7.p.c("ExoPlayerImplInternal", "Disable failed.", e10);
            }
        }
        if (z10) {
            for (j1 j1Var2 : this.f5099a) {
                try {
                    j1Var2.reset();
                } catch (RuntimeException e11) {
                    d7.p.c("ExoPlayerImplInternal", "Reset failed.", e11);
                }
            }
        }
        this.I = 0;
        e1 e1Var = this.f5119w;
        g6.q.a aVar = e1Var.f4968b;
        long jLongValue = e1Var.f4984s;
        if (this.f5119w.f4968b.a()) {
            j = this.f5119w.f4969c;
        } else {
            e1 e1Var2 = this.f5119w;
            q1.b bVar = this.f5108k;
            g6.q.a aVar2 = e1Var2.f4968b;
            q1 q1Var = e1Var2.f4967a;
            if (q1Var.p() || q1Var.g(aVar2.f23253a, bVar).f5219f) {
                j = this.f5119w.f4969c;
            } else {
                j = this.f5119w.f4984s;
            }
        }
        if (z11) {
            this.J = null;
            Pair<g6.q.a, Long> pairI = i(this.f5119w.f4967a);
            aVar = (g6.q.a) pairI.first;
            jLongValue = ((Long) pairI.second).longValue();
            j = -9223372036854775807L;
            if (aVar.equals(this.f5119w.f4968b)) {
                j10 = jLongValue;
                z14 = false;
            } else {
                z14 = true;
                j10 = jLongValue;
            }
        } else {
            j10 = jLongValue;
            z14 = false;
        }
        g6.q.a aVar3 = aVar;
        this.f5115r.b();
        this.C = false;
        e1 e1Var3 = this.f5119w;
        q1 q1Var2 = e1Var3.f4967a;
        int i10 = e1Var3.f4971e;
        m mVar = z13 ? null : e1Var3.f4972f;
        TrackGroupArray trackGroupArray = z14 ? TrackGroupArray.f9691d : e1Var3.f4974h;
        b7.i iVar = z14 ? this.f5102d : e1Var3.f4975i;
        if (z14) {
            q9.r.b bVar2 = q9.r.f31581b;
            list = q9.l0.f31543e;
        } else {
            list = e1Var3.j;
        }
        this.f5119w = new e1(q1Var2, aVar3, j, j10, i10, mVar, false, trackGroupArray, iVar, list, aVar3, e1Var3.f4977l, e1Var3.f4978m, e1Var3.f4979n, j10, 0L, j10, this.H, false);
        if (z12) {
            b1 b1Var = this.f5116s;
            HashMap<b1.c, b1.b> map = b1Var.f4930g;
            for (b1.b bVar3 : map.values()) {
                try {
                    bVar3.f4938a.f(bVar3.f4939b);
                } catch (RuntimeException e12) {
                    d7.p.c("MediaSourceList", "Failed to release child source.", e12);
                }
                g6.q qVar = bVar3.f4938a;
                b1.a aVar4 = bVar3.f4940c;
                qVar.b(aVar4);
                bVar3.f4938a.j(aVar4);
            }
            map.clear();
            b1Var.f4931h.clear();
            b1Var.j = false;
        }
    }

    public final void D() {
        v0 v0Var = this.f5115r.f5348h;
        this.A = v0Var != null && v0Var.f5314f.f5331h && this.f5122z;
    }

    public final void E(long j) throws m {
        v0 v0Var = this.f5115r.f5348h;
        if (v0Var != null) {
            j += v0Var.f5322o;
        }
        this.K = j;
        this.f5111n.f5078a.a(j);
        for (j1 j1Var : this.f5099a) {
            if (r(j1Var)) {
                j1Var.resetPosition(this.K);
            }
        }
        for (v0 v0Var2 = r0.f5348h; v0Var2 != null; v0Var2 = v0Var2.f5319l) {
            for (com.google.android.exoplayer2.trackselection.b bVar : v0Var2.f5321n.f4563c) {
            }
        }
    }

    public final void F(q1 q1Var, q1 q1Var2) {
        if (q1Var.p() && q1Var2.p()) {
            return;
        }
        ArrayList<c> arrayList = this.f5112o;
        int size = arrayList.size() - 1;
        if (size < 0) {
            Collections.sort(arrayList);
        } else {
            arrayList.get(size).getClass();
            throw null;
        }
    }

    public final void I(boolean z10) throws m {
        g6.q.a aVar = this.f5115r.f5348h.f5314f.f5324a;
        long jK = K(aVar, this.f5119w.f4984s, true, false);
        if (jK != this.f5119w.f4984s) {
            e1 e1Var = this.f5119w;
            this.f5119w = p(aVar, jK, e1Var.f4969c, e1Var.f4970d, z10, 5);
        }
    }

    /* JADX WARN: Code duplicated, block: B:102:0x00c7 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:23:0x00a0 A[Catch: all -> 0x00a3, TryCatch #1 {all -> 0x00a3, blocks: (B:21:0x0096, B:23:0x00a0, B:30:0x00ac, B:32:0x00b2, B:33:0x00b5, B:35:0x00bd, B:39:0x00cd, B:43:0x00d5), top: B:97:0x0096 }] */
    /* JADX WARN: Code duplicated, block: B:28:0x00a9  */
    /* JADX WARN: Code duplicated, block: B:30:0x00ac A[Catch: all -> 0x00a3, TryCatch #1 {all -> 0x00a3, blocks: (B:21:0x0096, B:23:0x00a0, B:30:0x00ac, B:32:0x00b2, B:33:0x00b5, B:35:0x00bd, B:39:0x00cd, B:43:0x00d5), top: B:97:0x0096 }] */
    /* JADX WARN: Code duplicated, block: B:32:0x00b2 A[Catch: all -> 0x00a3, TryCatch #1 {all -> 0x00a3, blocks: (B:21:0x0096, B:23:0x00a0, B:30:0x00ac, B:32:0x00b2, B:33:0x00b5, B:35:0x00bd, B:39:0x00cd, B:43:0x00d5), top: B:97:0x0096 }] */
    /* JADX WARN: Code duplicated, block: B:35:0x00bd A[Catch: all -> 0x00a3, TRY_LEAVE, TryCatch #1 {all -> 0x00a3, blocks: (B:21:0x0096, B:23:0x00a0, B:30:0x00ac, B:32:0x00b2, B:33:0x00b5, B:35:0x00bd, B:39:0x00cd, B:43:0x00d5), top: B:97:0x0096 }] */
    /* JADX WARN: Code duplicated, block: B:45:0x00de  */
    /* JADX WARN: Code duplicated, block: B:60:0x010f  */
    /* JADX WARN: Code duplicated, block: B:63:0x0119  */
    /* JADX WARN: Code duplicated, block: B:64:0x011b  */
    /* JADX WARN: Code duplicated, block: B:67:0x0124  */
    /* JADX WARN: Code duplicated, block: B:69:0x0127  */
    /* JADX WARN: Code duplicated, block: B:73:0x0131  */
    /* JADX WARN: Code duplicated, block: B:74:0x0134  */
    /* JADX WARN: Type inference failed for: r0v16, types: [g6.o, java.lang.Object] */
    public final void J(f fVar) throws Throwable {
        long jLongValue;
        g6.q.a aVarL;
        long j;
        boolean z10;
        long j10;
        long j11;
        v0 v0Var;
        long jF;
        e1 e1Var;
        int i10;
        long j12;
        boolean z11;
        g6.q.a aVar;
        int i11;
        long j13;
        boolean z12;
        y0 y0Var;
        boolean z13;
        long jK;
        boolean z14;
        boolean z15;
        g6.q.a aVar2;
        long j14;
        m0 m0Var = this;
        m0Var.f5120x.a(1);
        Pair<Object, Long> pairG = G(m0Var.f5119w.f4967a, fVar, true, m0Var.D, m0Var.E, m0Var.j, m0Var.f5108k);
        try {
            if (pairG != null) {
                Object obj = pairG.first;
                jLongValue = ((Long) pairG.second).longValue();
                long j15 = fVar.f5142c == -9223372036854775807L ? -9223372036854775807L : jLongValue;
                aVarL = m0Var.f5115r.l(m0Var.f5119w.f4967a, obj, jLongValue);
                if (aVarL.a()) {
                    m0Var.f5119w.f4967a.g(aVarL.f23253a, m0Var.f5108k);
                    if (m0Var.f5108k.c(aVarL.f23254b) == aVarL.f23255c) {
                        m0Var.f5108k.f5220g.getClass();
                    }
                    j10 = j15;
                    z10 = true;
                    jLongValue = 0;
                } else {
                    j = 0;
                    z10 = fVar.f5142c == -9223372036854775807L;
                    j10 = j15;
                }
                if (m0Var.f5119w.f4967a.p()) {
                    if (pairG == null) {
                        if (m0Var.f5119w.f4971e != 1) {
                            m0Var.X(4);
                        }
                        m0Var.C(false, true, false, true);
                    } else {
                        if (aVarL.equals(m0Var.f5119w.f4968b)) {
                            try {
                                v0Var = m0Var.f5115r.f5348h;
                                if (v0Var == null && v0Var.f5312d && jLongValue != j) {
                                    jF = v0Var.f5309a.f(jLongValue, m0Var.f5118v);
                                } else {
                                    jF = jLongValue;
                                }
                                if (c5.f.c(jF) != c5.f.c(m0Var.f5119w.f4984s) && ((i10 = (e1Var = m0Var.f5119w).f4971e) == 2 || i10 == 3)) {
                                    j12 = e1Var.f4984s;
                                    z11 = z10;
                                    aVar = aVarL;
                                    i11 = 2;
                                    j13 = j12;
                                }
                            } catch (Throwable th2) {
                                th = th2;
                                aVarL = aVarL;
                                j11 = jLongValue;
                                m0Var.f5119w = m0Var.p(aVarL, j11, j10, j11, z10, 2);
                                throw th;
                            }
                        } else {
                            jF = jLongValue;
                        }
                        try {
                            if (m0Var.f5119w.f4971e == 4) {
                                z12 = true;
                            } else {
                                z12 = false;
                            }
                            y0Var = m0Var.f5115r;
                            if (y0Var.f5348h != y0Var.f5349i) {
                                z13 = true;
                            } else {
                                z13 = false;
                            }
                            jK = m0Var.K(aVarL, jF, z13, z12);
                            if (jLongValue != jK) {
                                z14 = true;
                            } else {
                                z14 = false;
                            }
                            z15 = z10 | z14;
                            try {
                                e1 e1Var2 = m0Var.f5119w;
                                aVar2 = aVarL;
                                try {
                                    q1 q1Var = e1Var2.f4967a;
                                    j14 = j10;
                                    try {
                                        m0Var.e0(q1Var, aVar2, q1Var, e1Var2.f4968b, j14);
                                        aVar = aVar2;
                                        j10 = j14;
                                        z11 = z15;
                                        j12 = jK;
                                        i11 = 2;
                                        j13 = j12;
                                        m0Var = this;
                                    } catch (Throwable th3) {
                                        th = th3;
                                        aVarL = aVar2;
                                        j10 = j14;
                                        z10 = z15;
                                        j11 = jK;
                                        m0Var.f5119w = m0Var.p(aVarL, j11, j10, j11, z10, 2);
                                        throw th;
                                    }
                                } catch (Throwable th4) {
                                    th = th4;
                                    aVarL = aVar2;
                                    j10 = j10;
                                    z10 = z15;
                                    j11 = jK;
                                    m0Var.f5119w = m0Var.p(aVarL, j11, j10, j11, z10, 2);
                                    throw th;
                                }
                            } catch (Throwable th5) {
                                th = th5;
                            }
                        } catch (Throwable th6) {
                            th = th6;
                            j10 = j10;
                            j11 = jLongValue;
                            m0Var.f5119w = m0Var.p(aVarL, j11, j10, j11, z10, 2);
                            throw th;
                        }
                    }
                    m0Var.f5119w = m0Var.p(aVar, j12, j10, j13, z11, i11);
                    return;
                }
                m0Var.J = fVar;
                z11 = z10;
                aVar = aVarL;
                j12 = jLongValue;
                i11 = 2;
                j13 = j12;
                m0Var = this;
                m0Var.f5119w = m0Var.p(aVar, j12, j10, j13, z11, i11);
                return;
            }
            Pair<g6.q.a, Long> pairI = m0Var.i(m0Var.f5119w.f4967a);
            aVarL = (g6.q.a) pairI.first;
            jLongValue = ((Long) pairI.second).longValue();
            z10 = !m0Var.f5119w.f4967a.p();
            j10 = -9223372036854775807L;
            if (m0Var.f5119w.f4967a.p()) {
                if (pairG == null) {
                    if (m0Var.f5119w.f4971e != 1) {
                        m0Var.X(4);
                    }
                    m0Var.C(false, true, false, true);
                } else {
                    if (aVarL.equals(m0Var.f5119w.f4968b)) {
                        v0Var = m0Var.f5115r.f5348h;
                        if (v0Var == null) {
                            jF = jLongValue;
                        } else {
                            jF = jLongValue;
                        }
                        if (c5.f.c(jF) != c5.f.c(m0Var.f5119w.f4984s)) {
                        }
                    } else {
                        jF = jLongValue;
                    }
                    if (m0Var.f5119w.f4971e == 4) {
                        z12 = true;
                    } else {
                        z12 = false;
                    }
                    y0Var = m0Var.f5115r;
                    if (y0Var.f5348h != y0Var.f5349i) {
                        z13 = true;
                    } else {
                        z13 = false;
                    }
                    jK = m0Var.K(aVarL, jF, z13, z12);
                    if (jLongValue != jK) {
                        z14 = true;
                    } else {
                        z14 = false;
                    }
                    z15 = z10 | z14;
                    e1 e1Var3 = m0Var.f5119w;
                    aVar2 = aVarL;
                    q1 q1Var2 = e1Var3.f4967a;
                    j14 = j10;
                    m0Var.e0(q1Var2, aVar2, q1Var2, e1Var3.f4968b, j14);
                    aVar = aVar2;
                    j10 = j14;
                    z11 = z15;
                    j12 = jK;
                    i11 = 2;
                    j13 = j12;
                    m0Var = this;
                }
                m0Var.f5119w = m0Var.p(aVar, j12, j10, j13, z11, i11);
                return;
            }
            m0Var.J = fVar;
            z11 = z10;
            aVar = aVarL;
            j12 = jLongValue;
            i11 = 2;
            j13 = j12;
            m0Var = this;
            m0Var.f5119w = m0Var.p(aVar, j12, j10, j13, z11, i11);
            return;
        } catch (Throwable th7) {
            th = th7;
        }
        j = 0;
    }

    /* JADX WARN: Type inference failed for: r9v5, types: [g6.o, java.lang.Object] */
    public final long K(g6.q.a aVar, long j, boolean z10, boolean z11) throws m {
        c0();
        this.B = false;
        if (z11 || this.f5119w.f4971e == 3) {
            X(2);
        }
        y0 y0Var = this.f5115r;
        v0 v0Var = y0Var.f5348h;
        v0 v0Var2 = v0Var;
        while (v0Var2 != null && !aVar.equals(v0Var2.f5314f.f5324a)) {
            v0Var2 = v0Var2.f5319l;
        }
        if (z10 || v0Var != v0Var2 || (v0Var2 != null && v0Var2.f5322o + j < 0)) {
            j1[] j1VarArr = this.f5099a;
            for (j1 j1Var : j1VarArr) {
                c(j1Var);
            }
            if (v0Var2 != null) {
                while (y0Var.f5348h != v0Var2) {
                    y0Var.a();
                }
                y0Var.k(v0Var2);
                v0Var2.f5322o = 0L;
                f(new boolean[j1VarArr.length]);
            }
        }
        if (v0Var2 != null) {
            ?? r10 = v0Var2.f5309a;
            y0Var.k(v0Var2);
            if (!v0Var2.f5312d) {
                v0Var2.f5314f = v0Var2.f5314f.b(j);
            } else if (v0Var2.f5313e) {
                j = r10.c(j);
                r10.s(j - this.f5109l, this.f5110m);
            }
            E(j);
            t();
        } else {
            y0Var.b();
            E(j);
        }
        l(false);
        this.f5105g.k(2);
        return j;
    }

    public final void L(h1 h1Var) throws m {
        d7.k kVar = this.f5105g;
        if (h1Var.f5020f != this.f5107i) {
            kVar.d(15, h1Var).b();
            return;
        }
        synchronized (h1Var) {
        }
        try {
            h1Var.f5015a.handleMessage(h1Var.f5018d, h1Var.f5019e);
            h1Var.b(true);
            int i10 = this.f5119w.f4971e;
            if (i10 == 3 || i10 == 2) {
                kVar.k(2);
            }
        } catch (Throwable th2) {
            h1Var.b(true);
            throw th2;
        }
    }

    public final void M(h1 h1Var) {
        Looper looper = h1Var.f5020f;
        if (looper.getThread().isAlive()) {
            this.f5113p.b(looper, null).i(new k0(this, h1Var));
        } else {
            d7.p.f("TAG", "Trying to send message on a dead thread.");
            h1Var.b(false);
        }
    }

    public final void O(boolean z10, AtomicBoolean atomicBoolean) {
        if (this.F != z10) {
            this.F = z10;
            if (!z10) {
                for (j1 j1Var : this.f5099a) {
                    if (!r(j1Var)) {
                        j1Var.reset();
                    }
                }
            }
        }
        if (atomicBoolean != null) {
            synchronized (this) {
                atomicBoolean.set(true);
                notifyAll();
            }
        }
    }

    public final void P(a aVar) throws Throwable {
        this.f5120x.a(1);
        int i10 = aVar.f5125c;
        g6.c0 c0Var = aVar.f5124b;
        ArrayList arrayList = aVar.f5123a;
        if (i10 != -1) {
            this.J = new f(new i1(arrayList, c0Var), aVar.f5125c, aVar.f5126d);
        }
        b1 b1Var = this.f5116s;
        ArrayList arrayList2 = b1Var.f4924a;
        b1Var.g(0, arrayList2.size());
        m(b1Var.a(arrayList2.size(), arrayList, c0Var), false);
    }

    public final void Q(boolean z10) {
        if (z10 == this.H) {
            return;
        }
        this.H = z10;
        e1 e1Var = this.f5119w;
        int i10 = e1Var.f4971e;
        if (z10 || i10 == 4 || i10 == 1) {
            this.f5119w = e1Var.c(z10);
        } else {
            this.f5105g.k(2);
        }
    }

    public final void R(boolean z10) throws m {
        this.f5122z = z10;
        D();
        if (this.A) {
            y0 y0Var = this.f5115r;
            if (y0Var.f5349i != y0Var.f5348h) {
                I(true);
                l(false);
            }
        }
    }

    public final void S(int i10, int i11, boolean z10, boolean z11) throws m {
        this.f5120x.a(z11 ? 1 : 0);
        d dVar = this.f5120x;
        dVar.f5127a = true;
        dVar.f5132f = true;
        dVar.f5133g = i11;
        this.f5119w = this.f5119w.d(i10, z10);
        this.B = false;
        for (v0 v0Var = this.f5115r.f5348h; v0Var != null; v0Var = v0Var.f5319l) {
            for (com.google.android.exoplayer2.trackselection.b bVar : v0Var.f5321n.f4563c) {
            }
        }
        if (!Y()) {
            c0();
            f0();
            return;
        }
        int i12 = this.f5119w.f4971e;
        d7.k kVar = this.f5105g;
        if (i12 == 3) {
            a0();
            kVar.k(2);
        } else if (i12 == 2) {
            kVar.k(2);
        }
    }

    public final void T(f1 f1Var) throws m {
        k kVar = this.f5111n;
        kVar.setPlaybackParameters(f1Var);
        f1 playbackParameters = kVar.getPlaybackParameters();
        o(playbackParameters, playbackParameters.f4993a, true, true);
    }

    public final void U(int i10) throws m {
        this.D = i10;
        q1 q1Var = this.f5119w.f4967a;
        y0 y0Var = this.f5115r;
        y0Var.f5346f = i10;
        if (!y0Var.n(q1Var)) {
            I(true);
        }
        l(false);
    }

    public final void V(boolean z10) throws m {
        this.E = z10;
        q1 q1Var = this.f5119w.f4967a;
        y0 y0Var = this.f5115r;
        y0Var.f5347g = z10;
        if (!y0Var.n(q1Var)) {
            I(true);
        }
        l(false);
    }

    public final void W(g6.c0 c0Var) throws Throwable {
        this.f5120x.a(1);
        b1 b1Var = this.f5116s;
        int size = b1Var.f4924a.size();
        if (c0Var.getLength() != size) {
            c0Var = c0Var.e().g(size);
        }
        b1Var.f4932i = c0Var;
        m(b1Var.b(), false);
    }

    public final void X(int i10) {
        e1 e1Var = this.f5119w;
        if (e1Var.f4971e != i10) {
            this.f5119w = e1Var.g(i10);
        }
    }

    public final boolean Y() {
        e1 e1Var = this.f5119w;
        return e1Var.f4977l && e1Var.f4978m == 0;
    }

    public final boolean Z(q1 q1Var, g6.q.a aVar) {
        if (aVar.a() || q1Var.p()) {
            return false;
        }
        int i10 = q1Var.g(aVar.f23253a, this.f5108k).f5216c;
        q1.c cVar = this.j;
        q1Var.n(i10, cVar);
        return cVar.a() && cVar.f5231i && cVar.f5228f != -9223372036854775807L;
    }

    @Override // g6.b0.a
    public final void a(g6.b0 b0Var) {
        this.f5105g.d(9, (g6.o) b0Var).b();
    }

    public final void a0() throws m {
        this.B = false;
        k kVar = this.f5111n;
        kVar.f5083f = true;
        d7.c0 c0Var = kVar.f5078a;
        if (!c0Var.f21474b) {
            c0Var.f21476d = c0Var.f21473a.c();
            c0Var.f21474b = true;
        }
        for (j1 j1Var : this.f5099a) {
            if (r(j1Var)) {
                j1Var.start();
            }
        }
    }

    public final void b(a aVar, int i10) throws Throwable {
        this.f5120x.a(1);
        b1 b1Var = this.f5116s;
        if (i10 == -1) {
            i10 = b1Var.f4924a.size();
        }
        m(b1Var.a(i10, aVar.f5123a, aVar.f5124b), false);
    }

    public final void b0(boolean z10, boolean z11) {
        C(z10 || !this.F, false, true, false);
        this.f5120x.a(z11 ? 1 : 0);
        this.f5103e.c(true);
        X(1);
    }

    public final void c(j1 j1Var) throws m {
        if (r(j1Var)) {
            k kVar = this.f5111n;
            if (j1Var == kVar.f5080c) {
                kVar.f5081d = null;
                kVar.f5080c = null;
                kVar.f5082e = true;
            }
            if (j1Var.getState() == 2) {
                j1Var.stop();
            }
            j1Var.disable();
            this.I--;
        }
    }

    public final void c0() throws m {
        k kVar = this.f5111n;
        kVar.f5083f = false;
        d7.c0 c0Var = kVar.f5078a;
        if (c0Var.f21474b) {
            c0Var.a(c0Var.getPositionUs());
            c0Var.f21474b = false;
        }
        for (j1 j1Var : this.f5099a) {
            if (r(j1Var) && j1Var.getState() == 2) {
                j1Var.stop();
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:16:0x004d  */
    /* JADX WARN: Code duplicated, block: B:32:0x0081  */
    /* JADX WARN: Code duplicated, block: B:336:0x0538  */
    /* JADX WARN: Code duplicated, block: B:343:0x0547  */
    /* JADX WARN: Code duplicated, block: B:345:0x0552  */
    /* JADX WARN: Code duplicated, block: B:50:0x00ff  */
    /* JADX WARN: Code duplicated, block: B:53:0x0104  */
    /* JADX WARN: Code duplicated, block: B:54:0x010d  */
    /* JADX WARN: Code duplicated, block: B:57:0x012b  */
    /* JADX WARN: Type inference failed for: r10v15, types: [g6.b0, java.lang.Object] */
    /* JADX WARN: Type inference failed for: r3v22, types: [g6.o, java.lang.Object] */
    /* JADX WARN: Type inference failed for: r3v45, types: [g6.b0, java.lang.Object] */
    /* JADX WARN: Type inference failed for: r4v1, types: [g6.o, java.lang.Object] */
    /* JADX WARN: Type inference failed for: r6v9, types: [g6.o, java.lang.Object] */
    /* JADX WARN: Type inference failed for: r7v34, types: [g6.o, java.lang.Object] */
    /* JADX WARN: Type inference failed for: r9v37, types: [g6.b0, java.lang.Object] */
    public final void d() throws IOException, m {
        long j;
        long j10;
        int i10;
        boolean z10;
        long j11;
        m mVar;
        boolean z11;
        boolean z12;
        boolean zS;
        boolean z13;
        int i11;
        int i12;
        boolean z14;
        boolean z15;
        long j12;
        long j13;
        long j14;
        v0 v0Var;
        v0 v0Var2;
        v0 v0Var3;
        v0 v0Var4;
        j1[] j1VarArr;
        long jA = this.f5113p.a();
        long j15 = Long.MIN_VALUE;
        m mVar2 = null;
        if (this.f5119w.f4967a.p() || !this.f5116s.j) {
            j = jA;
            j10 = Long.MIN_VALUE;
            i10 = 1;
            z10 = false;
            j11 = -9223372036854775807L;
            mVar = null;
        } else {
            y0 y0Var = this.f5115r;
            long j16 = this.K;
            v0 v0Var5 = y0Var.j;
            if (v0Var5 == null) {
                j12 = -9223372036854775807L;
            } else {
                d7.a.d(v0Var5.f5319l == null);
                if (v0Var5.f5312d) {
                    j12 = -9223372036854775807L;
                    v0Var5.f5309a.t(j16 - v0Var5.f5322o);
                } else {
                    j12 = -9223372036854775807L;
                }
            }
            y0 y0Var2 = this.f5115r;
            v0 v0Var6 = y0Var2.j;
            if (v0Var6 == null || (!v0Var6.f5314f.f5332i && v0Var6.f5312d && ((!v0Var6.f5313e || v0Var6.f5309a.g() == Long.MIN_VALUE) && y0Var2.j.f5314f.f5328e != j12 && y0Var2.f5350k < 100))) {
                y0 y0Var3 = this.f5115r;
                long j17 = this.K;
                e1 e1Var = this.f5119w;
                v0 v0Var7 = y0Var3.j;
                w0 w0VarD = v0Var7 == null ? y0Var3.d(e1Var.f4967a, e1Var.f4968b, e1Var.f4969c, e1Var.f4984s) : y0Var3.c(e1Var.f4967a, v0Var7, j17);
                if (w0VarD != null) {
                    y0 y0Var4 = this.f5115r;
                    k1[] k1VarArr = this.f5100b;
                    b7.h hVar = this.f5101c;
                    c7.m mVar3 = this.f5103e.f5068a;
                    b1 b1Var = this.f5116s;
                    b7.i iVar = this.f5102d;
                    v0 v0Var8 = y0Var4.j;
                    if (v0Var8 == null) {
                        if (w0VarD.f5324a.a()) {
                            j13 = w0VarD.f5326c;
                            if (j13 != j12) {
                            }
                            v0Var = new v0(k1VarArr, j14, hVar, mVar3, b1Var, w0VarD, iVar);
                            v0Var2 = y0Var4.j;
                            if (v0Var2 == null) {
                                y0Var4.f5348h = v0Var;
                                y0Var4.f5349i = v0Var;
                            } else if (v0Var != v0Var2.f5319l) {
                                v0Var2.b();
                                v0Var2.f5319l = v0Var;
                                v0Var2.c();
                            }
                            y0Var4.f5351l = null;
                            y0Var4.j = v0Var;
                            y0Var4.f5350k++;
                            y0Var4.j();
                            v0Var.f5309a.h(this, w0VarD.f5325b);
                            if (this.f5115r.f5348h == v0Var) {
                                E(v0Var.e());
                            }
                            l(false);
                        }
                        hVar = hVar;
                        j14 = 0;
                        v0Var = new v0(k1VarArr, j14, hVar, mVar3, b1Var, w0VarD, iVar);
                        v0Var2 = y0Var4.j;
                        if (v0Var2 == null) {
                            y0Var4.f5348h = v0Var;
                            y0Var4.f5349i = v0Var;
                        } else if (v0Var != v0Var2.f5319l) {
                            v0Var2.b();
                            v0Var2.f5319l = v0Var;
                            v0Var2.c();
                        }
                        y0Var4.f5351l = null;
                        y0Var4.j = v0Var;
                        y0Var4.f5350k++;
                        y0Var4.j();
                        v0Var.f5309a.h(this, w0VarD.f5325b);
                        if (this.f5115r.f5348h == v0Var) {
                            E(v0Var.e());
                        }
                        l(false);
                    } else {
                        j13 = (v0Var8.f5322o + v0Var8.f5314f.f5328e) - w0VarD.f5325b;
                    }
                    j14 = j13;
                    v0Var = new v0(k1VarArr, j14, hVar, mVar3, b1Var, w0VarD, iVar);
                    v0Var2 = y0Var4.j;
                    if (v0Var2 == null) {
                        y0Var4.f5348h = v0Var;
                        y0Var4.f5349i = v0Var;
                    } else if (v0Var != v0Var2.f5319l) {
                        v0Var2.b();
                        v0Var2.f5319l = v0Var;
                        v0Var2.c();
                    }
                    y0Var4.f5351l = null;
                    y0Var4.j = v0Var;
                    y0Var4.f5350k++;
                    y0Var4.j();
                    v0Var.f5309a.h(this, w0VarD.f5325b);
                    if (this.f5115r.f5348h == v0Var) {
                        E(v0Var.e());
                    }
                    l(false);
                }
            }
            if (this.C) {
                this.C = q();
                d0();
            } else {
                t();
            }
            j1[] j1VarArr2 = this.f5099a;
            y0 y0Var5 = this.f5115r;
            v0 v0Var9 = y0Var5.f5349i;
            if (v0Var9 != null) {
                if (v0Var9.f5319l == null || this.A) {
                    if (v0Var9.f5314f.f5332i || this.A) {
                        for (int i13 = 0; i13 < j1VarArr2.length; i13++) {
                            j1 j1Var = j1VarArr2[i13];
                            g6.a0 a0Var = v0Var9.f5311c[i13];
                            if (a0Var != null && j1Var.getStream() == a0Var && j1Var.hasReadStreamToEnd()) {
                                long j18 = v0Var9.f5314f.f5328e;
                                N(j1Var, (j18 == j12 || j18 == Long.MIN_VALUE) ? j12 : v0Var9.f5322o + j18);
                            }
                        }
                    }
                } else if (v0Var9.f5312d) {
                    int i14 = 0;
                    while (true) {
                        if (i14 >= j1VarArr2.length) {
                            v0 v0Var10 = v0Var9.f5319l;
                            if (!v0Var10.f5312d && this.K < v0Var10.e()) {
                                break;
                            }
                            b7.i iVar2 = v0Var9.f5321n;
                            v0 v0Var11 = y0Var5.f5349i;
                            d7.a.d((v0Var11 == null || v0Var11.f5319l == null) ? false : true);
                            y0Var5.f5349i = y0Var5.f5349i.f5319l;
                            y0Var5.j();
                            v0 v0Var12 = y0Var5.f5349i;
                            b7.i iVar3 = v0Var12.f5321n;
                            if (v0Var12.f5312d && v0Var12.f5309a.k() != j12) {
                                long jE = v0Var12.e();
                                for (j1 j1Var2 : j1VarArr2) {
                                    if (j1Var2.getStream() != null) {
                                        N(j1Var2, jE);
                                    }
                                }
                                break;
                            }
                            for (int i15 = 0; i15 < j1VarArr2.length; i15++) {
                                boolean zB = iVar2.b(i15);
                                boolean zB2 = iVar3.b(i15);
                                if (zB && !j1VarArr2[i15].isCurrentStreamFinal()) {
                                    boolean z16 = this.f5100b[i15].getTrackType() == 7;
                                    l1 l1Var = iVar2.f4562b[i15];
                                    l1 l1Var2 = iVar3.f4562b[i15];
                                    if (!zB2 || !l1Var2.equals(l1Var) || z16) {
                                        N(j1VarArr2[i15], v0Var12.e());
                                    }
                                }
                            }
                            break;
                        }
                        j1 j1Var3 = j1VarArr2[i14];
                        g6.a0 a0Var2 = v0Var9.f5311c[i14];
                        if (j1Var3.getStream() != a0Var2) {
                            break;
                        }
                        if (a0Var2 != null && !j1Var3.hasReadStreamToEnd()) {
                            v0 v0Var13 = v0Var9.f5319l;
                            if (!v0Var9.f5314f.f5329f || !v0Var13.f5312d || (!(j1Var3 instanceof r6.k) && j1Var3.getReadingPositionUs() < v0Var13.e())) {
                                break;
                            }
                        }
                        i14++;
                    }
                }
            }
            y0 y0Var6 = this.f5115r;
            v0 v0Var14 = y0Var6.f5349i;
            if (v0Var14 != null && y0Var6.f5348h != v0Var14 && !v0Var14.f5315g) {
                b7.i iVar4 = v0Var14.f5321n;
                g6.a0[] a0VarArr = v0Var14.f5311c;
                int i16 = 0;
                boolean z17 = false;
                while (true) {
                    j1VarArr = this.f5099a;
                    if (i16 >= j1VarArr.length) {
                        break;
                    }
                    j1 j1Var4 = j1VarArr[i16];
                    if (r(j1Var4)) {
                        boolean z18 = j1Var4.getStream() != a0VarArr[i16];
                        if (!iVar4.b(i16) || z18) {
                            if (!j1Var4.isCurrentStreamFinal()) {
                                com.google.android.exoplayer2.trackselection.b bVar = iVar4.f4563c[i16];
                                int length = bVar != null ? bVar.length() : 0;
                                Format[] formatArr = new Format[length];
                                for (int i17 = 0; i17 < length; i17++) {
                                    formatArr[i17] = bVar.b(i17);
                                }
                                j1Var4.replaceStream(formatArr, a0VarArr[i16], v0Var14.e(), v0Var14.f5322o);
                            } else if (j1Var4.isEnded()) {
                                c(j1Var4);
                            } else {
                                z17 = true;
                            }
                        }
                    }
                    i16++;
                }
                if (!z17) {
                    f(new boolean[j1VarArr.length]);
                }
            }
            y0 y0Var7 = this.f5115r;
            boolean z19 = false;
            while (Y() && !this.A && (v0Var3 = y0Var7.f5348h) != null && (v0Var4 = v0Var3.f5319l) != null && this.K >= v0Var4.e() && v0Var4.f5315g) {
                if (z19) {
                    u();
                }
                v0 v0Var15 = y0Var7.f5348h;
                v0 v0VarA = y0Var7.a();
                w0 w0Var = v0VarA.f5314f;
                m mVar4 = mVar2;
                g6.q.a aVar = w0Var.f5324a;
                long j19 = w0Var.f5325b;
                e1 e1VarP = p(aVar, j19, w0Var.f5326c, j19, true, 0);
                this.f5119w = e1VarP;
                q1 q1Var = e1VarP.f4967a;
                e0(q1Var, v0VarA.f5314f.f5324a, q1Var, v0Var15.f5314f.f5324a, -9223372036854775807L);
                D();
                f0();
                mVar2 = mVar4;
                j15 = j15;
                j12 = j12;
                jA = jA;
                z19 = true;
            }
            j = jA;
            j11 = j12;
            i10 = 1;
            mVar = mVar2;
            j10 = j15;
            z10 = false;
        }
        int i18 = this.f5119w.f4971e;
        if (i18 == i10 || i18 == 4) {
            this.f5105g.h();
            return;
        }
        v0 v0Var16 = this.f5115r.f5348h;
        if (v0Var16 == null) {
            d7.k kVar = this.f5105g;
            kVar.h();
            kVar.j(j + 10);
            return;
        }
        a4.c.c("doSomeWork");
        f0();
        long j20 = 1000;
        if (v0Var16.f5312d) {
            long jElapsedRealtime = SystemClock.elapsedRealtime() * 1000;
            v0Var16.f5309a.s(this.f5119w.f4984s - this.f5109l, this.f5110m);
            z11 = true;
            int i19 = 0;
            z12 = true;
            while (true) {
                j1[] j1VarArr3 = this.f5099a;
                if (i19 >= j1VarArr3.length) {
                    break;
                }
                j1 j1Var5 = j1VarArr3[i19];
                if (r(j1Var5)) {
                    j1Var5.render(this.K, jElapsedRealtime);
                    z12 = z12 && j1Var5.isEnded();
                    boolean z20 = v0Var16.f5311c[i19] != j1Var5.getStream();
                    boolean z21 = z20 || (!z20 && j1Var5.hasReadStreamToEnd()) || j1Var5.isReady() || j1Var5.isEnded();
                    z11 = z11 && z21;
                    if (!z21) {
                        j1Var5.maybeThrowStreamError();
                    }
                }
                i19++;
            }
        } else {
            v0Var16.f5309a.n();
            z11 = true;
            z12 = true;
        }
        long j21 = v0Var16.f5314f.f5328e;
        boolean z22 = z12 && v0Var16.f5312d && (j21 == j11 || j21 <= this.f5119w.f4984s);
        if (z22 && this.A) {
            this.A = z10;
            S(this.f5119w.f4978m, 5, z10, z10);
        }
        if (z22 && v0Var16.f5314f.f5332i) {
            X(4);
            c0();
            j20 = 1000;
        } else {
            e1 e1Var2 = this.f5119w;
            if (e1Var2.f4971e == 2) {
                y0 y0Var8 = this.f5115r;
                if (this.I == 0) {
                    zS = s();
                } else if (z11) {
                    if (e1Var2.f4973g) {
                        long j22 = Z(e1Var2.f4967a, y0Var8.f5348h.f5314f.f5324a) ? ((i) this.f5117t).f5031h : j11;
                        v0 v0Var17 = y0Var8.j;
                        boolean z23 = v0Var17.f5312d && (!v0Var17.f5313e || v0Var17.f5309a.g() == j10) && v0Var17.f5314f.f5332i;
                        boolean z24 = v0Var17.f5314f.f5324a.a() && !v0Var17.f5312d;
                        if (z23 || z24) {
                            z11 = z11;
                            j20 = 1000;
                        } else {
                            j jVar = this.f5103e;
                            long j23 = this.f5119w.f4982q;
                            v0 v0Var18 = this.f5115r.j;
                            long jMax = v0Var18 == null ? 0L : Math.max(0L, j23 - (this.K - v0Var18.f5322o));
                            float f10 = this.f5111n.getPlaybackParameters().f4993a;
                            boolean z25 = this.B;
                            jVar.getClass();
                            long jY = d7.j0.y(jMax, f10);
                            long jMin = z25 ? jVar.f5072e : jVar.f5071d;
                            if (j22 != -9223372036854775807L) {
                                jMin = Math.min(j22 / 2, jMin);
                            }
                            if (jMin <= 0 || jY >= jMin) {
                                z13 = true;
                            } else {
                                c7.m mVar5 = jVar.f5068a;
                                synchronized (mVar5) {
                                    i11 = mVar5.f5435f * mVar5.f5431b;
                                }
                                if (i11 >= jVar.f5075h) {
                                    z13 = true;
                                } else {
                                    z13 = false;
                                }
                            }
                            if (!z13) {
                                zS = false;
                            }
                        }
                        zS = true;
                    } else {
                        zS = true;
                    }
                    if (zS) {
                        X(3);
                        this.N = mVar;
                        if (Y()) {
                            a0();
                        }
                    }
                } else {
                    zS = false;
                }
                if (zS) {
                    X(3);
                    this.N = mVar;
                    if (Y()) {
                        a0();
                    }
                }
            } else {
                z11 = z11;
                j20 = 1000;
            }
            if (this.f5119w.f4971e == 3 && (this.I != 0 ? !z11 : !s())) {
                this.B = Y();
                X(2);
                if (this.B) {
                    for (v0 v0Var19 = this.f5115r.f5348h; v0Var19 != null; v0Var19 = v0Var19.f5319l) {
                        for (com.google.android.exoplayer2.trackselection.b bVar2 : v0Var19.f5321n.f4563c) {
                        }
                    }
                    i iVar5 = (i) this.f5117t;
                    long j24 = iVar5.f5031h;
                    if (j24 != j11) {
                        long j25 = j24 + iVar5.f5025b;
                        iVar5.f5031h = j25;
                        long j26 = iVar5.f5030g;
                        if (j26 != j11 && j25 > j26) {
                            iVar5.f5031h = j26;
                        }
                        iVar5.f5034l = j11;
                    }
                }
                c0();
            }
        }
        if (this.f5119w.f4971e == 2) {
            int i20 = 0;
            while (true) {
                j1[] j1VarArr4 = this.f5099a;
                if (i20 >= j1VarArr4.length) {
                    break;
                }
                if (r(j1VarArr4[i20]) && this.f5099a[i20].getStream() == v0Var16.f5311c[i20]) {
                    this.f5099a[i20].maybeThrowStreamError();
                }
                i20++;
            }
            e1 e1Var3 = this.f5119w;
            if (!e1Var3.f4973g && e1Var3.f4983r < 500000 && q()) {
                throw new IllegalStateException("Playback stuck buffering and not loading");
            }
        }
        boolean z26 = this.H;
        e1 e1Var4 = this.f5119w;
        if (z26 != e1Var4.f4980o) {
            this.f5119w = e1Var4.c(z26);
        }
        if ((Y() && this.f5119w.f4971e == 3) || (i12 = this.f5119w.f4971e) == 2) {
            if (this.H && this.G) {
                z15 = false;
            } else {
                d7.k kVar2 = this.f5105g;
                kVar2.h();
                kVar2.j(j + 10);
                z15 = true;
            }
            z14 = !z15;
        } else {
            if (this.I == 0 || i12 == 4) {
                this.f5105g.h();
            } else {
                d7.k kVar3 = this.f5105g;
                kVar3.h();
                kVar3.j(j + j20);
            }
            z14 = false;
        }
        e1 e1Var5 = this.f5119w;
        if (e1Var5.f4981p != z14) {
            this.f5119w = new e1(e1Var5.f4967a, e1Var5.f4968b, e1Var5.f4969c, e1Var5.f4970d, e1Var5.f4971e, e1Var5.f4972f, e1Var5.f4973g, e1Var5.f4974h, e1Var5.f4975i, e1Var5.j, e1Var5.f4976k, e1Var5.f4977l, e1Var5.f4978m, e1Var5.f4979n, e1Var5.f4982q, e1Var5.f4983r, e1Var5.f4984s, e1Var5.f4980o, z14);
            z10 = false;
        }
        this.G = z10;
        a4.c.h();
    }

    /* JADX WARN: Type inference failed for: r1v6, types: [g6.b0, java.lang.Object] */
    public final void d0() {
        v0 v0Var = this.f5115r.j;
        boolean z10 = this.C || (v0Var != null && v0Var.f5309a.isLoading());
        e1 e1Var = this.f5119w;
        if (z10 != e1Var.f4973g) {
            this.f5119w = new e1(e1Var.f4967a, e1Var.f4968b, e1Var.f4969c, e1Var.f4970d, e1Var.f4971e, e1Var.f4972f, z10, e1Var.f4974h, e1Var.f4975i, e1Var.j, e1Var.f4976k, e1Var.f4977l, e1Var.f4978m, e1Var.f4979n, e1Var.f4982q, e1Var.f4983r, e1Var.f4984s, e1Var.f4980o, e1Var.f4981p);
        }
    }

    @Override // g6.o.a
    public final void e(g6.o oVar) {
        this.f5105g.d(8, oVar).b();
    }

    public final void e0(q1 q1Var, g6.q.a aVar, q1 q1Var2, g6.q.a aVar2, long j) {
        if (!q1Var.p()) {
            boolean Z = Z(q1Var, aVar);
            Object obj = aVar.f23253a;
            if (Z) {
                q1.b bVar = this.f5108k;
                int i10 = q1Var.g(obj, bVar).f5216c;
                q1.c cVar = this.j;
                q1Var.n(i10, cVar);
                t0.e eVar = cVar.f5232k;
                int i11 = d7.j0.f21513a;
                i iVar = (i) this.f5117t;
                iVar.getClass();
                iVar.f5026c = c5.f.b(eVar.f5262a);
                iVar.f5029f = c5.f.b(eVar.f5263b);
                iVar.f5030g = c5.f.b(eVar.f5264c);
                float f10 = eVar.f5265d;
                if (f10 == -3.4028235E38f) {
                    f10 = 0.97f;
                }
                iVar.j = f10;
                float f11 = eVar.f5266e;
                if (f11 == -3.4028235E38f) {
                    f11 = 1.03f;
                }
                iVar.f5032i = f11;
                iVar.a();
                if (j != -9223372036854775807L) {
                    iVar.f5027d = g(q1Var, obj, j);
                    iVar.a();
                    return;
                }
                if (d7.j0.a(!q1Var2.p() ? q1Var2.m(q1Var2.g(aVar2.f23253a, bVar).f5216c, cVar, 0L).f5223a : null, cVar.f5223a)) {
                    return;
                }
                iVar.f5027d = -9223372036854775807L;
                iVar.a();
                return;
            }
        }
        k kVar = this.f5111n;
        float f12 = kVar.getPlaybackParameters().f4993a;
        f1 f1Var = this.f5119w.f4979n;
        if (f12 != f1Var.f4993a) {
            kVar.setPlaybackParameters(f1Var);
        }
    }

    /* JADX WARN: Code duplicated, block: B:48:0x00cf  */
    public final void f(boolean[] zArr) throws m {
        j1[] j1VarArr;
        int i10;
        d7.r rVar;
        y0 y0Var = this.f5115r;
        v0 v0Var = y0Var.f5349i;
        b7.i iVar = v0Var.f5321n;
        int i11 = 0;
        while (true) {
            j1VarArr = this.f5099a;
            if (i11 >= j1VarArr.length) {
                break;
            }
            if (!iVar.b(i11)) {
                j1VarArr[i11].reset();
            }
            i11++;
        }
        int i12 = 0;
        while (i12 < j1VarArr.length) {
            if (iVar.b(i12)) {
                boolean z10 = zArr[i12];
                j1 j1Var = j1VarArr[i12];
                if (r(j1Var)) {
                    i10 = i12;
                } else {
                    v0 v0Var2 = y0Var.f5349i;
                    boolean z11 = v0Var2 == y0Var.f5348h;
                    b7.i iVar2 = v0Var2.f5321n;
                    l1 l1Var = iVar2.f4562b[i12];
                    com.google.android.exoplayer2.trackselection.b bVar = iVar2.f4563c[i12];
                    int length = bVar != null ? bVar.length() : 0;
                    Format[] formatArr = new Format[length];
                    for (int i13 = 0; i13 < length; i13++) {
                        formatArr[i13] = bVar.b(i13);
                    }
                    boolean z12 = Y() && this.f5119w.f4971e == 3;
                    boolean z13 = !z10 && z12;
                    this.I++;
                    i10 = i12;
                    j1Var.enable(l1Var, formatArr, v0Var2.f5311c[i12], this.K, z13, z11, v0Var2.e(), v0Var2.f5322o);
                    j1Var.handleMessage(103, new l0(this));
                    k kVar = this.f5111n;
                    kVar.getClass();
                    d7.r mediaClock = j1Var.getMediaClock();
                    if (mediaClock != null && mediaClock != (rVar = kVar.f5081d)) {
                        if (rVar != null) {
                            throw new m(2, new IllegalStateException("Multiple renderer media clocks enabled."), 1000);
                        }
                        kVar.f5081d = mediaClock;
                        kVar.f5080c = j1Var;
                        mediaClock.setPlaybackParameters(kVar.f5078a.f21477e);
                    }
                    if (z12) {
                        j1Var.start();
                    }
                }
            } else {
                i10 = i12;
            }
            i12 = i10 + 1;
        }
        v0Var.f5315g = true;
    }

    /* JADX WARN: Code duplicated, block: B:42:0x00b1  */
    /* JADX WARN: Type inference failed for: r2v26, types: [g6.o, java.lang.Object] */
    public final void f0() throws m {
        f1 playbackParameters;
        char c10;
        char c11;
        long jMax;
        v0 v0Var = this.f5115r.f5348h;
        if (v0Var == null) {
            return;
        }
        long jK = v0Var.f5312d ? v0Var.f5309a.k() : -9223372036854775807L;
        if (jK != -9223372036854775807L) {
            E(jK);
            if (jK != this.f5119w.f4984s) {
                e1 e1Var = this.f5119w;
                this.f5119w = p(e1Var.f4968b, jK, e1Var.f4969c, jK, true, 5);
            }
        } else {
            k kVar = this.f5111n;
            boolean z10 = v0Var != this.f5115r.f5349i;
            d7.c0 c0Var = kVar.f5078a;
            j1 j1Var = kVar.f5080c;
            if (j1Var == null || j1Var.isEnded() || (!kVar.f5080c.isReady() && (z10 || kVar.f5080c.hasReadStreamToEnd()))) {
                kVar.f5082e = true;
                if (kVar.f5083f && !c0Var.f21474b) {
                    c0Var.f21476d = c0Var.f21473a.c();
                    c0Var.f21474b = true;
                }
            } else {
                d7.r rVar = kVar.f5081d;
                rVar.getClass();
                long positionUs = rVar.getPositionUs();
                if (!kVar.f5082e) {
                    c0Var.a(positionUs);
                    playbackParameters = rVar.getPlaybackParameters();
                    if (!playbackParameters.equals(c0Var.f21477e)) {
                        c0Var.setPlaybackParameters(playbackParameters);
                        kVar.f5079b.f5105g.d(16, playbackParameters).b();
                    }
                } else if (positionUs >= c0Var.getPositionUs()) {
                    kVar.f5082e = false;
                    if (kVar.f5083f && !c0Var.f21474b) {
                        c0Var.f21476d = c0Var.f21473a.c();
                        c0Var.f21474b = true;
                    }
                    c0Var.a(positionUs);
                    playbackParameters = rVar.getPlaybackParameters();
                    if (!playbackParameters.equals(c0Var.f21477e)) {
                        c0Var.setPlaybackParameters(playbackParameters);
                        kVar.f5079b.f5105g.d(16, playbackParameters).b();
                    }
                } else if (c0Var.f21474b) {
                    c0Var.a(c0Var.getPositionUs());
                    c0Var.f21474b = false;
                }
            }
            long positionUs2 = kVar.getPositionUs();
            this.K = positionUs2;
            long j = positionUs2 - v0Var.f5322o;
            long j10 = this.f5119w.f4984s;
            if (!this.f5112o.isEmpty() && !this.f5119w.f4968b.a()) {
                if (this.M) {
                    j10--;
                    this.M = false;
                }
                e1 e1Var2 = this.f5119w;
                int iB = e1Var2.f4967a.b(e1Var2.f4968b.f23253a);
                int iMin = Math.min(this.L, this.f5112o.size());
                c cVar = iMin > 0 ? this.f5112o.get(iMin - 1) : null;
                while (cVar != null && (iB < 0 || (iB == 0 && 0 > j10))) {
                    int i10 = iMin - 1;
                    cVar = i10 > 0 ? this.f5112o.get(iMin - 2) : null;
                    iMin = i10;
                }
                if (iMin < this.f5112o.size()) {
                    this.f5112o.get(iMin);
                }
                this.L = iMin;
            }
            this.f5119w.f4984s = j;
        }
        this.f5119w.f4982q = this.f5115r.j.d();
        e1 e1Var3 = this.f5119w;
        long j11 = e1Var3.f4982q;
        v0 v0Var2 = this.f5115r.j;
        e1Var3.f4983r = v0Var2 == null ? 0L : Math.max(0L, j11 - (this.K - v0Var2.f5322o));
        e1 e1Var4 = this.f5119w;
        if (e1Var4.f4977l && e1Var4.f4971e == 3 && Z(e1Var4.f4967a, e1Var4.f4968b)) {
            e1 e1Var5 = this.f5119w;
            float f10 = 1.0f;
            if (e1Var5.f4979n.f4993a == 1.0f) {
                s0 s0Var = this.f5117t;
                long jG = g(e1Var5.f4967a, e1Var5.f4968b.f23253a, e1Var5.f4984s);
                long j12 = this.f5119w.f4982q;
                v0 v0Var3 = this.f5115r.j;
                if (v0Var3 == null) {
                    jMax = 0;
                    c10 = 1;
                    c11 = 0;
                } else {
                    c10 = 1;
                    c11 = 0;
                    jMax = Math.max(0L, j12 - (this.K - v0Var3.f5322o));
                }
                i iVar = (i) s0Var;
                if (iVar.f5026c != -9223372036854775807) {
                    long j13 = jG - jMax;
                    long j14 = iVar.f5035m;
                    if (j14 == -9223372036854775807) {
                        iVar.f5035m = j13;
                        iVar.f5036n = 0L;
                    } else {
                        long jMax2 = Math.max(j13, (long) ((j13 * 9.999871E-4f) + (j14 * 0.999f)));
                        iVar.f5035m = jMax2;
                        iVar.f5036n = (long) ((9.999871E-4f * Math.abs(j13 - jMax2)) + (0.999f * iVar.f5036n));
                    }
                    if (iVar.f5034l == -9223372036854775807 || SystemClock.elapsedRealtime() - iVar.f5034l >= 1000) {
                        iVar.f5034l = SystemClock.elapsedRealtime();
                        long j15 = (iVar.f5036n * 3) + iVar.f5035m;
                        if (iVar.f5031h > j15) {
                            float fB = c5.f.b(1000L);
                            long j16 = ((long) ((iVar.f5033k - 1.0f) * fB)) + ((long) ((iVar.f5032i - 1.0f) * fB));
                            long j17 = iVar.f5028e;
                            long j18 = iVar.f5031h - j16;
                            long[] jArr = new long[3];
                            jArr[c11] = j15;
                            jArr[c10] = j17;
                            jArr[2] = j18;
                            long j19 = jArr[c11];
                            for (int i11 = 1; i11 < 3; i11++) {
                                long j20 = jArr[i11];
                                if (j20 > j19) {
                                    j19 = j20;
                                }
                            }
                            iVar.f5031h = j19;
                        } else {
                            long jL = d7.j0.l(jG - ((long) (Math.max(0.0f, iVar.f5033k - 1.0f) / 1.0E-7f)), iVar.f5031h, j15);
                            iVar.f5031h = jL;
                            long j21 = iVar.f5030g;
                            if (j21 != -9223372036854775807 && jL > j21) {
                                iVar.f5031h = j21;
                            }
                        }
                        long j22 = jG - iVar.f5031h;
                        if (Math.abs(j22) < iVar.f5024a) {
                            iVar.f5033k = 1.0f;
                        } else {
                            iVar.f5033k = d7.j0.j((1.0E-7f * j22) + 1.0f, iVar.j, iVar.f5032i);
                        }
                        f10 = iVar.f5033k;
                    } else {
                        f10 = iVar.f5033k;
                    }
                }
                if (this.f5111n.getPlaybackParameters().f4993a != f10) {
                    this.f5111n.setPlaybackParameters(new f1(f10, this.f5119w.f4979n.f4994b));
                    o(this.f5119w.f4979n, this.f5111n.getPlaybackParameters().f4993a, false, false);
                }
            }
        }
    }

    public final long g(q1 q1Var, Object obj, long j) {
        q1.b bVar = this.f5108k;
        int i10 = q1Var.g(obj, bVar).f5216c;
        q1.c cVar = this.j;
        q1Var.n(i10, cVar);
        if (cVar.f5228f != -9223372036854775807L && cVar.a() && cVar.f5231i) {
            return c5.f.b(d7.j0.u(cVar.f5229g) - cVar.f5228f) - (j + bVar.f5218e);
        }
        return -9223372036854775807L;
    }

    public final synchronized void g0(j0 j0Var, long j) {
        long jC = this.f5113p.c() + j;
        boolean z10 = false;
        while (!Boolean.valueOf(((m0) j0Var.f5077a).f5121y).booleanValue() && j > 0) {
            try {
                this.f5113p.getClass();
                wait(j);
            } catch (InterruptedException unused) {
                z10 = true;
            }
            j = jC - this.f5113p.c();
        }
        if (z10) {
            Thread.currentThread().interrupt();
        }
    }

    public final long h() {
        v0 v0Var = this.f5115r.f5349i;
        if (v0Var == null) {
            return 0L;
        }
        long jMax = v0Var.f5322o;
        if (!v0Var.f5312d) {
            return jMax;
        }
        int i10 = 0;
        while (true) {
            j1[] j1VarArr = this.f5099a;
            if (i10 >= j1VarArr.length) {
                return jMax;
            }
            if (r(j1VarArr[i10]) && j1VarArr[i10].getStream() == v0Var.f5311c[i10]) {
                long readingPositionUs = j1VarArr[i10].getReadingPositionUs();
                if (readingPositionUs == Long.MIN_VALUE) {
                    return Long.MIN_VALUE;
                }
                jMax = Math.max(readingPositionUs, jMax);
            }
            i10++;
        }
    }

    @Override // android.os.Handler.Callback
    public final boolean handleMessage(Message message) throws Throwable {
        v0 v0Var;
        int i10 = 1000;
        try {
            switch (message.what) {
                case 0:
                    x();
                    break;
                case 1:
                    S(message.arg2, 1, message.arg1 != 0, true);
                    break;
                case 2:
                    d();
                    break;
                case 3:
                    J((f) message.obj);
                    break;
                case 4:
                    T((f1) message.obj);
                    break;
                case 5:
                    this.f5118v = (m1) message.obj;
                    break;
                case 6:
                    b0(false, true);
                    break;
                case 7:
                    z();
                    return true;
                case 8:
                    n((g6.o) message.obj);
                    break;
                case 9:
                    j((g6.o) message.obj);
                    break;
                case 10:
                    B();
                    break;
                case 11:
                    U(message.arg1);
                    break;
                case 12:
                    V(message.arg1 != 0);
                    break;
                case 13:
                    O(message.arg1 != 0, (AtomicBoolean) message.obj);
                    break;
                case 14:
                    h1 h1Var = (h1) message.obj;
                    h1Var.getClass();
                    L(h1Var);
                    break;
                case 15:
                    M((h1) message.obj);
                    break;
                case 16:
                    f1 f1Var = (f1) message.obj;
                    o(f1Var, f1Var.f4993a, true, false);
                    break;
                case 17:
                    P((a) message.obj);
                    break;
                case 18:
                    b((a) message.obj, message.arg1);
                    break;
                case 19:
                    w((b) message.obj);
                    break;
                case 20:
                    A(message.arg1, message.arg2, (g6.c0) message.obj);
                    break;
                case 21:
                    W((g6.c0) message.obj);
                    break;
                case 22:
                    v();
                    break;
                case 23:
                    R(message.arg1 != 0);
                    break;
                case 24:
                    Q(message.arg1 == 1);
                    break;
                case 25:
                    I(true);
                    break;
                default:
                    return false;
            }
        } catch (c1 e10) {
            boolean z10 = e10.f4950a;
            int i11 = e10.f4951b;
            if (i11 == 1) {
                i10 = z10 ? br.f12681c : br.f12683e;
            } else if (i11 == 4) {
                i10 = z10 ? br.f12682d : br.f12684f;
            }
            k(i10, e10);
        } catch (m e11) {
            e = e11;
            if (e.f5092c == 1 && (v0Var = this.f5115r.f5349i) != null) {
                e = e.a(v0Var.f5314f.f5324a);
            }
            if (e.f5098i && this.N == null) {
                d7.p.e(e, "ExoPlayerImplInternal", "Recoverable renderer error");
                this.N = e;
                d7.k kVar = this.f5105g;
                kVar.g(kVar.d(25, e));
            } else {
                m mVar = this.N;
                if (mVar != null) {
                    mVar.addSuppressed(e);
                    e = this.N;
                }
                d7.p.c("ExoPlayerImplInternal", "Playback error", e);
                b0(true, false);
                this.f5119w = this.f5119w.e(e);
            }
        } catch (c7.j e12) {
            k(e12.f5408a, e12);
        } catch (com.google.android.exoplayer2.drm.c.a e13) {
            k(e13.f9527a, e13);
        } catch (g6.b e14) {
            k(1002, e14);
        } catch (IOException e15) {
            k(2000, e15);
        } catch (RuntimeException e16) {
            m mVar2 = new m(2, e16, ((e16 instanceof IllegalStateException) || (e16 instanceof IllegalArgumentException)) ? 1004 : 1000);
            d7.p.c("ExoPlayerImplInternal", "Playback error", mVar2);
            b0(true, false);
            this.f5119w = this.f5119w.e(mVar2);
        }
        u();
        return true;
    }

    public final Pair<g6.q.a, Long> i(q1 q1Var) {
        long j = 0;
        if (q1Var.p()) {
            return Pair.create(e1.f4966t, 0L);
        }
        int iA = q1Var.a(this.E);
        Pair<Object, Long> pairI = q1Var.i(this.j, this.f5108k, iA, -9223372036854775807L);
        g6.q.a aVarL = this.f5115r.l(q1Var, pairI.first, 0L);
        long jLongValue = ((Long) pairI.second).longValue();
        if (aVarL.a()) {
            Object obj = aVarL.f23253a;
            q1.b bVar = this.f5108k;
            q1Var.g(obj, bVar);
            if (aVarL.f23255c == bVar.c(aVarL.f23254b)) {
                bVar.f5220g.getClass();
            }
        } else {
            j = jLongValue;
        }
        return Pair.create(aVarL, Long.valueOf(j));
    }

    /* JADX WARN: Type inference failed for: r6v5, types: [g6.b0, java.lang.Object] */
    public final void j(g6.o oVar) {
        v0 v0Var = this.f5115r.j;
        if (v0Var == null || v0Var.f5309a != oVar) {
            return;
        }
        long j = this.K;
        if (v0Var != null) {
            d7.a.d(v0Var.f5319l == null);
            if (v0Var.f5312d) {
                v0Var.f5309a.t(j - v0Var.f5322o);
            }
        }
        t();
    }

    public final void k(int i10, IOException iOException) {
        m mVar = new m(0, iOException, i10);
        v0 v0Var = this.f5115r.f5348h;
        if (v0Var != null) {
            mVar = mVar.a(v0Var.f5314f.f5324a);
        }
        d7.p.c("ExoPlayerImplInternal", "Playback error", mVar);
        b0(false, false);
        this.f5119w = this.f5119w.e(mVar);
    }

    public final void l(boolean z10) {
        v0 v0Var = this.f5115r.j;
        g6.q.a aVar = v0Var == null ? this.f5119w.f4968b : v0Var.f5314f.f5324a;
        boolean zEquals = this.f5119w.f4976k.equals(aVar);
        if (!zEquals) {
            this.f5119w = this.f5119w.a(aVar);
        }
        e1 e1Var = this.f5119w;
        e1Var.f4982q = v0Var == null ? e1Var.f4984s : v0Var.d();
        e1 e1Var2 = this.f5119w;
        long j = e1Var2.f4982q;
        v0 v0Var2 = this.f5115r.j;
        e1Var2.f4983r = v0Var2 != null ? Math.max(0L, j - (this.K - v0Var2.f5322o)) : 0L;
        if ((!zEquals || z10) && v0Var != null && v0Var.f5312d) {
            this.f5103e.b(this.f5099a, v0Var.f5321n.f4563c);
        }
    }

    /* JADX WARN: Code duplicated, block: B:169:0x02e7  */
    /* JADX WARN: Code duplicated, block: B:170:0x02ec  */
    /* JADX WARN: Code duplicated, block: B:177:0x0300  */
    /* JADX WARN: Code duplicated, block: B:179:0x030a A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:185:0x031e  */
    /* JADX WARN: Code duplicated, block: B:189:0x0330  */
    /* JADX WARN: Code duplicated, block: B:193:0x0350  */
    /* JADX WARN: Code duplicated, block: B:198:0x0361  */
    /* JADX WARN: Code duplicated, block: B:200:0x0366  */
    /* JADX WARN: Code duplicated, block: B:203:0x0370  */
    /* JADX WARN: Code duplicated, block: B:205:0x0378  */
    /* JADX WARN: Code duplicated, block: B:207:0x0382 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:213:0x0396  */
    /* JADX WARN: Code duplicated, block: B:217:0x03a7  */
    /* JADX WARN: Code duplicated, block: B:221:0x03c7  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v34, types: [c5.e1] */
    /* JADX WARN: Type inference failed for: r13v18 */
    /* JADX WARN: Type inference failed for: r13v19 */
    /* JADX WARN: Type inference failed for: r13v21 */
    /* JADX WARN: Type inference failed for: r22v10 */
    /* JADX WARN: Type inference failed for: r22v11 */
    /* JADX WARN: Type inference failed for: r22v12 */
    /* JADX WARN: Type inference failed for: r22v13 */
    /* JADX WARN: Type inference failed for: r22v14 */
    /* JADX WARN: Type inference failed for: r22v15 */
    /* JADX WARN: Type inference failed for: r22v16 */
    /* JADX WARN: Type inference failed for: r22v17 */
    /* JADX WARN: Type inference failed for: r22v18 */
    /* JADX WARN: Type inference failed for: r22v19 */
    /* JADX WARN: Type inference failed for: r22v20 */
    /* JADX WARN: Type inference failed for: r22v21, types: [long] */
    /* JADX WARN: Type inference failed for: r22v22 */
    /* JADX WARN: Type inference failed for: r22v23 */
    /* JADX WARN: Type inference failed for: r22v24 */
    /* JADX WARN: Type inference failed for: r22v26 */
    /* JADX WARN: Type inference failed for: r22v27 */
    /* JADX WARN: Type inference failed for: r22v28 */
    /* JADX WARN: Type inference failed for: r22v29 */
    /* JADX WARN: Type inference failed for: r22v30 */
    /* JADX WARN: Type inference failed for: r22v31 */
    /* JADX WARN: Type inference failed for: r22v32 */
    /* JADX WARN: Type inference failed for: r22v33 */
    /* JADX WARN: Type inference failed for: r22v34 */
    /* JADX WARN: Type inference failed for: r22v8 */
    /* JADX WARN: Type inference failed for: r22v9 */
    /* JADX WARN: Type inference failed for: r2v23, types: [c5.q1] */
    /* JADX WARN: Type inference failed for: r2v28, types: [c5.e1] */
    /* JADX WARN: Type inference failed for: r2v45, types: [c5.y0] */
    /* JADX WARN: Type inference failed for: r33v0, types: [c5.m0] */
    /* JADX WARN: Type inference failed for: r3v50, types: [long] */
    /* JADX WARN: Type inference failed for: r3v58, types: [long] */
    /* JADX WARN: Type inference failed for: r6v20 */
    /* JADX WARN: Type inference failed for: r6v21, types: [long] */
    /* JADX WARN: Type inference failed for: r6v22 */
    /* JADX WARN: Type inference failed for: r6v25 */
    /* JADX WARN: Type inference failed for: r6v26, types: [long] */
    /* JADX WARN: Type inference failed for: r6v27 */
    /* JADX WARN: Type inference failed for: r7v13 */
    /* JADX WARN: Type inference failed for: r7v24 */
    /* JADX WARN: Type inference failed for: r7v25 */
    /* JADX WARN: Type inference failed for: r7v26 */
    /* JADX WARN: Type inference failed for: r7v27 */
    /* JADX WARN: Type inference failed for: r7v28 */
    /* JADX WARN: Type inference failed for: r7v30 */
    /* JADX WARN: Type inference failed for: r7v32 */
    /* JADX WARN: Type inference failed for: r7v33, types: [c5.q1] */
    /* JADX WARN: Type inference failed for: r7v34 */
    /* JADX WARN: Type inference failed for: r7v35 */
    /* JADX WARN: Type inference failed for: r7v36 */
    /* JADX WARN: Type inference failed for: r7v37 */
    /* JADX WARN: Type inference failed for: r7v38 */
    /* JADX WARN: Type inference failed for: r7v39 */
    /* JADX WARN: Type inference failed for: r7v40 */
    /* JADX WARN: Type inference failed for: r7v45 */
    /* JADX WARN: Type inference failed for: r7v46 */
    /* JADX WARN: Type inference failed for: r7v47 */
    /* JADX WARN: Type inference failed for: r7v48 */
    /* JADX WARN: Type inference failed for: r7v49 */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    /*  JADX ERROR: JadxRuntimeException in pass: SimplifyVisitor
        jadx.core.utils.exceptions.JadxRuntimeException: Can't remove SSA var: r7v14 int, still in use, count: 1, list:
          (r7v14 int) from MOVE (r7v47 ??) = (r7v14 int) A[SYNTHETIC]
        	at jadx.core.utils.InsnRemover.removeSsaVar(InsnRemover.java:164)
        	at jadx.core.utils.InsnRemover.unbindResult(InsnRemover.java:129)
        	at jadx.core.utils.InsnRemover.unbindInsn(InsnRemover.java:93)
        	at jadx.core.dex.visitors.SimplifyVisitor.simplifyIf(SimplifyVisitor.java:298)
        	at jadx.core.dex.visitors.SimplifyVisitor.simplifyInsn(SimplifyVisitor.java:138)
        	at jadx.core.dex.visitors.SimplifyVisitor.simplifyBlock(SimplifyVisitor.java:86)
        	at jadx.core.dex.visitors.SimplifyVisitor.visit(SimplifyVisitor.java:71)
        */
    public final void m(c5.q1 r34, boolean r35) throws java.lang.Throwable {
        /*
            Method dump skipped, instruction units count: 974
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: c5.m0.m(c5.q1, boolean):void");
    }

    /* JADX WARN: Type inference failed for: r3v1, types: [g6.o, java.lang.Object] */
    public final void n(g6.o oVar) throws m {
        y0 y0Var = this.f5115r;
        v0 v0Var = y0Var.j;
        if (v0Var == null || v0Var.f5309a != oVar) {
            return;
        }
        float f10 = this.f5111n.getPlaybackParameters().f4993a;
        q1 q1Var = this.f5119w.f4967a;
        v0Var.f5312d = true;
        v0Var.f5320m = v0Var.f5309a.q();
        b7.i iVarG = v0Var.g(f10, q1Var);
        w0 w0Var = v0Var.f5314f;
        long jMax = w0Var.f5325b;
        long j = w0Var.f5328e;
        if (j != -9223372036854775807L && jMax >= j) {
            jMax = Math.max(0L, j - 1);
        }
        long jA = v0Var.a(iVarG, jMax, false, new boolean[v0Var.f5317i.length]);
        long j10 = v0Var.f5322o;
        w0 w0Var2 = v0Var.f5314f;
        v0Var.f5322o = (w0Var2.f5325b - jA) + j10;
        v0Var.f5314f = w0Var2.b(jA);
        b7.i iVar = v0Var.f5321n;
        j jVar = this.f5103e;
        com.google.android.exoplayer2.trackselection.b[] bVarArr = iVar.f4563c;
        j1[] j1VarArr = this.f5099a;
        jVar.b(j1VarArr, bVarArr);
        if (v0Var == y0Var.f5348h) {
            E(v0Var.f5314f.f5325b);
            f(new boolean[j1VarArr.length]);
            e1 e1Var = this.f5119w;
            g6.q.a aVar = e1Var.f4968b;
            long j11 = v0Var.f5314f.f5325b;
            this.f5119w = p(aVar, j11, e1Var.f4969c, j11, false, 5);
        }
        t();
    }

    public final void o(f1 f1Var, float f10, boolean z10, boolean z11) throws m {
        int i10;
        if (z10) {
            if (z11) {
                this.f5120x.a(1);
            }
            this.f5119w = this.f5119w.f(f1Var);
        }
        float f11 = f1Var.f4993a;
        v0 v0Var = this.f5115r.f5348h;
        while (true) {
            i10 = 0;
            if (v0Var == null) {
                break;
            }
            com.google.android.exoplayer2.trackselection.b[] bVarArr = v0Var.f5321n.f4563c;
            int length = bVarArr.length;
            while (i10 < length) {
                com.google.android.exoplayer2.trackselection.b bVar = bVarArr[i10];
                if (bVar != null) {
                    bVar.f(f11);
                }
                i10++;
            }
            v0Var = v0Var.f5319l;
        }
        j1[] j1VarArr = this.f5099a;
        int length2 = j1VarArr.length;
        while (i10 < length2) {
            j1 j1Var = j1VarArr[i10];
            if (j1Var != null) {
                j1Var.setPlaybackSpeed(f10, f1Var.f4993a);
            }
            i10++;
        }
    }

    public final e1 p(g6.q.a aVar, long j, long j10, long j11, boolean z10, int i10) {
        q9.l0 l0VarC;
        this.M = (!this.M && j == this.f5119w.f4984s && aVar.equals(this.f5119w.f4968b)) ? false : true;
        D();
        e1 e1Var = this.f5119w;
        TrackGroupArray trackGroupArray = e1Var.f4974h;
        b7.i iVar = e1Var.f4975i;
        List<Metadata> list = e1Var.j;
        if (this.f5116s.j) {
            v0 v0Var = this.f5115r.f5348h;
            trackGroupArray = v0Var == null ? TrackGroupArray.f9691d : v0Var.f5320m;
            iVar = v0Var == null ? this.f5102d : v0Var.f5321n;
            com.google.android.exoplayer2.trackselection.b[] bVarArr = iVar.f4563c;
            q9.r.a aVar2 = new q9.r.a();
            boolean z11 = false;
            for (com.google.android.exoplayer2.trackselection.b bVar : bVarArr) {
                if (bVar != null) {
                    Metadata metadata = bVar.b(0).j;
                    if (metadata == null) {
                        aVar2.b(new Metadata(new Metadata.Entry[0]));
                    } else {
                        aVar2.b(metadata);
                        z11 = true;
                    }
                }
            }
            if (z11) {
                l0VarC = aVar2.c();
            } else {
                q9.r.b bVar2 = q9.r.f31581b;
                l0VarC = q9.l0.f31543e;
            }
            list = l0VarC;
            if (v0Var != null) {
                w0 w0Var = v0Var.f5314f;
                if (w0Var.f5326c != j10) {
                    v0Var.f5314f = w0Var.a(j10);
                }
            }
        } else if (!aVar.equals(e1Var.f4968b)) {
            trackGroupArray = TrackGroupArray.f9691d;
            iVar = this.f5102d;
            q9.r.b bVar3 = q9.r.f31581b;
            list = q9.l0.f31543e;
        }
        TrackGroupArray trackGroupArray2 = trackGroupArray;
        b7.i iVar2 = iVar;
        List<Metadata> list2 = list;
        if (z10) {
            d dVar = this.f5120x;
            if (!dVar.f5130d || dVar.f5131e == 5) {
                dVar.f5127a = true;
                dVar.f5130d = true;
                dVar.f5131e = i10;
            } else {
                d7.a.b(i10 == 5);
            }
        }
        e1 e1Var2 = this.f5119w;
        long j12 = e1Var2.f4982q;
        v0 v0Var2 = this.f5115r.j;
        return e1Var2.b(aVar, j, j10, j11, v0Var2 == null ? 0L : Math.max(0L, j12 - (this.K - v0Var2.f5322o)), trackGroupArray2, iVar2, list2);
    }

    /* JADX WARN: Type inference failed for: r0v3, types: [g6.b0, java.lang.Object] */
    public final boolean q() {
        v0 v0Var = this.f5115r.j;
        if (v0Var == null) {
            return false;
        }
        return (!v0Var.f5312d ? 0L : v0Var.f5309a.i()) != Long.MIN_VALUE;
    }

    public final boolean s() {
        v0 v0Var = this.f5115r.f5348h;
        long j = v0Var.f5314f.f5328e;
        if (v0Var.f5312d) {
            return j == -9223372036854775807L || this.f5119w.f4984s < j || !Y();
        }
        return false;
    }

    /* JADX WARN: Type inference failed for: r0v3, types: [g6.b0, java.lang.Object] */
    /* JADX WARN: Type inference failed for: r1v2, types: [g6.b0, java.lang.Object] */
    public final void t() {
        int i10;
        boolean z10;
        y0 y0Var = this.f5115r;
        if (q()) {
            v0 v0Var = y0Var.j;
            long jI = !v0Var.f5312d ? 0L : v0Var.f5309a.i();
            v0 v0Var2 = y0Var.j;
            long jMax = v0Var2 != null ? Math.max(0L, jI - (this.K - v0Var2.f5322o)) : 0L;
            j jVar = this.f5103e;
            float f10 = this.f5111n.getPlaybackParameters().f4993a;
            long j = jVar.f5070c;
            c7.m mVar = jVar.f5068a;
            synchronized (mVar) {
                i10 = mVar.f5435f * mVar.f5431b;
            }
            boolean z11 = i10 >= jVar.f5075h;
            long jMin = jVar.f5069b;
            if (f10 > 1.0f) {
                jMin = Math.min(d7.j0.t(jMin, f10), j);
            }
            if (jMax < Math.max(jMin, 500000L)) {
                jVar.f5076i = !z11;
                if (z11 && jMax < 500000) {
                    d7.p.f("DefaultLoadControl", "Target buffer size reached with less than 500ms of buffered media data.");
                }
            } else if (jMax >= j || z11) {
                jVar.f5076i = false;
            }
            z10 = jVar.f5076i;
        } else {
            z10 = false;
        }
        this.C = z10;
        if (z10) {
            v0 v0Var3 = y0Var.j;
            long j10 = this.K;
            d7.a.d(v0Var3.f5319l == null);
            v0Var3.f5309a.o(j10 - v0Var3.f5322o);
        }
        d0();
    }

    public final void u() {
        d dVar = this.f5120x;
        e1 e1Var = this.f5119w;
        boolean z10 = dVar.f5127a | (dVar.f5128b != e1Var);
        dVar.f5127a = z10;
        dVar.f5128b = e1Var;
        if (z10) {
            i0 i0Var = (i0) this.f5114q.f5308a;
            i0Var.f5041f.i(new z(0, i0Var, dVar));
            this.f5120x = new d(this.f5119w);
        }
    }

    public final void v() throws Throwable {
        m(this.f5116s.b(), true);
    }

    public final void w(b bVar) throws Throwable {
        this.f5120x.a(1);
        bVar.getClass();
        b1 b1Var = this.f5116s;
        d7.a.b(b1Var.f4924a.size() >= 0);
        b1Var.f4932i = null;
        m(b1Var.b(), false);
    }

    public final void x() {
        this.f5120x.a(1);
        C(false, false, false, true);
        this.f5103e.c(false);
        X(this.f5119w.f4967a.p() ? 4 : 2);
        c7.o oVarA = this.f5104f.a();
        b1 b1Var = this.f5116s;
        ArrayList arrayList = b1Var.f4924a;
        d7.a.d(!b1Var.j);
        b1Var.f4933k = oVarA;
        for (int i10 = 0; i10 < arrayList.size(); i10++) {
            b1.c cVar = (b1.c) arrayList.get(i10);
            b1Var.e(cVar);
            b1Var.f4931h.add(cVar);
        }
        b1Var.j = true;
        this.f5105g.k(2);
    }

    public final synchronized boolean y() {
        if (!this.f5121y && this.f5106h.isAlive()) {
            this.f5105g.k(7);
            g0(new j0(this), this.u);
            return this.f5121y;
        }
        return true;
    }

    public final void z() {
        C(true, false, true, false);
        this.f5103e.c(true);
        X(1);
        this.f5106h.quit();
        synchronized (this) {
            this.f5121y = true;
            notifyAll();
        }
    }
}
