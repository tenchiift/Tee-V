package q4;

import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class r extends e4.s {
    public final int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final e f31286k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final boolean f31287l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f31288m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public long f31289n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public volatile boolean f31290o;

    /* JADX WARN: Illegal instructions before constructor call */
    public r(a5.l lVar, a5.g gVar, e4.o oVar, long j, long j10, int i10, int i11, e eVar, byte[] bArr, byte[] bArr2) {
        a5.e aVar = (bArr == null || bArr2 == null) ? lVar : new a(lVar, bArr, bArr2);
        super(aVar, gVar, 0, oVar, j, j10, i10, -1);
        this.j = i11;
        this.f31286k = eVar;
        this.f31287l = aVar instanceof a;
        this.f31289n = j10;
    }

    /* JADX WARN: Code duplicated, block: B:11:0x0026 A[Catch: all -> 0x002c, TRY_LEAVE, TryCatch #1 {all -> 0x002c, blocks: (B:9:0x0017, B:11:0x0026, B:33:0x006d, B:36:0x007d, B:37:0x0087, B:17:0x0031, B:19:0x0035, B:23:0x0043, B:26:0x0049, B:27:0x004e, B:29:0x0056, B:32:0x006b), top: B:42:0x0017, inners: #0 }] */
    /* JADX WARN: Code duplicated, block: B:19:0x0035 A[Catch: all -> 0x0047, TryCatch #0 {all -> 0x0047, blocks: (B:17:0x0031, B:19:0x0035, B:23:0x0043, B:26:0x0049, B:27:0x004e, B:29:0x0056, B:32:0x006b), top: B:40:0x0031, outer: #1 }] */
    /* JADX WARN: Code duplicated, block: B:21:0x0040  */
    /* JADX WARN: Code duplicated, block: B:22:0x0042  */
    /* JADX WARN: Code duplicated, block: B:29:0x0056 A[Catch: all -> 0x0047, LOOP:1: B:27:0x004e->B:29:0x0056, LOOP_END, TryCatch #0 {all -> 0x0047, blocks: (B:17:0x0031, B:19:0x0035, B:23:0x0043, B:26:0x0049, B:27:0x004e, B:29:0x0056, B:32:0x006b), top: B:40:0x0031, outer: #1 }] */
    /* JADX WARN: Code duplicated, block: B:32:0x006b A[Catch: all -> 0x0047, TRY_LEAVE, TryCatch #0 {all -> 0x0047, blocks: (B:17:0x0031, B:19:0x0035, B:23:0x0043, B:26:0x0049, B:27:0x004e, B:29:0x0056, B:32:0x006b), top: B:40:0x0031, outer: #1 }] */
    /* JADX WARN: Code duplicated, block: B:40:0x0031 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:44:0x0049 A[EDGE_INSN: B:44:0x0049->B:26:0x0049 BREAK  A[LOOP:0: B:16:0x002f->B:23:0x0043], SYNTHETIC] */
    @Override // a5.p.c
    public final void a() throws InterruptedException, IOException {
        a5.g gVarJ;
        boolean z10;
        i4.b bVar;
        int iG;
        e eVar;
        long jMax;
        boolean z11;
        try {
            if (this.f31287l) {
                gVarJ = this.f22034d;
                z10 = this.f31288m != 0;
                a5.e eVar2 = this.f22036f;
                bVar = new i4.b(eVar2, gVarJ.f348b, eVar2.a(gVarJ));
                if (z10) {
                    bVar.f(this.f31288m);
                }
                iG = 0;
                while (iG == 0) {
                    try {
                        if (!this.f31290o) {
                            break;
                        }
                        iG = this.f31286k.f31194c.g(bVar, null);
                        if (iG != 1) {
                            z11 = true;
                        } else {
                            z11 = false;
                        }
                        a1.h.f(z11);
                    } catch (Throwable th2) {
                        this.f31288m = (int) (bVar.f24215c - this.f22034d.f348b);
                        throw th2;
                    }
                }
                eVar = this.f31286k;
                jMax = Long.MIN_VALUE;
                for (int i10 = 0; i10 < eVar.f31195d.size(); i10++) {
                    jMax = Math.max(jMax, eVar.f31195d.valueAt(i10).f24224f);
                }
                if (jMax != Long.MIN_VALUE) {
                    this.f31289n = jMax;
                }
                this.f31288m = (int) (bVar.f24215c - this.f22034d.f348b);
                b5.r.d(this.f22036f);
            }
            gVarJ = b5.r.j(this.f22034d, this.f31288m);
            a5.e eVar3 = this.f22036f;
            bVar = new i4.b(eVar3, gVarJ.f348b, eVar3.a(gVarJ));
            if (z10) {
                bVar.f(this.f31288m);
            }
            iG = 0;
            while (iG == 0) {
                if (!this.f31290o) {
                    break;
                    break;
                }
                iG = this.f31286k.f31194c.g(bVar, null);
                if (iG != 1) {
                    z11 = true;
                } else {
                    z11 = false;
                }
                a1.h.f(z11);
            }
            eVar = this.f31286k;
            jMax = Long.MIN_VALUE;
            while (i10 < eVar.f31195d.size()) {
                jMax = Math.max(jMax, eVar.f31195d.valueAt(i10).f24224f);
            }
            if (jMax != Long.MIN_VALUE) {
                this.f31289n = jMax;
            }
            this.f31288m = (int) (bVar.f24215c - this.f22034d.f348b);
            b5.r.d(this.f22036f);
        } catch (Throwable th3) {
            b5.r.d(this.f22036f);
            throw th3;
        }
    }

    @Override // a5.p.c
    public final void b() {
        this.f31290o = true;
    }

    @Override // a5.p.c
    public final boolean c() {
        return this.f31290o;
    }

    @Override // e4.c
    public final long e() {
        return this.f31288m;
    }
}
