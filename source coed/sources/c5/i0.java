package c5;

import ah.o2;
import android.annotation.SuppressLint;
import android.os.Handler;
import android.os.Looper;
import android.util.Pair;
import android.util.SparseBooleanArray;
import com.google.android.exoplayer2.metadata.Metadata;
import com.google.android.exoplayer2.source.TrackGroupArray;
import com.google.android.exoplayer2.trackselection.DefaultTrackSelector;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.concurrent.CopyOnWriteArraySet;

/* JADX INFO: loaded from: classes.dex */
public final class i0 extends e implements n {
    public m1 A;
    public g6.c0 B;
    public g1.a C;
    public u0 D;
    public e1 E;
    public int F;
    public long G;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final b7.i f5037b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final g1.a f5038c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final j1[] f5039d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final b7.h f5040e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final d7.k f5041f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final v f5042g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final m0 f5043h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final d7.o<g1.b> f5044i;
    public final CopyOnWriteArraySet<n.a> j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final q1.b f5045k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final ArrayList f5046l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final boolean f5047m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final g6.v f5048n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final d5.a f5049o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final Looper f5050p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final c7.d f5051q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final long f5052r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final long f5053s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final d7.b f5054t;
    public int u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public boolean f5055v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public int f5056w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public int f5057x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public boolean f5058y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public int f5059z;

    public static final class a implements z0 {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Object f5060a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public q1 f5061b;

        public a(Object obj, q1 q1Var) {
            this.f5060a = obj;
            this.f5061b = q1Var;
        }

        @Override // c5.z0
        public final Object a() {
            return this.f5060a;
        }

        @Override // c5.z0
        public final q1 b() {
            return this.f5061b;
        }
    }

    @SuppressLint({"HandlerLeak"})
    public i0(j1[] j1VarArr, DefaultTrackSelector defaultTrackSelector, g6.g gVar, j jVar, c7.o oVar, d5.a aVar, boolean z10, m1 m1Var, long j, long j10, i iVar, long j11, d7.d0 d0Var, Looper looper, n1 n1Var, g1.a aVar2) {
        d7.p.d("ExoPlayerImpl", "Init " + Integer.toHexString(System.identityHashCode(this)) + " [ExoPlayerLib/2.15.1] [" + d7.j0.f21517e + "]");
        int i10 = 0;
        d7.a.d(j1VarArr.length > 0);
        this.f5039d = j1VarArr;
        defaultTrackSelector.getClass();
        this.f5040e = defaultTrackSelector;
        this.f5048n = gVar;
        this.f5051q = oVar;
        this.f5049o = aVar;
        this.f5047m = z10;
        this.A = m1Var;
        this.f5052r = j;
        this.f5053s = j10;
        this.f5050p = looper;
        this.f5054t = d0Var;
        this.u = 0;
        this.f5044i = new d7.o<>(looper, d0Var, new u(n1Var));
        this.j = new CopyOnWriteArraySet<>();
        this.f5046l = new ArrayList();
        this.B = new g6.c0.a();
        b7.i iVar2 = new b7.i(new l1[j1VarArr.length], new com.google.android.exoplayer2.trackselection.b[j1VarArr.length], null);
        this.f5037b = iVar2;
        this.f5045k = new q1.b();
        SparseBooleanArray sparseBooleanArray = new SparseBooleanArray();
        int[] iArr = {1, 2, 12, 13, 14, 15, 16, 17, 18, 19};
        for (int i11 = 10; i10 < i11; i11 = 10) {
            int i12 = iArr[i10];
            d7.a.d(!false);
            sparseBooleanArray.append(i12, true);
            i10++;
        }
        d7.i iVar3 = aVar2.f4999a;
        for (int i13 = 0; i13 < iVar3.f21505a.size(); i13++) {
            int iA = iVar3.a(i13);
            d7.a.d(!false);
            sparseBooleanArray.append(iA, true);
        }
        d7.a.d(!false);
        d7.i iVar4 = new d7.i(sparseBooleanArray);
        this.f5038c = new g1.a(iVar4);
        SparseBooleanArray sparseBooleanArray2 = new SparseBooleanArray();
        for (int i14 = 0; i14 < iVar4.f21505a.size(); i14++) {
            int iA2 = iVar4.a(i14);
            d7.a.d(!false);
            sparseBooleanArray2.append(iA2, true);
        }
        d7.a.d(!false);
        sparseBooleanArray2.append(3, true);
        d7.a.d(!false);
        sparseBooleanArray2.append(9, true);
        d7.a.d(!false);
        this.C = new g1.a(new d7.i(sparseBooleanArray2));
        this.D = u0.f5273s;
        this.F = -1;
        this.f5041f = d0Var.b(looper, null);
        v vVar = new v(this);
        this.f5042g = vVar;
        this.E = e1.i(iVar2);
        if (aVar != null) {
            d7.a.d(aVar.f21432f == null || aVar.f21429c.f21436b.isEmpty());
            aVar.f21432f = n1Var;
            aVar.f21433g = new d7.e0(new Handler(looper, null));
            d7.o<d5.b> oVar2 = aVar.f21431e;
            aVar.f21431e = new d7.o<>(oVar2.f21536d, looper, oVar2.f21533a, new y(aVar, n1Var));
            T(aVar);
            Handler handler = new Handler(looper);
            oVar.getClass();
            c7.d.a.C0053a c0053a = oVar.f5447b;
            c0053a.getClass();
            CopyOnWriteArrayList<c7.d.a.C0053a.C0054a> copyOnWriteArrayList = c0053a.f5382a;
            for (c7.d.a.C0053a.C0054a c0054a : copyOnWriteArrayList) {
                if (c0054a.f5384b == aVar) {
                    c0054a.f5385c = true;
                    copyOnWriteArrayList.remove(c0054a);
                }
            }
            copyOnWriteArrayList.add(new c7.d.a.C0053a.C0054a(handler, aVar));
        }
        this.f5043h = new m0(j1VarArr, defaultTrackSelector, iVar2, jVar, oVar, this.u, this.f5055v, aVar, m1Var, iVar, j11, looper, d0Var, vVar);
    }

