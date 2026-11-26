package t5;

import d7.j0;
import java.io.EOFException;
import java.io.IOException;
import l5.u;
import l5.v;

/* JADX INFO: loaded from: classes.dex */
public final class a implements f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final e f34186a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f34187b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final long f34188c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final h f34189d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f34190e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public long f34191f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public long f34192g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public long f34193h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public long f34194i;
    public long j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public long f34195k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public long f34196l;

    /* JADX INFO: renamed from: t5.a$a, reason: collision with other inner class name */
    public final class C0361a implements u {
        public C0361a() {
        }

        @Override // l5.u
        public final boolean c() {
            return true;
        }

        @Override // l5.u
        public final long d() {
            a aVar = a.this;
            return (aVar.f34191f * 1000000) / ((long) aVar.f34189d.f34229i);
        }

        @Override // l5.u
        public final u.a g(long j) {
            a aVar = a.this;
            long j10 = (((long) aVar.f34189d.f34229i) * j) / 1000000;
            long j11 = aVar.f34187b;
            long j12 = aVar.f34188c;
            v vVar = new v(j, j0.l(((((j12 - j11) * j10) / aVar.f34191f) + j11) - 30000, j11, j12 - 1));
            return new u.a(vVar, vVar);
        }
    }

    public a(h hVar, long j, long j10, long j11, long j12, boolean z10) {
        d7.a.b(j >= 0 && j10 > j);
        this.f34189d = hVar;
        this.f34187b = j;
        this.f34188c = j10;
        if (j11 == j10 - j || z10) {
            this.f34191f = j12;
            this.f34190e = 4;
        } else {
            this.f34190e = 0;
        }
        this.f34186a = new e();
    }

    /* JADX WARN: Code duplicated, block: B:43:0x00c4 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:44:0x00c5  */
    @Override // t5.f
    public final long a(l5.i iVar) throws IOException {
        long j;
        long j10;
        long jL;
        int i10 = this.f34190e;
        long j11 = this.f34188c;
        e eVar = this.f34186a;
        if (i10 == 0) {
            j = 0;
            long position = iVar.getPosition();
            this.f34192g = position;
            this.f34190e = 1;
            long j12 = j11 - 65307;
            if (j12 > position) {
                return j12;
            }
        } else if (i10 != 1) {
            if (i10 == 2) {
                if (this.f34194i == this.j) {
                    jL = -1;
                } else {
                    long position2 = iVar.getPosition();
                    if (eVar.b(iVar, this.j)) {
                        eVar.a(iVar, false);
                        iVar.d();
                        long j13 = this.f34193h;
                        long j14 = eVar.f34213b;
                        long j15 = j13 - j14;
                        j10 = 2;
                        int i11 = eVar.f34215d + eVar.f34216e;
                        if (0 > j15 || j15 >= 72000) {
                            if (j15 < 0) {
                                this.j = position2;
                                this.f34196l = j14;
                            } else {
                                this.f34194i = iVar.getPosition() + ((long) i11);
                                this.f34195k = eVar.f34213b;
                            }
                            long j16 = this.j;
                            long j17 = this.f34194i;
                            if (j16 - j17 < 100000) {
                                this.j = j17;
                                jL = j17;
                            } else {
                                long position3 = iVar.getPosition() - (((long) i11) * (j15 <= 0 ? 2L : 1L));
                                long j18 = this.j;
                                long j19 = this.f34194i;
                                jL = j0.l((((j18 - j19) * j15) / (this.f34196l - this.f34195k)) + position3, j19, j18 - 1);
                            }
                        } else {
                            jL = -1;
                        }
                    } else {
                        jL = this.f34194i;
                        if (jL == position2) {
                            throw new IOException("No ogg page can be found.");
                        }
                    }
                    if (jL != -1) {
                        return jL;
                    }
                    this.f34190e = 3;
                }
                j10 = 2;
                if (jL != -1) {
                    return jL;
                }
                this.f34190e = 3;
            } else {
                if (i10 != 3) {
                    if (i10 == 4) {
                        return -1L;
                    }
                    throw new IllegalStateException();
                }
                j10 = 2;
            }
            while (true) {
                eVar.b(iVar, -1L);
                eVar.a(iVar, false);
                if (eVar.f34213b > this.f34193h) {
                    iVar.d();
                    this.f34190e = 4;
                    return -(this.f34195k + j10);
                }
                iVar.n(eVar.f34215d + eVar.f34216e);
                this.f34194i = iVar.getPosition();
                this.f34195k = eVar.f34213b;
            }
        } else {
            j = 0;
        }
        eVar.f34212a = 0;
        eVar.f34213b = j;
        eVar.f34214c = 0;
        eVar.f34215d = 0;
        eVar.f34216e = 0;
        if (!eVar.b(iVar, -1L)) {
            throw new EOFException();
        }
        eVar.a(iVar, false);
        iVar.n(eVar.f34215d + eVar.f34216e);
        long j20 = eVar.f34213b;
        while ((eVar.f34212a & 4) != 4 && eVar.b(iVar, -1L) && iVar.getPosition() < j11 && eVar.a(iVar, true)) {
            try {
                iVar.n(eVar.f34215d + eVar.f34216e);
                j20 = eVar.f34213b;
            } catch (EOFException unused) {
            }
        }
        this.f34191f = j20;
        this.f34190e = 4;
        return this.f34192g;
    }

    @Override // t5.f
    public final u b() {
        if (this.f34191f != 0) {
            return new C0361a();
        }
        return null;
    }

    @Override // t5.f
    public final void c(long j) {
        this.f34193h = j0.l(j, 0L, this.f34191f - 1);
        this.f34190e = 2;
        this.f34194i = this.f34187b;
        this.j = this.f34188c;
        this.f34195k = 0L;
        this.f34196l = this.f34191f;
    }
}