    public static long Y(e1 e1Var) {
        q1.c cVar = new q1.c();
        q1.b bVar = new q1.b();
        e1Var.f4967a.g(e1Var.f4968b.f23253a, bVar);
        long j = e1Var.f4969c;
        return j == -9223372036854775807L ? e1Var.f4967a.m(bVar.f5216c, cVar, 0L).f5234m : bVar.f5218e + j;
    }

    public static boolean Z(e1 e1Var) {
        return e1Var.f4971e == 3 && e1Var.f4977l && e1Var.f4978m == 0;
    }

    @Override // c5.g1
    public final g1.a A() {
        return this.C;
    }

    @Override // c5.g1
    public final boolean B() {
        return this.E.f4977l;
    }

    @Override // c5.g1
    public final void C(final boolean z10) {
        if (this.f5055v != z10) {
            this.f5055v = z10;
            this.f5043h.f5105g.e(12, z10 ? 1 : 0, 0).b();
            d7.o.a<g1.b> aVar = new d7.o.a() { // from class: c5.a0
                @Override // d7.o.a
                public final void invoke(Object obj) {
                    ((g1.b) obj).p(z10);
                }
            };
            d7.o<g1.b> oVar = this.f5044i;
            oVar.b(10, aVar);
            e0();
            oVar.a();
        }
    }

    @Override // c5.g1
    public final void D(boolean z10) {
        d0(z10, null);
    }

    @Override // c5.g1
    public final void E() {
    }

    @Override // c5.e, c5.g1
    public final int F() {
        if (this.E.f4967a.p()) {
            return 0;
        }
        e1 e1Var = this.E;
        return e1Var.f4967a.b(e1Var.f4968b.f23253a);
    }

    @Override // c5.g1
    public final e7.q G() {
        return e7.q.f22432e;
    }

    @Override // c5.g1
    public final int H() {
        if (a()) {
            return this.E.f4968b.f23255c;
        }
        return -1;
    }

    @Override // c5.g1
    public final long I() {
        return this.f5053s;
    }

    @Override // c5.e, c5.g1
    public final long J() {
        if (!a()) {
            return getCurrentPosition();
        }
        e1 e1Var = this.E;
        q1 q1Var = e1Var.f4967a;
        Object obj = e1Var.f4968b.f23253a;
        q1.b bVar = this.f5045k;
        q1Var.g(obj, bVar);
        e1 e1Var2 = this.E;
        if (e1Var2.f4969c == -9223372036854775807L) {
            return f.c(e1Var2.f4967a.m(h(), this.f4963a, 0L).f5234m);
        }
        return f.c(this.E.f4969c) + f.c(bVar.f5218e);
    }

    @Override // c5.e, c5.g1
    public final long K() {
        if (!a()) {
            return M();
        }
        e1 e1Var = this.E;
        return e1Var.f4976k.equals(e1Var.f4968b) ? f.c(this.E.f4982q) : getDuration();
    }

    @Override // c5.g1
    public final boolean L() {
        return this.f5055v;
    }

    @Override // c5.e, c5.g1
    public final long M() {
        if (this.E.f4967a.p()) {
            return this.G;
        }
        e1 e1Var = this.E;
        long j = 0;
        if (e1Var.f4976k.f23256d != e1Var.f4968b.f23256d) {
            return f.c(e1Var.f4967a.m(h(), this.f4963a, 0L).f5235n);
        }
        long j10 = e1Var.f4982q;
        if (this.E.f4976k.a()) {
            e1 e1Var2 = this.E;
            q1.b bVarG = e1Var2.f4967a.g(e1Var2.f4976k.f23253a, this.f5045k);
            bVarG.f5220g.a(this.E.f4976k.f23254b).getClass();
        } else {
            j = j10;
        }
        e1 e1Var3 = this.E;
        q1 q1Var = e1Var3.f4967a;
        Object obj = e1Var3.f4976k.f23253a;
        q1.b bVar = this.f5045k;
        q1Var.g(obj, bVar);
        return f.c(j + bVar.f5218e);
    }

    @Override // c5.g1
    public final u0 P() {
        return this.D;
    }

    @Override // c5.g1
    public final long Q() {
        return this.f5052r;
    }

    public final void T(g1.b bVar) {
        d7.o<g1.b> oVar = this.f5044i;
        if (oVar.f21539g) {
            return;
        }
        bVar.getClass();
        oVar.f21536d.add(new d7.o.c<>(bVar));
    }

    public final h1 U(h1.b bVar) {
        return new h1(this.f5043h, bVar, this.E.f4967a, h(), this.f5054t, this.f5043h.f5107i);
    }

    public final long V(e1 e1Var) {
        if (e1Var.f4967a.p()) {
            return f.b(this.G);
        }
        if (e1Var.f4968b.a()) {
            return e1Var.f4984s;
        }
        q1 q1Var = e1Var.f4967a;
        g6.q.a aVar = e1Var.f4968b;
        long j = e1Var.f4984s;
        Object obj = aVar.f23253a;
        q1.b bVar = this.f5045k;
        q1Var.g(obj, bVar);
        return j + bVar.f5218e;
    }

    public final int W() {
        if (this.E.f4967a.p()) {
            return this.F;
        }
        e1 e1Var = this.E;
        return e1Var.f4967a.g(e1Var.f4968b.f23253a, this.f5045k).f5216c;
    }

    public final Pair<Object, Long> X(q1 q1Var, int i10, long j) {
        if (q1Var.p()) {
            this.F = i10;
            if (j == -9223372036854775807L) {
                j = 0;
            }
            this.G = j;
            return null;
        }
        if (i10 == -1 || i10 >= q1Var.o()) {
            i10 = q1Var.a(this.f5055v);
            j = f.c(q1Var.m(i10, this.f4963a, 0L).f5234m);
        }
        return q1Var.i(this.f4963a, this.f5045k, i10, f.b(j));
    }

    @Override // c5.g1
    public final boolean a() {
        return this.E.f4968b.a();
    }

    public final e1 a0(e1 e1Var, q1 q1Var, Pair<Object, Long> pair) {
        List<Metadata> list;
        d7.a.b(q1Var.p() || pair != null);
        q1 q1Var2 = e1Var.f4967a;
        e1 e1VarH = e1Var.h(q1Var);
        if (q1Var.p()) {
            g6.q.a aVar = e1.f4966t;
            long jB = f.b(this.G);
            TrackGroupArray trackGroupArray = TrackGroupArray.f9691d;
            b7.i iVar = this.f5037b;
            q9.r.b bVar = q9.r.f31581b;
            e1 e1VarA = e1VarH.b(aVar, jB, jB, jB, 0L, trackGroupArray, iVar, q9.l0.f31543e).a(aVar);
            e1VarA.f4982q = e1VarA.f4984s;
            return e1VarA;
        }
        Object obj = e1VarH.f4968b.f23253a;
        int i10 = d7.j0.f21513a;
        boolean zEquals = obj.equals(pair.first);
        g6.q.a aVar2 = !zEquals ? new g6.q.a(pair.first) : e1VarH.f4968b;
        long jLongValue = ((Long) pair.second).longValue();
        long jB2 = f.b(J());
        if (!q1Var2.p()) {
            jB2 -= q1Var2.g(obj, this.f5045k).f5218e;
        }
        if (!zEquals || jLongValue < jB2) {
            g6.q.a aVar3 = aVar2;
            d7.a.d(!aVar3.a());
            TrackGroupArray trackGroupArray2 = !zEquals ? TrackGroupArray.f9691d : e1VarH.f4974h;
            b7.i iVar2 = !zEquals ? this.f5037b : e1VarH.f4975i;
            if (zEquals) {
                list = e1VarH.j;
            } else {
                q9.r.b bVar2 = q9.r.f31581b;
                list = q9.l0.f31543e;
            }
            e1 e1VarA2 = e1VarH.b(aVar3, jLongValue, jLongValue, jLongValue, 0L, trackGroupArray2, iVar2, list).a(aVar3);
            e1VarA2.f4982q = jLongValue;
            return e1VarA2;
        }
        if (jLongValue != jB2) {
            g6.q.a aVar4 = aVar2;
            d7.a.d(!aVar4.a());
            long jMax = Math.max(0L, e1VarH.f4983r - (jLongValue - jB2));
            long j = e1VarH.f4982q;
            if (e1VarH.f4976k.equals(e1VarH.f4968b)) {
                j = jLongValue + jMax;
            }
            e1 e1VarB = e1VarH.b(aVar4, jLongValue, jLongValue, jLongValue, jMax, e1VarH.f4974h, e1VarH.f4975i, e1VarH.j);
            e1VarB.f4982q = j;
            return e1VarB;
        }
        int iB = q1Var.b(e1VarH.f4976k.f23253a);
        if (iB != -1 && q1Var.f(iB, this.f5045k, false).f5216c == q1Var.g(aVar2.f23253a, this.f5045k).f5216c) {
            return e1VarH;
        }
        q1Var.g(aVar2.f23253a, this.f5045k);
        long jA = aVar2.a() ? this.f5045k.a(aVar2.f23254b, aVar2.f23255c) : this.f5045k.f5217d;
        g6.q.a aVar5 = aVar2;
        e1 e1VarA3 = e1VarH.b(aVar5, e1VarH.f4984s, e1VarH.f4984s, e1VarH.f4970d, jA - e1VarH.f4984s, e1VarH.f4974h, e1VarH.f4975i, e1VarH.j).a(aVar5);
        e1VarA3.f4982q = jA;
        return e1VarA3;
    }

    @Override // c5.g1
    public final long b() {
        return f.c(this.E.f4983r);
    }

    /* JADX WARN: Code duplicated, block: B:33:0x00b3  */
    /* JADX WARN: Code duplicated, block: B:39:0x00ec  */
    public final void b0(List<g6.q> list, int i10, long j, boolean z10) {
        long j10;
        int i11;
        int i12;
        e1 e1VarG;
        boolean z11;
        int iA = i10;
        int iW = W();
        long currentPosition = getCurrentPosition();
        this.f5056w++;
        ArrayList arrayList = this.f5046l;
        if (!arrayList.isEmpty()) {
            int size = arrayList.size();
            for (int i13 = size - 1; i13 >= 0; i13--) {
                arrayList.remove(i13);
            }
            this.B = this.B.a(size);
        }
        ArrayList arrayList2 = new ArrayList();
        for (int i14 = 0; i14 < list.size(); i14++) {
            b1.c cVar = new b1.c(list.get(i14), this.f5047m);
            arrayList2.add(cVar);
            arrayList.add(i14, new a(cVar.f4942b, cVar.f4941a.f23237n));
        }
        this.B = this.B.g(arrayList2.size());
        i1 i1Var = new i1(arrayList, this.B);
        boolean zP = i1Var.p();
        int i15 = i1Var.f5062e;
        if (!zP && iA >= i15) {
            throw new r0();
        }
        if (!z10) {
            if (iA == -1) {
                i11 = iW;
                j10 = currentPosition;
            } else {
                j10 = j;
            }
            e1 e1VarA0 = a0(this.E, i1Var, X(i1Var, i11, j10));
            i12 = e1VarA0.f4971e;
            if (i11 != -1 && i12 != 1) {
                if (!i1Var.p() || i11 >= i15) {
                    i12 = 4;
                } else {
                    i12 = 2;
                }
            }
            e1VarG = e1VarA0.g(i12);
            this.f5043h.f5105g.d(17, new m0.a(arrayList2, this.B, i11, f.b(j10))).b();
            if (!this.E.f4968b.f23253a.equals(e1VarG.f4968b.f23253a) || this.E.f4967a.p()) {
                z11 = false;
            } else {
                z11 = true;
            }
            f0(e1VarG, 0, 1, false, z11, 4, V(e1VarG), -1);
        }
        iA = i1Var.a(this.f5055v);
        j10 = -9223372036854775807L;
        i11 = iA;
        e1 e1VarA1 = a0(this.E, i1Var, X(i1Var, i11, j10));
        i12 = e1VarA1.f4971e;
        if (i11 != -1) {
            if (i1Var.p()) {
                i12 = 4;
            } else {
                i12 = 4;
            }
        }
        e1VarG = e1VarA1.g(i12);
        this.f5043h.f5105g.d(17, new m0.a(arrayList2, this.B, i11, f.b(j10))).b();
        if (this.E.f4968b.f23253a.equals(e1VarG.f4968b.f23253a)) {
            z11 = false;
        } else {
            z11 = false;
        }
        f0(e1VarG, 0, 1, false, z11, 4, V(e1VarG), -1);
    }

    public final void c0(int i10, int i11, boolean z10) {
        e1 e1Var = this.E;
        if (e1Var.f4977l == z10 && e1Var.f4978m == i10) {
            return;
        }
        this.f5056w++;
        e1 e1VarD = e1Var.d(i10, z10);
        this.f5043h.f5105g.e(1, z10 ? 1 : 0, i10).b();
        f0(e1VarD, 0, i11, false, false, 5, -9223372036854775807L, -1);
    }

    @Override // c5.g1
    public final void d(g1.d dVar) {
        T(dVar);
    }

    public final void d0(boolean z10, m mVar) {
        e1 e1VarE;
        e1 e1Var;
        Pair<Object, Long> pairX;
        int i10;
        if (z10) {
            int size = this.f5046l.size();
            ArrayList arrayList = this.f5046l;
            d7.a.b(size >= 0 && size <= arrayList.size());
            int iH = h();
            q1 q1Var = this.E.f4967a;
            int size2 = arrayList.size();
            this.f5056w++;
            for (int i11 = size - 1; i11 >= 0; i11--) {
                this.f5046l.remove(i11);
            }
            this.B = this.B.a(size);
            i1 i1Var = new i1(this.f5046l, this.B);
            e1 e1Var2 = this.E;
            q1.b bVar = this.f5045k;
            long J = J();
            if (q1Var.p() || i1Var.p()) {
                e1Var = e1Var2;
                boolean z11 = !q1Var.p() && i1Var.p();
                pairX = X(i1Var, z11 ? -1 : W(), z11 ? -9223372036854775807L : J);
            } else {
                e1Var = e1Var2;
                pairX = q1Var.i(this.f4963a, this.f5045k, h(), f.b(J));
                int i12 = d7.j0.f21513a;
                Object obj = pairX.first;
                if (i1Var.b(obj) == -1) {
                    Object objH = m0.H(this.f4963a, this.f5045k, this.u, this.f5055v, obj, q1Var, i1Var);
                    if (objH != null) {
                        i1Var.g(objH, bVar);
                        int i13 = bVar.f5216c;
                        q1.c cVar = this.f4963a;
                        i1Var.m(i13, cVar, 0L);
                        pairX = X(i1Var, i13, f.c(cVar.f5234m));
                    } else {
                        pairX = X(i1Var, -1, -9223372036854775807L);
                    }
                }
            }
            e1 e1VarA0 = a0(e1Var, i1Var, pairX);
            int i14 = e1VarA0.f4971e;
            if (i14 == 1 || i14 == 4 || size <= 0) {
                i10 = size;
            } else {
                i10 = size;
                if (i10 == size2 && iH >= e1VarA0.f4967a.o()) {
                    e1VarA0 = e1VarA0.g(4);
                }
            }
            this.f5043h.f5105g.f(i10, this.B).b();
            e1VarE = e1VarA0.e(null);
        } else {
            e1 e1Var3 = this.E;
            e1 e1VarA = e1Var3.a(e1Var3.f4968b);
            e1VarA.f4982q = e1VarA.f4984s;
            e1VarA.f4983r = 0L;
            e1VarE = e1VarA;
        }
        e1 e1VarG = e1VarE.g(1);
        if (mVar != null) {
            e1VarG = e1VarG.e(mVar);
        }
        e1 e1Var4 = e1VarG;
        this.f5056w++;
        this.f5043h.f5105g.b(6).b();
        f0(e1Var4, 0, 1, false, e1Var4.f4967a.p() && !this.E.f4967a.p(), 4, V(e1Var4), -1);
    }

    @Override // c5.n
    public final b7.h e() {
        return this.f5040e;
    }

    public final void e0() {
        g1.a aVar = this.C;
        g1.a aVarR = R(this.f5038c);
        this.C = aVarR;
        if (aVarR.equals(aVar)) {
            return;
        }
        this.f5044i.b(14, new o2(this, 1));
    }

    public final void f0(final e1 e1Var, final int i10, final int i11, boolean z10, boolean z11, final int i12, long j, int i13) {
        Pair pair;
        int i14;
        final t0 t0Var;
        int i15;
        Object obj;
        Object obj2;
        int iB;
        long jY;
        long jY2;
        Object obj3;
        Object obj4;
        int iB2;
        e1 e1Var2 = this.E;
        this.E = e1Var;
        boolean zEquals = e1Var2.f4967a.equals(e1Var.f4967a);
        q1.c cVar = this.f4963a;
        q1.b bVar = this.f5045k;
        q1 q1Var = e1Var2.f4967a;
        g6.q.a aVar = e1Var2.f4968b;
        q1 q1Var2 = e1Var.f4967a;
        g6.q.a aVar2 = e1Var.f4968b;
        if (q1Var2.p() && q1Var.p()) {
            pair = new Pair(Boolean.FALSE, -1);
        } else if (q1Var2.p() != q1Var.p()) {
            pair = new Pair(Boolean.TRUE, 3);
        } else if (q1Var.m(q1Var.g(aVar.f23253a, bVar).f5216c, cVar, 0L).f5223a.equals(q1Var2.m(q1Var2.g(aVar2.f23253a, bVar).f5216c, cVar, 0L).f5223a)) {
            pair = (z11 && i12 == 0 && aVar.f23256d < aVar2.f23256d) ? new Pair(Boolean.TRUE, 0) : new Pair(Boolean.FALSE, -1);
        } else {
            if (z11 && i12 == 0) {
                i14 = 1;
            } else if (z11 && i12 == 1) {
                i14 = 2;
            } else {
                if (zEquals) {
                    throw new IllegalStateException();
                }
                i14 = 3;
            }
            pair = new Pair(Boolean.TRUE, Integer.valueOf(i14));
        }
        boolean zBooleanValue = ((Boolean) pair.first).booleanValue();
        final int iIntValue = ((Integer) pair.second).intValue();
        u0 u0Var = this.D;
        if (zBooleanValue) {
            t0 t0Var2 = e1Var.f4967a.p() ? null : e1Var.f4967a.m(e1Var.f4967a.g(e1Var.f4968b.f23253a, this.f5045k).f5216c, this.f4963a, 0L).f5225c;
            t0Var = t0Var2;
            u0Var = t0Var2 != null ? t0Var2.f5246d : u0.f5273s;
        } else {
            t0Var = null;
        }
        if (!e1Var2.j.equals(e1Var.j)) {
            u0.a aVarA = u0Var.a();
            List<Metadata> list = e1Var.j;
            for (int i16 = 0; i16 < list.size(); i16++) {
                Metadata metadata = list.get(i16);
                int i17 = 0;
                while (true) {
                    Metadata.Entry[] entryArr = metadata.f9548a;
                    if (i17 < entryArr.length) {
                        entryArr[i17].b(aVarA);
                        i17++;
                    }
                }
            }
            u0Var = new u0(aVarA);
        }
        boolean zEquals2 = u0Var.equals(this.D);
        this.D = u0Var;
        if (!e1Var2.f4967a.equals(e1Var.f4967a)) {
            this.f5044i.b(0, new d7.o.a() { // from class: c5.x
                @Override // d7.o.a
                public final void invoke(Object obj5) {
                    ((g1.b) obj5).x(e1Var.f4967a, i10);
                }
            });
        }
        if (z11) {
            q1.b bVar2 = new q1.b();
            if (e1Var2.f4967a.p()) {
                i15 = i13;
                obj = null;
                obj2 = null;
                iB = -1;
            } else {
                Object obj5 = e1Var2.f4968b.f23253a;
                e1Var2.f4967a.g(obj5, bVar2);
                int i18 = bVar2.f5216c;
                obj2 = obj5;
                i15 = i18;
                iB = e1Var2.f4967a.b(obj5);
                obj = e1Var2.f4967a.m(i18, this.f4963a, 0L).f5223a;
            }
            if (i12 == 0) {
                jY = bVar2.f5218e + bVar2.f5217d;
                if (e1Var2.f4968b.a()) {
                    g6.q.a aVar3 = e1Var2.f4968b;
                    jY = bVar2.a(aVar3.f23254b, aVar3.f23255c);
                    jY2 = Y(e1Var2);
                } else {
                    if (e1Var2.f4968b.f23257e != -1 && this.E.f4968b.a()) {
                        jY = Y(this.E);
                    }
                    jY2 = jY;
                }
            } else if (e1Var2.f4968b.a()) {
                jY = e1Var2.f4984s;
                jY2 = Y(e1Var2);
            } else {
                jY = bVar2.f5218e + e1Var2.f4984s;
                jY2 = jY;
            }
            long jC = f.c(jY);
            long jC2 = f.c(jY2);
            g6.q.a aVar4 = e1Var2.f4968b;
            final g1.e eVar = new g1.e(obj, i15, obj2, iB, jC, jC2, aVar4.f23254b, aVar4.f23255c);
            int iH = h();
            if (this.E.f4967a.p()) {
                obj3 = null;
                obj4 = null;
                iB2 = -1;
            } else {
                e1 e1Var3 = this.E;
                Object obj6 = e1Var3.f4968b.f23253a;
                e1Var3.f4967a.g(obj6, this.f5045k);
                iB2 = this.E.f4967a.b(obj6);
                obj4 = obj6;
                obj3 = this.E.f4967a.m(iH, this.f4963a, 0L).f5223a;
            }
            long jC3 = f.c(j);
            long jC4 = this.E.f4968b.a() ? f.c(Y(this.E)) : jC3;
            g6.q.a aVar5 = this.E.f4968b;
            final g1.e eVar2 = new g1.e(obj3, iH, obj4, iB2, jC3, jC4, aVar5.f23254b, aVar5.f23255c);
            this.f5044i.b(12, new d7.o.a() { // from class: c5.g0
                @Override // d7.o.a
                public final void invoke(Object obj7) {
                    g1.b bVar3 = (g1.b) obj7;
                    int i19 = i12;
                    bVar3.E(i19);
                    bVar3.P(i19, eVar, eVar2);
                }
            });
        }
        if (zBooleanValue) {
            this.f5044i.b(1, new d7.o.a() { // from class: c5.h0
                @Override // d7.o.a
                public final void invoke(Object obj7) {
                    ((g1.b) obj7).R(t0Var, iIntValue);
                }
            });
        }
        if (e1Var2.f4972f != e1Var.f4972f) {
            this.f5044i.b(11, new o(e1Var));
            if (e1Var.f4972f != null) {
                this.f5044i.b(11, new p(e1Var, 0));
            }
        }
        b7.i iVar = e1Var2.f4975i;
        b7.i iVar2 = e1Var.f4975i;
        if (iVar != iVar2) {
            this.f5040e.a(iVar2.f4564d);
            final b7.g gVar = new b7.g(e1Var.f4975i.f4563c);
            this.f5044i.b(2, new d7.o.a() { // from class: c5.q
                @Override // d7.o.a
                public final void invoke(Object obj7) {
                    ((g1.b) obj7).C(e1Var.f4974h, gVar);
                }
            });
        }
        if (!e1Var2.j.equals(e1Var.j)) {
            this.f5044i.b(3, new r(e1Var));
        }
        if (!zEquals2) {
            this.f5044i.b(15, new s(this.D));
        }
        if (e1Var2.f4973g != e1Var.f4973g) {
            this.f5044i.b(4, new androidx.mediarouter.media.r0(e1Var));
        }
        if (e1Var2.f4971e != e1Var.f4971e || e1Var2.f4977l != e1Var.f4977l) {
            this.f5044i.b(-1, new t(e1Var, 0));
        }
        if (e1Var2.f4971e != e1Var.f4971e) {
            this.f5044i.b(5, new b0(e1Var));
        }
        if (e1Var2.f4977l != e1Var.f4977l) {
            this.f5044i.b(6, new d7.o.a() { // from class: c5.c0
                @Override // d7.o.a
                public final void invoke(Object obj7) {
                    ((g1.b) obj7).L(i11, e1Var.f4977l);
                }
            });
        }
        if (e1Var2.f4978m != e1Var.f4978m) {
            this.f5044i.b(7, new d0(e1Var, 0));
        }
        if (Z(e1Var2) != Z(e1Var)) {
            this.f5044i.b(8, new e0(e1Var, 0));
        }
        if (!e1Var2.f4979n.equals(e1Var.f4979n)) {
            this.f5044i.b(13, new f0(e1Var, 0));
        }
        if (z10) {
            this.f5044i.b(-1, new androidx.mediarouter.media.x(2));
        }
        e0();
        this.f5044i.a();
        if (e1Var2.f4980o != e1Var.f4980o) {
            Iterator<n.a> it = this.j.iterator();
            while (it.hasNext()) {
                it.next().getClass();
            }
        }
        if (e1Var2.f4981p != e1Var.f4981p) {
            Iterator<n.a> it2 = this.j.iterator();
            while (it2.hasNext()) {
                it2.next().l();
            }
        }
    }

    @Override // c5.g1
    public final long getCurrentPosition() {
        return f.c(V(this.E));
    }

    @Override // c5.g1
    public final long getDuration() {
        if (!a()) {
            q1 q1VarT = t();
            if (q1VarT.p()) {
                return -9223372036854775807L;
            }
            return f.c(q1VarT.m(h(), this.f4963a, 0L).f5235n);
        }
        e1 e1Var = this.E;
        g6.q.a aVar = e1Var.f4968b;
        q1 q1Var = e1Var.f4967a;
        Object obj = aVar.f23253a;
        q1.b bVar = this.f5045k;
        q1Var.g(obj, bVar);
        return f.c(bVar.a(aVar.f23254b, aVar.f23255c));
    }

    @Override // c5.g1
    public final f1 getPlaybackParameters() {
        return this.E.f4979n;
    }

    @Override // c5.g1
    public final int h() {
        int iW = W();
        if (iW == -1) {
            return 0;
        }
        return iW;
    }

    @Override // c5.g1
    public final void j() {
        e1 e1Var = this.E;
        if (e1Var.f4971e != 1) {
            return;
        }
        e1 e1VarE = e1Var.e(null);
        e1 e1VarG = e1VarE.g(e1VarE.f4967a.p() ? 4 : 2);
        this.f5056w++;
        this.f5043h.f5105g.b(0).b();
        f0(e1VarG, 1, 1, false, false, 5, -9223372036854775807L, -1);
    }

    @Override // c5.g1
    public final int k() {
        return this.E.f4971e;
    }

    @Override // c5.g1
    public final d1 l() {
        return this.E.f4972f;
    }

    @Override // c5.g1
    public final void m(boolean z10) {
        c0(0, 1, z10);
    }

    @Override // c5.g1
    public final void n(g1.d dVar) {
        this.f5044i.c(dVar);
    }

    @Override // c5.g1
    public final int o() {
        if (a()) {
            return this.E.f4968b.f23254b;
        }
        return -1;
    }

    @Override // c5.g1
    public final int q() {
        return this.E.f4978m;
    }

    @Override // c5.g1
    public final TrackGroupArray r() {
        return this.E.f4974h;
    }

    @Override // c5.g1
    public final void setPlaybackParameters(f1 f1Var) {
        if (this.E.f4979n.equals(f1Var)) {
            return;
        }
        e1 e1VarF = this.E.f(f1Var);
        this.f5056w++;
        this.f5043h.f5105g.d(4, f1Var).b();
        f0(e1VarF, 0, 1, false, false, 5, -9223372036854775807L, -1);
    }

    @Override // c5.g1
    public final q1 t() {
        return this.E.f4967a;
    }

    @Override // c5.g1
    public final void u(final int i10) {
        if (this.u != i10) {
            this.u = i10;
            this.f5043h.f5105g.e(11, i10, 0).b();
            d7.o.a<g1.b> aVar = new d7.o.a() { // from class: c5.w
                @Override // d7.o.a
                public final void invoke(Object obj) {
                    ((g1.b) obj).t(i10);
                }
            };
            d7.o<g1.b> oVar = this.f5044i;
            oVar.b(9, aVar);
            e0();
            oVar.a();
        }
    }

    @Override // c5.g1
    public final Looper v() {
        return this.f5050p;
    }

    @Override // c5.g1
    public final int w() {
        return this.u;
    }

    @Override // c5.g1
    public final b7.g y() {
        return new b7.g(this.E.f4975i.f4563c);
    }

    @Override // c5.g1
    public final void z(int i10, long j) {
        q1 q1Var = this.E.f4967a;
        if (i10 < 0 || (!q1Var.p() && i10 >= q1Var.o())) {
            throw new r0();
        }
        this.f5056w++;
        if (a()) {
            d7.p.f("ExoPlayerImpl", "seekTo ignored because an ad is playing");
            m0.d dVar = new m0.d(this.E);
            dVar.a(1);
            i0 i0Var = (i0) this.f5042g.f5308a;
            i0Var.f5041f.i(new z(0, i0Var, dVar));
            return;
        }
        int i11 = this.E.f4971e != 1 ? 2 : 1;
        int iH = h();
        e1 e1VarA0 = a0(this.E.g(i11), q1Var, X(q1Var, i10, j));
        this.f5043h.f5105g.d(3, new m0.f(q1Var, i10, f.b(j))).b();
        f0(e1VarA0, 0, 1, true, true, 1, V(e1VarA0), iH);
    }
}
